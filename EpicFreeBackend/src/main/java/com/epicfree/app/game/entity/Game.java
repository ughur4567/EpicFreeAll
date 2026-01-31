package com.epicfree.app.game.entity;

import jakarta.persistence.*;

@Entity
@Table(name = "games")
public class Game {
  @Id
  @GeneratedValue(strategy = GenerationType.IDENTITY)
  public Long id;

  @Column(nullable = false)
  public String title;

  @Column(nullable = false)
  public String genre;

  @Column(nullable = false)
  public double price;

  @Column(nullable = false)
  public boolean freeNow;
}
