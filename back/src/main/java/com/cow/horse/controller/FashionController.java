package com.cow.horse.controller;

import com.cow.horse.annotation.Authority;
import com.cow.horse.common.Result;
import com.cow.horse.entity.AuthorityType;
import com.cow.horse.entity.Fashion;
import com.cow.horse.service.FashionService;
import org.springframework.web.bind.annotation.*;

import javax.annotation.Resource;

@RestController
@RequestMapping("/api/fashion")
public class FashionController {
    @Resource
    private FashionService fashionService;


    @Authority(AuthorityType.requireAuthority)
    @PostMapping
    public Result save(@RequestBody Fashion fashion) {
        return Result.success(fashionService.saveOrUpdateFashion(fashion));
    }


    @GetMapping("/fullPage")
    public Result findFullPage(
            @RequestParam(required = false, defaultValue = "1") Integer pageNum,
            @RequestParam(required = false, defaultValue = "10") Integer pageSize,
            @RequestParam(required = false, defaultValue = "") String searchText) {

        return Result.success(fashionService.findFullPage(pageNum,pageSize,searchText));
    }

//    @Authority(AuthorityType.requireAuthority)
    @DeleteMapping("/{id}")
    public Result delete(@PathVariable Long id) {
        fashionService.deleteGood(id);
        return Result.success();
    }

    @GetMapping("/{id}")
    public Result findById(@PathVariable Long id) {
        return Result.success(fashionService.getFashionById(id));
    }

}
