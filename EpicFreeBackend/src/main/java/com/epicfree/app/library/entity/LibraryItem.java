package com.epicfree.app.library.entity;

import jakarta.persistence.*;

@Entity
@Table(name = "library_items",
       uniqueConstraints = @UniqueConstraint(columnNames = {"userId", "gameId"}))
public class LibraryItem {
  @Id
  @GeneratedValue(strategy = GenerationType.IDENTITY)
  public Long id;

  @Column(nullable = false)
  public Long userId;

  @Column(nullable = false)
  public Long gameId;
}
