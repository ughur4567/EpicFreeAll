package com.epicfree.app.auth.service;

import org.springframework.stereotype.Service;

import java.nio.charset.StandardCharsets;
import java.util.Base64;

@Service
public class TokenService {
  public String issue(Long userId, String role) {
    String payload = userId + ":" + role + ":" + System.currentTimeMillis();
    return Base64.getUrlEncoder().withoutPadding().encodeToString(payload.getBytes(StandardCharsets.UTF_8));
  }
}
