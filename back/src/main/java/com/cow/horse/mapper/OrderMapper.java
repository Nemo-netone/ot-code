package com.cow.horse.mapper;

import com.cow.horse.entity.Order;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import org.apache.ibatis.annotations.MapKey;
import org.apache.ibatis.annotations.Update;

import java.util.List;
import java.util.Map;

public interface OrderMapper extends BaseMapper<Order> {
    @Update("update t_order set state = '已支付' where order_no = #{orderNo}")
    void payOrder(String orderNo);//手写 SQL 更新订单状态

    @MapKey("id")
    List<Map<String, Object>> selectByUserId(int userId);//查询用户订单列表


    @Update("update t_order set state = '已收货' where order_no = #{orderNo}")
    boolean receiveOrder(String orderNo);//确认收货

    Map<String, Object> selectByOrderNo(String orderNo);//根据订单编号查询订单信息

    Map<String, Object> selectOneByOrderNo(String orderNo);
}
