package com.epicfree.app.game.mapper;

import com.epicfree.app.game.dto.GameDto;
import com.epicfree.app.game.entity.Game;
import com.epicfree.app.util.BaseMapper;

public class GameMapper implements BaseMapper<Game, GameDto> {

  @Override
  public GameDto toDto(Game g) {
    GameDto d = new GameDto();
    d.id = g.id;
    d.title = g.title;
    d.genre = g.genre;
    d.price = g.price;
    d.freeNow = g.freeNow;
    return d;
  }

  @Override
  public Game toEntity(GameDto d) {
    Game g = new Game();
    g.id = d.id;
    g.title = d.title;
    g.genre = d.genre;
    g.price = d.price;
    g.freeNow = d.freeNow;
    return g;
  }
}
