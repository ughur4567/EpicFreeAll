package com.epicfree.app.support.controller;

import com.epicfree.app.support.dto.*;
import com.epicfree.app.support.service.TicketService;
import com.epicfree.app.util.ApiResponse;
import jakarta.validation.Valid;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/support")
public class TicketController {
  private final TicketService tickets;

  public TicketController(TicketService tickets) {
    this.tickets = tickets;
  }

  @PostMapping("/tickets")
  public ApiResponse<TicketDto> create(@RequestBody @Valid TicketCreateRequest req) {
    return ApiResponse.ok(tickets.create(req));
  }

  @GetMapping("/tickets")
  public ApiResponse<List<TicketDto>> listByUser(@RequestParam Long userId) {
    return ApiResponse.ok(tickets.listByUser(userId));
  }

  @GetMapping("/tickets/{id}")
  public ApiResponse<TicketDto> get(@PathVariable Long id) {
    return ApiResponse.ok(tickets.get(id));
  }

  @PutMapping("/tickets/{id}")
  public ApiResponse<TicketDto> update(@PathVariable Long id, @RequestBody @Valid TicketUpdateRequest req) {
    return ApiResponse.ok(tickets.updateStatus(id, req));
  }

  @DeleteMapping("/tickets/{id}")
  public ApiResponse<Void> delete(@PathVariable Long id) {
    tickets.delete(id);
    return ApiResponse.ok(null);
  }
}
