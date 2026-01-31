package com.epicfree.app.auth.controller;

import com.epicfree.app.auth.dto.*;
import com.epicfree.app.auth.service.AuthService;
import com.epicfree.app.util.ApiResponse;
import jakarta.validation.Valid;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/auth")
public class AuthController {
  private final AuthService auth;

  public AuthController(AuthService auth) {
    this.auth = auth;
  }

  @PostMapping("/signup")
  public ApiResponse<AuthResponse> signup(@RequestBody @Valid SignupRequest req) {
    return ApiResponse.ok(auth.signup(req));
  }

  @PostMapping("/login")
  public ApiResponse<AuthResponse> login(@RequestBody @Valid LoginRequest req) {
    return ApiResponse.ok(auth.login(req));
  }
}
