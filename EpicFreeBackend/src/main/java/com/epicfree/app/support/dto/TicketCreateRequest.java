package com.epicfree.app.support.dto;

import jakarta.validation.constraints.*;

public class TicketCreateRequest {
  @NotNull
  public Long userId;

  @NotBlank @Size(min = 1, max = 2000)
  public String message;
}
