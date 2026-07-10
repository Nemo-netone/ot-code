package com.cow.horse.controller;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class WebController {
    @GetMapping("/alipayTest/hello")
    public String hello(){
        return "success";
    }

    @GetMapping("/alipayTest/notify")
    public String myNotify(){
        return "notify";
    }

}
