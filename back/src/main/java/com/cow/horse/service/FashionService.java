package com.cow.horse.service;

import cn.hutool.core.util.StrUtil;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.core.toolkit.Wrappers;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.cow.horse.constants.Constants;
import com.cow.horse.entity.Fashion;
import com.cow.horse.entity.Good;
import com.cow.horse.exception.ServiceException;
import com.cow.horse.mapper.FashionMapper;
import org.springframework.stereotype.Service;

import javax.annotation.Resource;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

import static com.cow.horse.constants.RedisConstants.GOOD_TOKEN_KEY;

@Service
public class FashionService extends ServiceImpl<FashionMapper, Fashion> {

    @Resource
    private FashionMapper fashionMapper;

    //保存潮流信息
    public Long saveOrUpdateFashion(Fashion fashion) {
        if(fashion.getId()==null){
            DateTimeFormatter df = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss");
            fashion.setCreateTime(df.format(LocalDateTime.now()));
            fashionMapper.insertFashion(fashion);
        }else{
            saveOrUpdate(fashion);
        }
        return fashion.getId();
    }

    public IPage<Fashion> findFullPage(Integer pageNum, Integer pageSize, String searchText) {
        LambdaQueryWrapper<Fashion> query = Wrappers.<Fashion>lambdaQuery().orderByDesc(Fashion::getId);
        //对名称和描述进行模糊查询
        if (StrUtil.isNotBlank(searchText)) {
            query.like(Fashion::getTitle, searchText).or().like(Fashion::getContent,searchText);
        }
        //筛除掉已被删除
        query.eq(Fashion::getIsDelete,false);
        IPage<Fashion> page = this.page(new Page<>(pageNum, pageSize), query);
        return page;
    }

    //假删除
    public void deleteGood(Long id) {
        fashionMapper.fakeDelete(id);
    }

    //查询一个潮流的信息
    public Fashion getFashionById(Long id) {
        LambdaQueryWrapper<Fashion> queryWrapper = new LambdaQueryWrapper<>();
        queryWrapper.eq(Fashion::getIsDelete,false);
        queryWrapper.eq(Fashion::getId,id);
        Fashion dbFashion = getOne(queryWrapper);
        if(dbFashion!=null){
            return dbFashion;
        }
        //数据库中没有则返回异常
        throw new ServiceException(Constants.NO_RESULT,"无结果");
    }


}
