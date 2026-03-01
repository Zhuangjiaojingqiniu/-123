package com.venue.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.github.pagehelper.PageInfo;
import com.venue.model.dto.user.UserUpdPwdDto;
import com.venue.model.dto.user.UserLoginDto;
import com.venue.model.entity.User;
import com.venue.model.dto.user.UserQueryDto;

import java.util.Map;

/**
 *
 */
public interface UserService extends IService<User> {

    Map<String, Object> login(UserLoginDto userLoginDto);

    PageInfo<User> getAll(Integer pIndex, Integer pSize, UserQueryDto userQueryDto);

    User getInfo(String token);

    Boolean updatePwd(UserUpdPwdDto userUpdPwdDto);
}
