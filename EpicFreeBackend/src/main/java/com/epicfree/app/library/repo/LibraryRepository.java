package com.epicfree.app.library.repo;

import com.epicfree.app.library.entity.LibraryItem;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;

public interface LibraryRepository extends JpaRepository<LibraryItem, Long> {
  List<LibraryItem> findByUserId(Long userId);
  Optional<LibraryItem> findByUserIdAndGameId(Long userId, Long gameId);
  boolean existsByUserIdAndGameId(Long userId, Long gameId);
}
