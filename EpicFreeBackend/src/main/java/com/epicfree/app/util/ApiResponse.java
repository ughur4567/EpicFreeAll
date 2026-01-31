package com.epicfree.app.util;

public class ApiResponse<T> {
  public boolean ok;
  public T data;
  public ApiError error;

  public static <T> ApiResponse<T> ok(T data) {
    ApiResponse<T> r = new ApiResponse<>();
    r.ok = true;
    r.data = data;
    return r;
  }

  public static <T> ApiResponse<T> fail(String code, String message) {
    ApiResponse<T> r = new ApiResponse<>();
    r.ok = false;
    r.error = new ApiError(code, message);
    return r;
  }
}
