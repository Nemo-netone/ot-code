package com.cow.horse.mapper;

import com.cow.horse.entity.Good;
import com.cow.horse.entity.GoodStandard;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.cow.horse.entity.dto.GoodDTO;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;
import org.apache.ibatis.annotations.Update;

import java.math.BigDecimal;
import java.util.List;

public interface GoodMapper extends BaseMapper<Good> {//自定义

    @Select("select * from good_standard where good_id = #{id}")//查询某个商品的规格
    List<GoodStandard> getStandardById(int id);

    List<GoodDTO> findFrontGoods();//查询前端展示的商品

    @Update("update good set is_delete = 1 where id = #{id}")//假删除（软删除）
    void fakeDelete(Long id);

    void insertGood(@Param("good") Good good);//插入商品

    @Select("SELECT discount * MIN(price) FROM good_standard gs, good WHERE good.id = gs.good_id AND good.id = #{id} ")
    BigDecimal getMinPrice(Long id);//获取商品最低折扣价

    boolean saleGood(@Param("id")Long goodId,@Param("count") int count,@Param("money") BigDecimal totalPrice);//商品销量更新


    @Select("SELECT * FROM `good` WHERE is_delete = 0 ORDER BY sale_money DESC LIMIT 0,#{num}")
    List<Good> getSaleRank(int num);//获取销售排行榜
}
