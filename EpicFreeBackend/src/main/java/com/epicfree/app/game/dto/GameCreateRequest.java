package com.epicfree.app.game.dto;

import jakarta.validation.constraints.*;

public class GameCreateRequest {
  @NotBlank @Size(min = 1, max = 120)
  public String title;

  @NotBlank @Size(min = 1, max = 60)
  public String genre;

  @DecimalMin("0.0")
  public double price;

  public boolean freeNow;
}
