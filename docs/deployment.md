# 部署记录

## 基本信息

| 项 | 值 |
|---|---|
| 项目名 | OT Code 雪地靴商城 |
| GitHub 仓库 | https://github.com/Nemo-netone/ot-code |
| Cloudflare Pages | `ot-code` |
| 演示地址 | https://ot-code.pages.dev |
| 生产分支 | `main` |
| Worker API | `ot-code-api` |
| Worker API Base | https://ot-code-api.15038734526.workers.dev |
| Supabase schema | `ot_code` |
| License | PolyForm Noncommercial License 1.0.0 |

## 第一次部署约定

- 第一次生产部署分支：`main`
- 后续部署继续使用 `main`
- Cloudflare Pages 项目名保持 `ot-code`
- 稳定访问地址保持 `https://ot-code.pages.dev`

## 环境变量

Cloudflare Pages Functions / Worker 需要配置：

```text
SUPABASE_URL=<supabase-project-url>
SUPABASE_SERVICE_ROLE_KEY=<supabase-service-role-key>
SUPABASE_SCHEMA=ot_code
CORS_ALLOWED_ORIGINS=https://ot-code.pages.dev
```

只在 Cloudflare 控制台或 Wrangler secret 中配置真实值，不写入仓库。

## 数据库部署

执行脚本：

```powershell
supabase db query --linked --file supabase\schema.sql
```

脚本行为：

- 创建 `ot_code` schema。
- 创建用户、分类、商品、规格、购物车、订单、订单商品、穿搭内容表。
- 写入演示数据。
- 创建 `public.ot_code_rest()` RPC，供 Worker 受控访问 `ot_code` schema。

## 验证清单

- Pages URL 返回 200。
- `/health` 返回服务名和 schema。
- `/api/login` 使用演示账号登录成功，返回值不包含密码。
- `/api/summary` 返回商品、订单、穿搭、用户数量。
- `/api/goods/list` 返回商品列表。
- 前台商品、购物车、订单流转可操作。
- 后台商品新增、编辑、删除可操作。
- README 展示演示地址、账号、截图和许可证。
- 密钥扫描不发现真实平台令牌、支付密钥、数据库密码。

## 部署命令

```powershell
npx wrangler@3 pages project create ot-code --production-branch main
npx wrangler@3 pages deploy original-site --project-name ot-code --branch main
```

Worker：

```powershell
npx wrangler@3 deploy --config worker\wrangler.toml
```
