package com.epicfree.app.auth.mapper;

import com.epicfree.app.auth.dto.UserDto;
import com.epicfree.app.auth.entity.User;
import com.epicfree.app.util.BaseMapper;

public class UserMapper implements BaseMapper<User, UserDto> {
  @Override
  public UserDto toDto(User u) {
    UserDto d = new UserDto();
    d.id = u.id;
    d.email = u.email;
    d.displayName = u.displayName;
    d.role = u.role;
    return d;
  }

  @Override
  public User toEntity(UserDto d) {
    User u = new User();
    u.id = d.id;
    u.email = d.email;
    u.displayName = d.displayName;
    u.role = d.role;
    return u;
  }
}
