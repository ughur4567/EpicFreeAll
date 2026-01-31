package com.epicfree.app.exception;

import com.epicfree.app.util.ApiResponse;
import jakarta.validation.ConstraintViolationException;
import org.springframework.http.HttpStatus;
import org.springframework.web.bind.MethodArgumentNotValidException;
import org.springframework.web.bind.annotation.*;

@RestControllerAdvice
public class GlobalExceptionHandler {

  @ExceptionHandler(NotFoundException.class)
  @ResponseStatus(HttpStatus.NOT_FOUND)
  public ApiResponse<Void> notFound(NotFoundException e) {
    return ApiResponse.fail("NOT_FOUND", e.getMessage());
  }

  @ExceptionHandler(BadRequestException.class)
  @ResponseStatus(HttpStatus.BAD_REQUEST)
  public ApiResponse<Void> bad(BadRequestException e) {
    return ApiResponse.fail("BAD_REQUEST", e.getMessage());
  }

  @ExceptionHandler(MethodArgumentNotValidException.class)
  @ResponseStatus(HttpStatus.BAD_REQUEST)
  public ApiResponse<Void> invalid(MethodArgumentNotValidException e) {
    String msg = e.getBindingResult().getFieldErrors().isEmpty()
        ? "validation_error"
        : e.getBindingResult().getFieldErrors().get(0).getField() + " " + e.getBindingResult().getFieldErrors().get(0).getDefaultMessage();
    return ApiResponse.fail("VALIDATION", msg);
  }

  @ExceptionHandler(ConstraintViolationException.class)
  @ResponseStatus(HttpStatus.BAD_REQUEST)
  public ApiResponse<Void> invalid2(ConstraintViolationException e) {
    return ApiResponse.fail("VALIDATION", e.getMessage());
  }

  @ExceptionHandler(Exception.class)
  @ResponseStatus(HttpStatus.INTERNAL_SERVER_ERROR)
  public ApiResponse<Void> any(Exception e) {
    return ApiResponse.fail("SERVER_ERROR", "something_went_wrong");
  }
}
