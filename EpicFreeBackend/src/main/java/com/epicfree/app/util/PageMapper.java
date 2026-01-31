package com.epicfree.app.util;

import org.springframework.data.domain.Page;

import java.util.List;
import java.util.function.Function;

public class PageMapper {
  public static <T, R> PageDto<R> map(Page<T> page, Function<T, R> fn) {
    PageDto<R> dto = new PageDto<>();
    dto.items = page.getContent().stream().map(fn).toList();
    dto.total = page.getTotalElements();
    dto.page = page.getNumber();
    dto.size = page.getSize();
    return dto;
  }
}
