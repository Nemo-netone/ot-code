package com.cow.horse.controller;

import cn.hutool.json.JSONObject;
import com.alipay.api.AlipayApiException;
import com.alipay.api.AlipayClient;
import com.alipay.api.DefaultAlipayClient;
import com.alipay.api.request.AlipayTradePagePayRequest;
import com.cow.horse.config.AlipayConfig;
import com.cow.horse.service.OrderService;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.Map;

@RestController
@RequestMapping("/alipay")
public class AlipayController {

    //支付宝沙箱网关地址

    private static final String GATEWAY_URL = "https://openapi-sandbox.dl.alipaydev.com/gateway.do";

    private static final String FORMAT = "JSON";

    private static final String CHARSET = "UTF-8";

    // 签名方式
    private static final String SIGN_TYPE = "RSA2";

    @Resource
    private AlipayConfig alipayConfig;

    @Resource
    private OrderService orderService;

    @GetMapping("/pay/{orderNo}")
    public void pay(@PathVariable String orderNo, HttpServletResponse httpResponse) throws IOException {
        // 修改状态
        orderService.payOrder(orderNo);
        Map<String, Object> orderMap = orderService.selectOneByOrderNo(orderNo);
        // 1. 创建Client, 通过SDK提供的Client,负责调用支付宝的API
        AlipayClient alipayClient = new DefaultAlipayClient(
                GATEWAY_URL, alipayConfig.getAppId(),
                alipayConfig.getAppPrivateKey(), FORMAT, CHARSET,
                alipayConfig.getAlipayPublicKey(), SIGN_TYPE
        );
        // 2.创建Request并设置Request参数
        AlipayTradePagePayRequest request = new AlipayTradePagePayRequest(); //发送请求的Request类
        request.setNotifyUrl(alipayConfig.notifyUrl);
        JSONObject bizContent = new JSONObject();
        bizContent.set("out_trade_no", orderMap.get("order_no"));
        bizContent.set("total_amount", orderMap.get("total_price"));
        bizContent.set("subject", "雪地靴商品订单"); //支付名称
        bizContent.set("product_code", "FAST_INSTANT_TRADE_PAY"); //固定配置
        request.setBizContent(bizContent.toString());
        request.setReturnUrl("http://localhost:9192/orderlist"); //支付完成之后的跳转地址
        // 执行请求，拿到响应的结果，返回给浏览器
        String form = "";
        try{
            form = alipayClient.pageExecute(request).getBody(); // 调用SDK生成表单
        } catch (AlipayApiException e) {
            e.printStackTrace();
        }

        httpResponse.setContentType("text/html;charset=" + CHARSET);
        httpResponse.getWriter().write(form);
        httpResponse.getWriter().flush();
        httpResponse.getWriter().close();

        // 设置订单状态为已支付
    }

    @GetMapping("/hello/{orderNo}")

    public String hello(@PathVariable String orderNo){
        return orderNo;
    }

}
