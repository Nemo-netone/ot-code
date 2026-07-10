package com.cow.horse.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.cow.horse.entity.User;
import org.apache.ibatis.annotations.Mapper;
@Mapper
public interface UserMapper extends BaseMapper<User> {
    /*
    @Mapper 注解这个注解让 Spring 知道 UserMapper 是一个 MyBatis 的 Mapper 接口，
    能被 Spring 自动扫描 并注入到 Service 层使用。
    继承 BaseMapper<User>BaseMapper<User> 直接提供 常见的数据库操作方法
     UserMapper 继承了 MyBatis-Plus 提供的 BaseMapper<User>，
    这意味着 MyBatis-Plus 会自动提供 增删改查 操作，不需要手写 SQL 语句。
        以下为引入mybatis-plus之前的操作
    @Select("select * from sys_user")
    List<User> findFrontGoods();
    @Insert("insert into sys_user(username,password,nickname,email,phone,address) " +
        "values (#{username},#{password},#{nickname},#{email},#{phone},#{address})")
    int insert(User user);

    int update(User user);

    @Delete("delete from sys_user where id = #{id}")
    int deleteById(@Param("id") int id);

    List<User> selectPage(int index,int pageSize,String username,String nickname);

    int searchTotal(String username, String nickname);

     */
}
