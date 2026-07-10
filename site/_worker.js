const RESOURCES = {
  users: { table: "users", pk: "id", label: "用户", hidden: ["password"] },
  categories: { table: "categories", pk: "id", label: "分类" },
  goods: { table: "goods", pk: "id", label: "商品" },
  cart: { table: "cart", pk: "id", label: "购物车" },
  orders: { table: "orders", pk: "id", label: "订单" },
  fashion: { table: "fashion", pk: "id", label: "穿搭内容" },
};

export default {
  async fetch(request, env) {
    try {
      const url = new URL(request.url);
      if (request.method === "OPTIONS") return new Response(null, { headers: corsHeaders(request, env) });
      if (env.ASSETS && !url.pathname.startsWith("/api/") && url.pathname !== "/health") return env.ASSETS.fetch(request);

      if (url.pathname === "/health") {
        return json(request, env, ok({ service: "ot-code-api", schema: schema(env), time: new Date().toISOString() }));
      }

      if (!url.pathname.startsWith("/api/")) return json(request, env, fail("API 路径不存在"), 404);

      const body = await parseBody(request);
      const parts = url.pathname.replace(/^\/api\/?/, "").split("/").filter(Boolean);
      if (parts[0] === "login") return json(request, env, await login(body, env));
      if (parts[0] === "summary") return json(request, env, await summary(env));

      const [resourceName, action = "list"] = parts;
      const resource = RESOURCES[resourceName];
      if (!resource) return json(request, env, fail("业务模块不存在"), 404);
      return json(request, env, await handleResource(resourceName, resource, action, body, env));
    } catch (error) {
      return json(request, env, fail(error.message || "服务异常"), 500);
    }
  },
};

async function login(body, env) {
  const username = String(body.username || "").trim();
  const password = String(body.password || "").trim();
  if (!username || !password) return fail("请输入账号和密码");
  const rows = await requestSupabase(env, "users", {
    username: `eq.${username}`,
    password: `eq.${password}`,
    limit: "1",
  });
  if (!rows.length) return fail("登录失败，请检查演示账号");
  const user = sanitize("users", rows[0]);
  return ok({ ...user, display_name: user.display_name || user.username });
}

async function summary(env) {
  const [users, categories, goods, orders, fashion, cart] = await Promise.all([
    listRows(env, RESOURCES.users),
    listRows(env, RESOURCES.categories),
    listRows(env, RESOURCES.goods),
    listRows(env, RESOURCES.orders),
    listRows(env, RESOURCES.fashion),
    listRows(env, RESOURCES.cart),
  ]);
  const totalSales = orders.reduce((sum, row) => sum + Number(row.total_price || 0), 0);
  return ok({
    users: users.length,
    categories: categories.length,
    goods: goods.length,
    orders: orders.length,
    fashion: fashion.length,
    cart: cart.length,
    totalSales,
  });
}

async function handleResource(resourceName, resource, action, body, env) {
  if (action === "list") return ok(sanitizeRows(resourceName, await listRows(env, resource)));
  if (action === "get") {
    const id = body[resource.pk] ?? body.id;
    const rows = await requestSupabase(env, resource.table, { [resource.pk]: `eq.${id}`, limit: "1" });
    return rows.length ? ok(sanitize(resourceName, rows[0])) : fail(`${resource.label}不存在`);
  }
  if (action === "add") {
    const payload = normalize(resourceName, resource, body, "add");
    const rows = await requestSupabase(env, resource.table, {}, { method: "POST", body: payload });
    return ok(sanitize(resourceName, rows[0] || null), `添加${resource.label}成功`);
  }
  if (action === "update" || action === "edit") {
    const id = body[resource.pk] ?? body.id;
    if (id === undefined || id === null || id === "") return fail(`${resource.label}编号不能为空`);
    const payload = normalize(resourceName, resource, body, "update");
    delete payload[resource.pk];
    const rows = await requestSupabase(env, resource.table, { [resource.pk]: `eq.${id}` }, { method: "PATCH", body: payload });
    return ok(sanitize(resourceName, rows[0] || null), `修改${resource.label}成功`);
  }
  if (action === "delete" || action === "remove") {
    const id = body[resource.pk] ?? body.id;
    if (id === undefined || id === null || id === "") return fail(`${resource.label}编号不能为空`);
    await requestSupabase(env, resource.table, { [resource.pk]: `eq.${id}` }, { method: "DELETE" });
    return ok(null, `删除${resource.label}成功`);
  }
  return fail("动作不存在");
}

async function listRows(env, resource) {
  return requestSupabase(env, resource.table, { order: `${resource.pk}.asc` });
}

