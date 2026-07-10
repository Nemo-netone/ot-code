# OT Code 雪地靴商城

雪地靴商城是一个鞋品电商演示系统，覆盖商品展示、购物车、订单流转、穿搭内容和后台商品管理。

[![Demo Online](https://img.shields.io/badge/Demo-Online-0f766e)](https://ot-code.pages.dev)
![License Noncommercial](https://img.shields.io/badge/License-Noncommercial-a93655)
![Frontend Cloudflare Pages](https://img.shields.io/badge/Frontend-Cloudflare%20Pages-b7791f)
![Backend Cloudflare Workers](https://img.shields.io/badge/Backend-Cloudflare%20Workers-0f766e)
![Database Supabase](https://img.shields.io/badge/Database-Supabase-1c2320)

## 在线演示

- 演示地址：https://ot-code.pages.dev
- GitHub：https://github.com/Nemo-netone/ot-code
- 演示账号：`admin / 123456`
- 生产分支：`main`

## 截图

![首页](docs/screenshots/home.png)
![后台](docs/screenshots/admin.png)
![移动端](docs/screenshots/mobile.png)

## 功能

- 前台商城：商品列表、分类筛选、关键词搜索、商品卡片、购物车。
- 订单流程：从购物车生成订单，支持待付款、已支付、已发货、已收货状态流转。
- 后台管理：演示账号登录、商品新增、编辑、删除、库存和价格维护。
- 内容运营：穿搭内容列表，用于展示鞋品搭配场景。
- 数据概览：商品数、订单数、穿搭内容数、演示账号数。

## 架构

```text
浏览器
  -> Cloudflare Pages: site/
  -> Pages Functions / Cloudflare Worker: /api/*
  -> Supabase RPC: public.ot_code_rest()
  -> Supabase isolated schema: ot_code
```

原始项目保留了 `frontV3/` Vue 2 前端和 `back/` Spring Boot 后端源码。线上演示层放在 `site/`、`worker/` 和 `supabase/`，用于在 Cloudflare 免费/轻量环境中稳定运行核心业务。

## 本地运行

静态页面可以直接预览：

```powershell
npx wrangler@3 pages dev site
```

原始 Vue 前端：

```powershell
cd frontV3
npm install
npm run serve
```

原始 Spring Boot 后端：

```powershell
cd back
mvn spring-boot:run
```

后端配置使用环境变量占位，见 `back/src/main/resources/application.yml`。不要把真实数据库密码、支付密钥或平台令牌写入仓库。

## 数据库

Supabase 使用独立 schema：

```text
ot_code
```

初始化脚本：

```text
supabase/schema.sql
```

该脚本只创建和写入 `ot_code` schema，并创建 `public.ot_code_rest()` 作为 Worker 的受控访问入口。

## 部署

详见 [docs/deployment.md](docs/deployment.md)。

## 账号

详见 [docs/accounts.md](docs/accounts.md)。这里只记录公开演示账号，不记录平台密钥、数据库密码或云服务令牌。

## 许可证

本项目使用 PolyForm Noncommercial License 1.0.0。允许非商业使用、学习和修改；商业使用需要作者另行授权。

## 已知边界

- 线上版本是面向作品集展示的 Cloudflare Worker 兼容层，不运行完整 Spring Boot 支付链路。
- 支付相关配置已脱敏为环境变量占位；演示环境不调用真实支付。
- 文件上传和支付回调不在当前线上演示范围内。
- 原始素材中的大型视频文件未纳入公开仓库；线上演示使用封面图和商品图完成展示。
