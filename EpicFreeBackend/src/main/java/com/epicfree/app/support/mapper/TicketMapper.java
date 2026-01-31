package com.epicfree.app.support.mapper;

import com.epicfree.app.support.dto.TicketDto;
import com.epicfree.app.support.entity.Ticket;
import com.epicfree.app.util.BaseMapper;

public class TicketMapper implements BaseMapper<Ticket, TicketDto> {
  @Override
  public TicketDto toDto(Ticket t) {
    TicketDto d = new TicketDto();
    d.id = t.id;
    d.userId = t.userId;
    d.message = t.message;
    d.status = t.status;
    d.createdAt = t.createdAt;
    return d;
  }

  @Override
  public Ticket toEntity(TicketDto d) {
    Ticket t = new Ticket();
    t.id = d.id;
    t.userId = d.userId;
    t.message = d.message;
    t.status = d.status;
    t.createdAt = d.createdAt;
    return t;
  }
}
