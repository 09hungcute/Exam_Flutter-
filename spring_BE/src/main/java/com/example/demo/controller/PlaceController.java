package com.example.demo.controller;
import com.example.demo.model.Place;
import com.example.demo.repository.PlaceRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;
import java.util.List;

@RestController
@RequestMapping("/api/places")
@RequiredArgsConstructor
@CrossOrigin("*")
public class PlaceController {
  private final PlaceRepository placeRepository;

  @GetMapping
  public List<Place> getAllPlace() {
    return placeRepository.findAll();
  }
}