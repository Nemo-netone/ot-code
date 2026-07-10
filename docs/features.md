# 功能说明

## 功能树

```text
OT Code 雪地靴商城
├─ 前台商城
│  ├─ 商品列表
│  ├─ 分类筛选
│  ├─ 关键词搜索
│  └─ 加入购物车
├─ 交易流程
│  ├─ 购物车明细
│  ├─ 生成订单
│  └─ 订单状态流转
├─ 后台管理
│  ├─ 管理员登录
│  ├─ 商品新增
│  ├─ 商品编辑
│  └─ 商品删除
├─ 内容运营
│  └─ 穿搭内容展示
└─ 数据层
   ├─ Supabase ot_code schema
   └─ public.ot_code_rest RPC
```

## 文件归属

| 路径 | 职责 |
|---|---|
| `site/index.html` | 线上演示页面结构 |
| `site/styles.css` | 响应式界面、商品卡片、后台表单样式 |
| `site/app.js` | 前端交互、API 调用、购物车和订单状态 |
| `site/_worker.js` | Cloudflare Pages 同源 API |
| `worker/src/index.js` | 独立 Worker 入口 |
| `supabase/schema.sql` | 独立 schema、演示数据、RPC |
| `frontV3/` | 原始 Vue 2 前端源码 |
| `back/` | 原始 Spring Boot 后端源码 |

## 调用链

```text
用户点击商品加入购物车
  -> site/app.js addToCart()
  -> POST /api/cart/add
  -> site/_worker.js normalize(cart)
  -> Supabase public.ot_code_rest('cart', 'POST')
  -> ot_code.cart
  -> 前端刷新购物车
```

```text
后台保存商品
  -> site/app.js saveGood()
  -> POST /api/goods/add 或 /api/goods/update
  -> Worker 校验并规范字段
  -> Supabase RPC 写入 ot_code.goods
  -> 商品列表和后台列表同步刷新
```

## 使用场景

- 作品集展示：访问者打开 Pages 地址即可看到商城成品效果。
- 面试讲解：可以从前台购物流程讲到后台管理，再讲到 Worker + Supabase 的部署结构。
- 二次开发：保留原始 Spring Boot/Vue 代码，同时有一个可上线、可验证的轻量部署版本。

## 线上演示边界

- 演示环境不接入真实支付。
- 演示环境不开放真实文件上传。
- 原始后端支付配置已改为环境变量占位，避免公开仓库泄露密钥。
