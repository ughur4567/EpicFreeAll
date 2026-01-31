package com.epicfree.app.library.mapper;

import com.epicfree.app.library.dto.LibraryItemDto;
import com.epicfree.app.library.entity.LibraryItem;
import com.epicfree.app.util.BaseMapper;

public class LibraryMapper implements BaseMapper<LibraryItem, LibraryItemDto> {
  @Override
  public LibraryItemDto toDto(LibraryItem e) {
    LibraryItemDto d = new LibraryItemDto();
    d.id = e.id;
    d.userId = e.userId;
    d.gameId = e.gameId;
    return d;
  }

  @Override
  public LibraryItem toEntity(LibraryItemDto d) {
    LibraryItem e = new LibraryItem();
    e.id = d.id;
    e.userId = d.userId;
    e.gameId = d.gameId;
    return e;
  }
}
