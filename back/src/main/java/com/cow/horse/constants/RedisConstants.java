package com.cow.horse.constants;

public class RedisConstants {//这段代码是一个 Redis 缓存相关的常量类
    public static final String USER_TOKEN_KEY = "user:token:";//定义 用户 Token 在 Redis 中的 Key 前缀。
    public static final Integer USER_TOKEN_TTL = 180;//用户 Token 在 Redis 中的 存活时间（单位：分钟）。

    public static final String GOOD_TOKEN_KEY = "good:id:";//定义 商品缓存的 Key 前缀。
    public static final Integer GOOD_TOKEN_TTL = 30;//商品数据在 Redis 中的 存活时间（单位：分钟）
}
