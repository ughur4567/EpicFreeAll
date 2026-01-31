package com.epicfree.app.support.service;

import com.epicfree.app.exception.NotFoundException;
import com.epicfree.app.support.dto.*;
import com.epicfree.app.support.entity.Ticket;
import com.epicfree.app.support.mapper.TicketMapper;
import com.epicfree.app.support.repo.TicketRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
public class TicketService {
  private final TicketRepository tickets;
  private final TicketMapper mapper = new TicketMapper();

  public TicketService(TicketRepository tickets) {
    this.tickets = tickets;
  }

  @Transactional
  public TicketDto create(TicketCreateRequest req) {
    Ticket t = new Ticket();
    t.userId = req.userId;
    t.message = req.message;
    t.status = "OPEN";
    t.createdAt = System.currentTimeMillis();
    return mapper.toDto(tickets.save(t));
  }

  @Transactional(readOnly = true)
  public List<TicketDto> listByUser(Long userId) {
    return tickets.findByUserId(userId).stream().map(mapper::toDto).toList();
  }

  @Transactional(readOnly = true)
  public TicketDto get(Long id) {
    return mapper.toDto(tickets.findById(id).orElseThrow(() -> new NotFoundException("ticket_not_found")));
  }

  @Transactional
  public TicketDto updateStatus(Long id, TicketUpdateRequest req) {
    Ticket t = tickets.findById(id).orElseThrow(() -> new NotFoundException("ticket_not_found"));
    t.status = req.status;
    return mapper.toDto(tickets.save(t));
  }

  @Transactional
  public void delete(Long id) {
    if (!tickets.existsById(id)) throw new NotFoundException("ticket_not_found");
    tickets.deleteById(id);
  }
}
