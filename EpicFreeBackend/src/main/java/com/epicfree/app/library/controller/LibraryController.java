package com.epicfree.app.library.controller;

import com.epicfree.app.library.dto.AddToLibraryRequest;
import com.epicfree.app.library.dto.LibraryItemDto;
import com.epicfree.app.library.service.LibraryService;
import com.epicfree.app.util.ApiResponse;
import jakarta.validation.Valid;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/library")
public class LibraryController {
  private final LibraryService library;

  public LibraryController(LibraryService library) {
    this.library = library;
  }

  @GetMapping("/{userId}")
  public ApiResponse<List<LibraryItemDto>> list(@PathVariable Long userId) {
    return ApiResponse.ok(library.list(userId));
  }

  @PostMapping
  public ApiResponse<LibraryItemDto> add(@RequestBody @Valid AddToLibraryRequest req) {
    return ApiResponse.ok(library.add(req));
  }

  @DeleteMapping
  public ApiResponse<Void> remove(@RequestParam Long userId, @RequestParam Long gameId) {
    library.remove(userId, gameId);
    return ApiResponse.ok(null);
  }
}
