const state = {
  goods: [],
  categories: [],
  cart: [],
  orders: [],
  fashion: [],
  users: [],
  currentUser: null,
  currentView: "shop",
};

const els = {};

document.addEventListener("DOMContentLoaded", async () => {
  bindElements();
  bindEvents();
  await refreshAll();
  const params = new URLSearchParams(location.search);
  const auto = params.get("auto");
  if (auto === "admin") showView("admin");
  else if (auto === "user") showView("shop");
  else showView("shop");
});

function bindElements() {
  for (const id of [
    "userChip",
    "statGoods",
    "statOrders",
    "statFashion",
    "statUsers",
    "categoryFilter",
    "searchInput",
    "productGrid",
    "cartList",
    "cartCount",
    "cartTotal",
    "checkoutBtn",
    "ordersTable",
    "refreshOrdersBtn",
    "loginForm",
    "loginStatus",
    "goodForm",
    "newGoodBtn",
    "adminGoodList",
    "fashionList",
    "toast",
  ]) {
    els[id] = document.getElementById(id);
  }
}

function bindEvents() {
  document.querySelectorAll("[data-view]").forEach((button) => {
    button.addEventListener("click", () => showView(button.dataset.view));
  });
  document.querySelectorAll("[data-view-target]").forEach((button) => {
    button.addEventListener("click", () => showView(button.dataset.viewTarget));
  });
  els.categoryFilter.addEventListener("change", renderProducts);
  els.searchInput.addEventListener("input", renderProducts);
  els.checkoutBtn.addEventListener("click", checkout);
  els.refreshOrdersBtn.addEventListener("click", loadOrders);
  els.loginForm.addEventListener("submit", login);
  els.goodForm.addEventListener("submit", saveGood);
  els.newGoodBtn.addEventListener("click", resetGoodForm);
}

async function refreshAll() {
  const [summary, categories, goods, cart, orders, fashion, users] = await Promise.all([
    api("summary"),
    api("categories/list"),
    api("goods/list"),
    api("cart/list"),
    api("orders/list"),
    api("fashion/list"),
    api("users/list"),
  ]);
  state.categories = categories.data || [];
  state.goods = goods.data || [];
  state.cart = cart.data || [];
  state.orders = orders.data || [];
  state.fashion = fashion.data || [];
  state.users = users.data || [];
  renderSummary(summary.data || {});
  renderCategoryFilter();
  renderProducts();
  renderCart();
  renderOrders();
  renderAdmin();
  renderFashion();
}

async function api(path, body = {}) {
  const response = await fetch(`/api/${path}`, {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify(body),
  });
  const payload = await response.json();
  if (!payload.status) throw new Error(payload.message || "请求失败");
  return payload;
}

function showView(view) {
  state.currentView = view;
  document.querySelectorAll(".nav-tab").forEach((tab) => tab.classList.toggle("active", tab.dataset.view === view));
  document.querySelectorAll(".view").forEach((panel) => panel.classList.remove("active"));
  const target = document.getElementById(`${view}View`);
  if (target) target.classList.add("active");
  if (view === "home") document.getElementById("homeView").scrollIntoView({ block: "start" });
  else document.getElementById(`${view}View`)?.scrollIntoView({ block: "start" });
}

function renderSummary(summary) {
  els.statGoods.textContent = summary.goods ?? state.goods.length;
  els.statOrders.textContent = summary.orders ?? state.orders.length;
  els.statFashion.textContent = summary.fashion ?? state.fashion.length;
  els.statUsers.textContent = summary.users ?? state.users.length;
}

function renderCategoryFilter() {
  const options = ['<option value="all">全部分类</option>']
    .concat(state.categories.map((item) => `<option value="${item.id}">${escapeHtml(item.name)}</option>`));
  els.categoryFilter.innerHTML = options.join("");
  const select = els.goodForm.elements.category_id;
  select.innerHTML = state.categories.map((item) => `<option value="${item.id}">${escapeHtml(item.name)}</option>`).join("");
}

function renderProducts() {
  const category = els.categoryFilter.value;
  const keyword = els.searchInput.value.trim().toLowerCase();
  const goods = state.goods.filter((item) => {
    const matchCategory = category === "all" || String(item.category_id) === category;
    const text = `${item.name} ${item.description}`.toLowerCase();
    return matchCategory && (!keyword || text.includes(keyword));
  });
  els.productGrid.innerHTML = goods.map(productCard).join("") || `<p class="empty">没有匹配商品。</p>`;
  els.productGrid.querySelectorAll("[data-add-cart]").forEach((button) => {
    button.addEventListener("click", () => addToCart(Number(button.dataset.addCart)));
  });
}

