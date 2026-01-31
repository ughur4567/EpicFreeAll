package com.epicfree.app.support.entity;

import jakarta.persistence.*;

@Entity
@Table(name = "tickets")
public class Ticket {
  @Id
  @GeneratedValue(strategy = GenerationType.IDENTITY)
  public Long id;

  @Column(nullable = false)
  public Long userId;

  @Column(nullable = false, length = 2000)
  public String message;

  @Column(nullable = false)
  public String status;

  @Column(nullable = false)
  public long createdAt;
}
