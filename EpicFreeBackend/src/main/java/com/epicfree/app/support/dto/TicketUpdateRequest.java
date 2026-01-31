package com.epicfree.app.support.dto;

import jakarta.validation.constraints.*;

public class TicketUpdateRequest {
  @NotBlank
  public String status;
}