function productCard(item) {
  const category = state.categories.find((entry) => entry.id === item.category_id)?.name || "雪地靴";
  return `
    <article class="product-card">
      <img src="${assetUrl(item.image_url)}" alt="${escapeHtml(item.name)}" loading="lazy" />
      <div class="product-body">
        <span class="tag">${escapeHtml(category)}</span>
        <h3>${escapeHtml(item.name)}</h3>
        <p>${escapeHtml(item.description || "")}</p>
        <div class="product-meta">
          <strong class="price">${money(item.price)}</strong>
          <span>库存 ${Number(item.stock || 0)}</span>
        </div>
        <button class="primary-action full" data-add-cart="${item.id}">加入购物车</button>
      </div>
    </article>`;
}

async function addToCart(id) {
  const good = state.goods.find((item) => item.id === id);
  if (!good) return;
  await api("cart/add", {
    good_id: good.id,
    good_name: good.name,
    price: good.price,
    image_url: good.image_url,
    quantity: 1,
    standard: "35",
  });
  await loadCart();
  toast("已加入购物车");
}

async function loadCart() {
  const payload = await api("cart/list");
  state.cart = payload.data || [];
  renderCart();
}

function renderCart() {
  els.cartCount.textContent = `${state.cart.length} 件`;
  els.cartList.innerHTML = state.cart.map((item) => `
    <div class="cart-item">
      <img src="${assetUrl(item.image_url)}" alt="${escapeHtml(item.good_name)}" />
      <div>
        <strong>${escapeHtml(item.good_name)}</strong>
        <small>${money(item.price)} × ${item.quantity}</small>
      </div>
      <button class="icon-button" title="移除" data-remove-cart="${item.id}">×</button>
    </div>
  `).join("") || `<p class="empty">购物车为空。</p>`;
  els.cartList.querySelectorAll("[data-remove-cart]").forEach((button) => {
    button.addEventListener("click", () => removeCart(Number(button.dataset.removeCart)));
  });
  const total = state.cart.reduce((sum, item) => sum + Number(item.price || 0) * Number(item.quantity || 1), 0);
  els.cartTotal.textContent = money(total);
}

async function removeCart(id) {
  await api("cart/delete", { id });
  await loadCart();
  toast("已移除");
}

async function checkout() {
  if (!state.cart.length) {
    toast("购物车为空");
    return;
  }
  const total = state.cart.reduce((sum, item) => sum + Number(item.price || 0) * Number(item.quantity || 1), 0);
  const first = state.cart[0];
  await api("orders/add", {
    total_price: total,
    status: "待付款",
    receiver: "演示用户",
    phone: "13800000000",
    address: "线上演示地址",
    items: state.cart.map((item) => `${item.good_name} x${item.quantity}`).join("，"),
    image_url: first.image_url,
  });
  for (const item of state.cart) await api("cart/delete", { id: item.id });
  await Promise.all([loadCart(), loadOrders()]);
  showView("orders");
  toast("订单已生成");
}

async function loadOrders() {
  const payload = await api("orders/list");
  state.orders = payload.data || [];
  renderOrders();
}

function renderOrders() {
  els.ordersTable.innerHTML = state.orders.map((order) => `
    <tr>
      <td><strong>${escapeHtml(order.order_no)}</strong></td>
      <td>${escapeHtml(order.items || "雪地靴商品")}</td>
      <td>${money(order.total_price)}</td>
      <td><span class="status">${escapeHtml(order.status)}</span></td>
      <td>${escapeHtml(order.receiver)}</td>
      <td>
        <button class="mini-button" data-order-status="${order.id}" data-status="已支付">支付</button>
        <button class="mini-button" data-order-status="${order.id}" data-status="已发货">发货</button>
        <button class="mini-button" data-order-status="${order.id}" data-status="已收货">收货</button>
      </td>
    </tr>
  `).join("") || `<tr><td colspan="6" class="empty">暂无订单。</td></tr>`;
  els.ordersTable.querySelectorAll("[data-order-status]").forEach((button) => {
    button.addEventListener("click", () => updateOrderStatus(Number(button.dataset.orderStatus), button.dataset.status));
  });
}

