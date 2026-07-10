package com.cow.horse.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.cow.horse.entity.Fashion;
import com.cow.horse.entity.Good;
import com.cow.horse.entity.GoodStandard;
import com.cow.horse.entity.dto.GoodDTO;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;
import org.apache.ibatis.annotations.Update;

import java.math.BigDecimal;
import java.util.List;

public interface FashionMapper extends BaseMapper<Fashion> {

    @Update("update fashion set is_delete = 1 where id = #{id}")
    void fakeDelete(Long id);

    @Update("update fashion set title = #{fashion.title} and content = #{fashion.content} and imgs = #{fashion.imgs} where id = #{id}")
    void updateFashion(Long id, @Param("fashion") Fashion fashion);

    void insertFashion(@Param("fashion") Fashion fashion);
}
