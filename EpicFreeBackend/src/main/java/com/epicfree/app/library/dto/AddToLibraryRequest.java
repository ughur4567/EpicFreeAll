package com.epicfree.app.library.dto;

import jakarta.validation.constraints.*;

public class AddToLibraryRequest {
  @NotNull
  public Long userId;

  @NotNull
  public Long gameId;
}