async function updateOrderStatus(id, status) {
  await api("orders/update", { id, status });
  await loadOrders();
  toast("订单状态已更新");
}

async function login(event) {
  event.preventDefault();
  const data = Object.fromEntries(new FormData(els.loginForm).entries());
  const payload = await api("login", data);
  state.currentUser = payload.data;
  els.userChip.textContent = payload.data.display_name || payload.data.username;
  els.loginStatus.textContent = `已登录：${payload.data.username}`;
  toast("登录成功");
}

function renderAdmin() {
  els.adminGoodList.innerHTML = state.goods.map((item) => `
    <div class="admin-row">
      <img src="${assetUrl(item.image_url)}" alt="${escapeHtml(item.name)}" />
      <div>
        <strong>${escapeHtml(item.name)}</strong>
        <p>${money(item.price)} · 库存 ${Number(item.stock || 0)} · ${escapeHtml(item.description || "")}</p>
      </div>
      <div class="admin-actions">
        <button class="mini-button" data-edit-good="${item.id}">编辑</button>
        <button class="mini-button danger" data-delete-good="${item.id}">删除</button>
      </div>
    </div>
  `).join("");
  els.adminGoodList.querySelectorAll("[data-edit-good]").forEach((button) => {
    button.addEventListener("click", () => fillGoodForm(Number(button.dataset.editGood)));
  });
  els.adminGoodList.querySelectorAll("[data-delete-good]").forEach((button) => {
    button.addEventListener("click", () => deleteGood(Number(button.dataset.deleteGood)));
  });
}

function fillGoodForm(id) {
  const good = state.goods.find((item) => item.id === id);
  if (!good) return;
  els.goodForm.elements.id.value = good.id;
  els.goodForm.elements.name.value = good.name;
  els.goodForm.elements.category_id.value = good.category_id;
  els.goodForm.elements.price.value = good.price;
  els.goodForm.elements.stock.value = good.stock;
  els.goodForm.elements.description.value = good.description || "";
}

function resetGoodForm() {
  els.goodForm.reset();
  els.goodForm.elements.id.value = "";
  els.goodForm.elements.category_id.value = state.categories[0]?.id || "";
  els.goodForm.elements.price.value = 399;
  els.goodForm.elements.stock.value = 20;
}

async function saveGood(event) {
  event.preventDefault();
  const data = Object.fromEntries(new FormData(els.goodForm).entries());
  const payload = {
    ...data,
    category_id: Number(data.category_id),
    price: Number(data.price),
    stock: Number(data.stock),
    image_url: "./assets/custom-shoe.png",
    is_featured: true,
  };
  if (data.id) await api("goods/update", { ...payload, id: Number(data.id) });
  else await api("goods/add", payload);
  await loadGoods();
  resetGoodForm();
  toast("商品已保存");
}

async function loadGoods() {
  const payload = await api("goods/list");
  state.goods = payload.data || [];
  renderProducts();
  renderAdmin();
  renderSummary({});
}

async function deleteGood(id) {
  await api("goods/delete", { id });
  await loadGoods();
  toast("商品已删除");
}

function renderFashion() {
  els.fashionList.innerHTML = state.fashion.slice(0, 4).map((item) => `
    <article class="fashion-card">
      <img src="${assetUrl(item.image_url)}" alt="${escapeHtml(item.title)}" />
      <div>
        <strong>${escapeHtml(item.title)}</strong>
        <p>${escapeHtml(item.content || "")}</p>
        <span class="tag">${item.featured ? "精选" : "内容"}</span>
      </div>
    </article>
  `).join("");
}

function assetUrl(url) {
  if (!url) return "./assets/product-1.jpg";
  if (url.startsWith("http")) return url;
  return url;
}

function money(value) {
  return `¥${Number(value || 0).toFixed(2)}`;
}

function escapeHtml(value) {
  return String(value ?? "").replace(/[&<>"']/g, (char) => ({
    "&": "&amp;",
    "<": "&lt;",
    ">": "&gt;",
    '"': "&quot;",
    "'": "&#039;",
  }[char]));
}

function toast(message) {
  els.toast.textContent = message;
  els.toast.classList.add("show");
  clearTimeout(toast.timer);
  toast.timer = setTimeout(() => els.toast.classList.remove("show"), 1800);
}
