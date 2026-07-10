package com.cow.horse.config;

import com.cow.horse.interceptor.AuthorityInterceptor;
import com.cow.horse.interceptor.JwtInterceptor;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.config.annotation.InterceptorRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;

import javax.annotation.Resource;

@Configuration
public class InterceptorConfig implements WebMvcConfigurer {
    @Resource
    JwtInterceptor jwtInterceptor;
    @Resource
    AuthorityInterceptor authorityInterceptor;
    @Override
    public void addInterceptors(InterceptorRegistry registry) {
        //jwt拦截器
        registry.addInterceptor(jwtInterceptor)
                .addPathPatterns("/**")
                .excludePathPatterns("/login","/register","/file/**","/file/custom/","/avatar/**","/api/good/**","/api/icon/**",
                        "/api/category/**","/api/market/**","/api/carousel/**", "/alipay/**", "/alipay/pay**", "/api/fashion/**")
                .order(0)
        ;
        //权限校验拦截器
        registry.addInterceptor(authorityInterceptor)
                .addPathPatterns("/**")
                .excludePathPatterns("/alipay/**", "/alipay/pay**")
                .order(1)
        ;

        WebMvcConfigurer.super.addInterceptors(registry);
    }


}
