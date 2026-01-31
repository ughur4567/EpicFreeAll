package com.epicfree.app.auth.service;

import com.epicfree.app.auth.dto.*;
import com.epicfree.app.auth.entity.User;
import com.epicfree.app.auth.mapper.UserMapper;
import com.epicfree.app.auth.repo.UserRepository;
import com.epicfree.app.exception.BadRequestException;
import com.epicfree.app.exception.NotFoundException;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
public class AuthService {
  private final UserRepository users;
  private final PasswordService passwords;
  private final TokenService tokens;
  private final UserMapper mapper = new UserMapper();

  public AuthService(UserRepository users, PasswordService passwords, TokenService tokens) {
    this.users = users;
    this.passwords = passwords;
    this.tokens = tokens;
  }

  @Transactional
  public AuthResponse signup(SignupRequest req) {
    if (users.existsByEmail(req.email)) throw new BadRequestException("email_already_used");
    User u = new User();
    u.email = req.email.toLowerCase();
    u.passwordHash = passwords.hash(req.password);
    u.displayName = req.displayName;
    u.role = "USER";
    u = users.save(u);
    AuthResponse r = new AuthResponse();
    r.user = mapper.toDto(u);
    r.token = tokens.issue(u.id, u.role);
    return r;
  }

  @Transactional(readOnly = true)
  public AuthResponse login(LoginRequest req) {
    User u = users.findByEmail(req.email.toLowerCase()).orElseThrow(() -> new NotFoundException("user_not_found"));
    if (!passwords.matches(req.password, u.passwordHash)) throw new BadRequestException("invalid_credentials");
    AuthResponse r = new AuthResponse();
    r.user = mapper.toDto(u);
    r.token = tokens.issue(u.id, u.role);
    return r;
  }
}
