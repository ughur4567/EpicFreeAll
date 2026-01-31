package com.epicfree.app.game.service;

import com.epicfree.app.exception.NotFoundException;
import com.epicfree.app.game.dto.*;
import com.epicfree.app.game.entity.Game;
import com.epicfree.app.game.mapper.GameMapper;
import com.epicfree.app.game.repo.GameRepository;
import com.epicfree.app.util.PageDto;
import com.epicfree.app.util.PageMapper;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
public class GameService {
  private final GameRepository games;
  private final GameMapper mapper = new GameMapper();

  public GameService(GameRepository games) {
    this.games = games;
  }

  @Transactional
  public GameDto create(GameCreateRequest req) {
    Game g = new Game();
    g.title = req.title;
    g.genre = req.genre;
    g.price = req.price;
    g.freeNow = req.freeNow;
    return mapper.toDto(games.save(g));
  }

  @Transactional(readOnly = true)
  public GameDto get(Long id) {
    return mapper.toDto(games.findById(id).orElseThrow(() -> new NotFoundException("game_not_found")));
  }

  @Transactional(readOnly = true)
  public PageDto<GameDto> list(String q, int page, int size) {
    Pageable p = PageRequest.of(Math.max(0, page), Math.min(Math.max(1, size), 50));
    if (q == null || q.isBlank()) return PageMapper.map(games.findAll(p), mapper::toDto);
    return PageMapper.map(games.findByTitleContainingIgnoreCase(q, p), mapper::toDto);
  }

  @Transactional
  public GameDto update(Long id, GameUpdateRequest req) {
    Game g = games.findById(id).orElseThrow(() -> new NotFoundException("game_not_found"));
    g.title = req.title;
    g.genre = req.genre;
    g.price = req.price;
    g.freeNow = req.freeNow;
    return mapper.toDto(games.save(g));
  }

  @Transactional
  public void delete(Long id) {
    if (!games.existsById(id)) throw new NotFoundException("game_not_found");
    games.deleteById(id);
  }
}
