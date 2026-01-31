package com.epicfree.app.auth.dto;

import jakarta.validation.constraints.*;

public class SignupRequest {
  @Email @NotBlank
  public String email;

  @NotBlank @Size(min = 6, max = 72)
  public String password;

  @NotBlank @Size(min = 2, max = 40)
  public String displayName;
}
