package com.epicfree.app.util;

public interface BaseMapper<E, D> {
  D toDto(E e);
  E toEntity(D d);
}
