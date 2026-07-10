package com.cow.horse.service;

import cn.hutool.core.bean.BeanUtil;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.cow.horse.common.Result;
import com.cow.horse.constants.Constants;
import com.cow.horse.entity.LoginForm;
import com.cow.horse.entity.User;
import com.cow.horse.entity.dto.UserDTO;
import com.cow.horse.mapper.UserMapper;
import com.cow.horse.utils.TokenUtils;
import com.cow.horse.constants.RedisConstants;
import com.cow.horse.exception.ServiceException;
import org.springframework.beans.BeanUtils;
import org.springframework.data.redis.core.RedisTemplate;
import org.springframework.stereotype.Service;
import org.springframework.util.ObjectUtils;

import javax.annotation.Resource;
import java.io.Serializable;
import java.util.concurrent.TimeUnit;


@Service
public class UserService extends ServiceImpl<UserMapper, User> {
    @Resource
    RedisTemplate<String,User> redisTemplate;

    public UserDTO login(LoginForm loginForm) {
        QueryWrapper<User> queryWrapper = new QueryWrapper<>();
        queryWrapper.eq("username",loginForm.getUsername());//eq("字段名", 值) 代表 等值查询，相当于：SELECT * FROM sys_user WHERE username = 'xxx';loginForm.getUsername() 获取用户输入的用户名。
        queryWrapper.eq("password",loginForm.getPassword());
        User user = getOne(queryWrapper); //这是 MyBatis-Plus 提供的 查询单个对象 的方法，作用是 根据查询条件获取一条用户数据。
        if(user == null) {
            throw new ServiceException(Constants.CODE_403,"用户名或密码错误");
        }
        String token = TokenUtils.genToken(user.getId().toString(), user.getUsername());
        //把用户存到redis中
        redisTemplate.opsForValue().set(RedisConstants.USER_TOKEN_KEY + token,user);
        //jwt不设置过期时间，只设置redis过期时间。
        redisTemplate.expire(RedisConstants.USER_TOKEN_KEY +token, RedisConstants.USER_TOKEN_TTL, TimeUnit.MINUTES);
        //把查到的user的一些属性赋值给userDTO
        UserDTO userDTO = BeanUtil.copyProperties(user,UserDTO.class);
        //设置token
        userDTO.setToken(token);
        return userDTO;
    }

    public User register(LoginForm loginForm) {
        QueryWrapper<User> queryWrapper = new QueryWrapper<>();// 1️⃣ 创建 QueryWrapper 用于构造 SQL 查询条件
        queryWrapper.eq("username",loginForm.getUsername());// 2️⃣ 查询数据库中是否已经存在该用户名
        User user = getOne(queryWrapper); // 3️⃣ 获取符合条件的用户（如果有的话）
        if(user!=null){// 4️⃣ 如果用户名已存在
            throw new ServiceException(Constants.CODE_403,"用户名已被使用"); // 5️⃣ 抛出异常，提示用户名已被注册
        }else{// 6️⃣ 如果用户名没有被注册
            user = new User();// 7️⃣ 创建新的 User 对象
            BeanUtils.copyProperties(loginForm,user); // 8️⃣ 将前端传来的 loginForm 数据复制到 user 对象中
            user.setNickname("新用户"); // 9️⃣ 设置默认昵称
            user.setRole("user"); // 🔟 设置默认角色为 "user"
            save(user); // 1️⃣1️⃣ 保存新用户到数据库
            return user;// 1️⃣2️⃣ 返回注册成功的用户信息
        }
    }

    public User getOne(String username){
        QueryWrapper<User> queryWrapper = new QueryWrapper<>();
        queryWrapper.eq("username",username);
        return getOne(queryWrapper);
    }

    public Result saveUpdate(User user) {
        if(user.getId() != null) {// 1️⃣ 如果用户有 id，表示是修改操作
            // 修改
            User old = this.baseMapper.selectById(user.getId()); // 2️⃣ 根据 id 查询出原来的用户信息
            old.setNickname(ObjectUtils.isEmpty(user.getNickname()) ? old.getNickname() : user.getNickname()); // 3️⃣ 设置昵称，如果用户传了新的昵称则更新，否则保持原有昵称
            old.setAvatarUrl(ObjectUtils.isEmpty(user.getAvatarUrl()) ? old.getAvatarUrl() : user.getAvatarUrl()); // 4️⃣ 同理，更新头像
            old.setRole(ObjectUtils.isEmpty(user.getRole()) ? old.getRole() : user.getRole());// 5️⃣ 更新角色
            old.setPhone(ObjectUtils.isEmpty(user.getPhone()) ? old.getPhone() : user.getPhone()); // 6️⃣ 更新电话
            old.setEmail(ObjectUtils.isEmpty(user.getEmail()) ? old.getEmail() : user.getEmail()); // 7️⃣ 更新邮箱
            old.setAddress(ObjectUtils.isEmpty(user.getAddress()) ? old.getAddress() : user.getAddress()); // 8️⃣ 更新地址
            super.updateById(old);// 9️⃣ 执行更新操作，保存修改后的用户信息
            return Result.success("修改成功");
        } else {
            // 新增// 11️⃣ 如果没有 id，表示是新增操作
            if(!ObjectUtils.isEmpty(this.getOne(user.getUsername()))) {// 12️⃣ 检查用户名是否已存在
                return Result.error("400", "用户名已存在");
            }
            user.setPassword(user.getNewPassword()); // 14️⃣ 设置用户密码（通常是从前端传入的临时密码）
            super.save(user); // 15️⃣ 执行保存操作，将新用户保存到数据库
            return Result.success("新增成功");
        }
    }

    @Override
    public boolean removeById(Serializable id) {//这段代码是 UserService 类中的 removeById 方法的重写，目的是删除指定 ID 的用户记录。
        return super.removeById(id);
    }

    /**
     * 重置密码
     *
     * @param id          用户id
     * @param newPassword 新密码
     */
    public void resetPassword(String id, String newPassword) {
        User user = this.getById(id);
        if(user == null) {
            return;
        }
        user.setPassword(newPassword);
        this.updateById(user);
    }
}
