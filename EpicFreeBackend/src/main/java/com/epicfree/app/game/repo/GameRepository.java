package com.epicfree.app.game.repo;

import com.epicfree.app.game.entity.Game;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;

public interface GameRepository extends JpaRepository<Game, Long> {
  Page<Game> findByTitleContainingIgnoreCase(String q, Pageable pageable);
}
