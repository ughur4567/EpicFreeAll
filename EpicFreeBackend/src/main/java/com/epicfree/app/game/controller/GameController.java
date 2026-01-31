package com.epicfree.app.game.controller;

import com.epicfree.app.game.dto.*;
import com.epicfree.app.game.service.GameService;
import com.epicfree.app.util.ApiResponse;
import com.epicfree.app.util.PageDto;
import jakarta.validation.Valid;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/games")
public class GameController {
  private final GameService games;

  public GameController(GameService games) {
    this.games = games;
  }

  @GetMapping
  public ApiResponse<PageDto<GameDto>> list(@RequestParam(required = false) String q,
                                           @RequestParam(defaultValue = "0") int page,
                                           @RequestParam(defaultValue = "20") int size) {
    return ApiResponse.ok(games.list(q, page, size));
  }

  @GetMapping("/{id}")
  public ApiResponse<GameDto> get(@PathVariable Long id) {
    return ApiResponse.ok(games.get(id));
  }

  @PostMapping
  public ApiResponse<GameDto> create(@RequestBody @Valid GameCreateRequest req) {
    return ApiResponse.ok(games.create(req));
  }

  @PutMapping("/{id}")
  public ApiResponse<GameDto> update(@PathVariable Long id, @RequestBody @Valid GameUpdateRequest req) {
    return ApiResponse.ok(games.update(id, req));
  }

  @DeleteMapping("/{id}")
  public ApiResponse<Void> delete(@PathVariable Long id) {
    games.delete(id);
    return ApiResponse.ok(null);
  }
}