function normalize(resourceName, resource, body, mode) {
  const payload = { ...body };
  if (mode === "add") delete payload[resource.pk];
  const isAdd = mode === "add";
  if (resourceName === "users" && isAdd) payload.role ||= "user";
  if (resourceName === "goods") {
    if (payload.price !== undefined) payload.price = Number(payload.price || 0);
    if (payload.stock !== undefined) payload.stock = Number(payload.stock || 0);
    if (payload.sales !== undefined || isAdd) payload.sales = Number(payload.sales || 0);
    if (payload.category_id !== undefined || isAdd) payload.category_id = Number(payload.category_id || 12);
    if (isAdd) payload.image_url ||= "./assets/custom-shoe.png";
    if (payload.is_featured !== undefined || isAdd) payload.is_featured = payload.is_featured === true || payload.is_featured === "true";
    if (payload.is_custom !== undefined) payload.is_custom = payload.is_custom === true || payload.is_custom === "true";
  }
  if (resourceName === "cart") {
    if (payload.user_id !== undefined || isAdd) payload.user_id = Number(payload.user_id || 1);
    if (payload.good_id !== undefined || isAdd) payload.good_id = Number(payload.good_id || 0);
    if (payload.quantity !== undefined || isAdd) payload.quantity = Number(payload.quantity || 1);
    if (payload.price !== undefined || isAdd) payload.price = Number(payload.price || 0);
    if (isAdd) payload.standard ||= "35";
  }
  if (resourceName === "orders") {
    if (payload.user_id !== undefined || isAdd) payload.user_id = Number(payload.user_id || 1);
    if (isAdd) payload.order_no ||= `OT${Date.now()}`;
    if (payload.total_price !== undefined || isAdd) payload.total_price = Number(payload.total_price || 0);
    if (isAdd) {
      payload.receiver ||= "演示用户";
      payload.phone ||= "13800000000";
      payload.address ||= "线上演示地址";
      payload.status ||= "待付款";
      payload.items ||= "雪地靴商品";
    }
  }
  if (resourceName === "fashion") {
    if (isAdd) payload.image_url ||= "./assets/fashion-1.jpg";
    if (payload.featured !== undefined || isAdd) payload.featured = payload.featured === true || payload.featured === "true";
  }
  return payload;
}

async function requestSupabase(env, table, query = {}, options = {}) {
  const base = cleanEnv(env.SUPABASE_URL);
  const key = cleanEnv(env.SUPABASE_SERVICE_ROLE_KEY);
  if (!base || !key) throw new Error("Worker 缺少 Supabase 环境变量");
  const response = await fetch(`${base.replace(/\/$/, "")}/rest/v1/rpc/ot_code_rest`, {
    method: "POST",
    headers: {
      apikey: key,
      Authorization: `Bearer ${key}`,
      "Content-Type": "application/json",
      Prefer: "return=representation",
    },
    body: JSON.stringify({
      p_table_name: table,
      p_method: options.method || "GET",
      p_query: query,
      p_payload: options.body || {},
    }),
  });
  if (!response.ok) throw new Error(`Supabase 请求失败: ${response.status} ${await response.text()}`);
  const payload = await response.json();
  return Array.isArray(payload) ? payload : [];
}

function sanitizeRows(resourceName, rows) {
  return rows.map((row) => sanitize(resourceName, row));
}

function sanitize(resourceName, row) {
  if (!row) return row;
  const safe = { ...row };
  for (const key of RESOURCES[resourceName]?.hidden || []) delete safe[key];
  return safe;
}

function schema(env) {
  return cleanEnv(env.SUPABASE_SCHEMA) || "ot_code";
}

function cleanEnv(value) {
  return String(value || "").replace(/^\uFEFF/, "").trim();
}

async function parseBody(request) {
  if (request.method === "GET" || request.method === "HEAD") return {};
  const text = await request.text();
  if (!text) return {};
  try {
    return JSON.parse(text);
  } catch {
    return {};
  }
}

function ok(data, message = null) {
  return { status: true, message, data };
}

function fail(message, data = null) {
  return { status: false, message, data };
}

function json(request, env, payload, status = 200) {
  return new Response(JSON.stringify(payload), {
    status,
    headers: { "Content-Type": "application/json; charset=utf-8", ...corsHeaders(request, env) },
  });
}

function corsHeaders(request, env) {
  const origin = request.headers.get("Origin") || "";
  const allowed = String(env.CORS_ALLOWED_ORIGINS || "").split(",").map((item) => item.trim()).filter(Boolean);
  const allowOrigin = allowed.includes(origin) ? origin : allowed[0] || "*";
  return {
    "Access-Control-Allow-Origin": allowOrigin,
    "Access-Control-Allow-Methods": "GET,POST,PATCH,DELETE,OPTIONS",
    "Access-Control-Allow-Headers": "Content-Type,Authorization",
    "Access-Control-Max-Age": "86400",
  };
}
