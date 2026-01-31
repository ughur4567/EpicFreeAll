package com.epicfree.app.library.service;

import com.epicfree.app.exception.BadRequestException;
import com.epicfree.app.exception.NotFoundException;
import com.epicfree.app.game.repo.GameRepository;
import com.epicfree.app.library.dto.AddToLibraryRequest;
import com.epicfree.app.library.dto.LibraryItemDto;
import com.epicfree.app.library.entity.LibraryItem;
import com.epicfree.app.library.mapper.LibraryMapper;
import com.epicfree.app.library.repo.LibraryRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
public class LibraryService {
  private final LibraryRepository library;
  private final GameRepository games;
  private final LibraryMapper mapper = new LibraryMapper();

  public LibraryService(LibraryRepository library, GameRepository games) {
    this.library = library;
    this.games = games;
  }

  @Transactional
  public LibraryItemDto add(AddToLibraryRequest req) {
    if (!games.existsById(req.gameId)) throw new NotFoundException("game_not_found");
    if (library.existsByUserIdAndGameId(req.userId, req.gameId)) throw new BadRequestException("already_in_library");
    LibraryItem i = new LibraryItem();
    i.userId = req.userId;
    i.gameId = req.gameId;
    return mapper.toDto(library.save(i));
  }

  @Transactional(readOnly = true)
  public List<LibraryItemDto> list(Long userId) {
    return library.findByUserId(userId).stream().map(mapper::toDto).toList();
  }

  @Transactional
  public void remove(Long userId, Long gameId) {
    LibraryItem item = library.findByUserIdAndGameId(userId, gameId).orElseThrow(() -> new NotFoundException("library_item_not_found"));
    library.delete(item);
  }
}
