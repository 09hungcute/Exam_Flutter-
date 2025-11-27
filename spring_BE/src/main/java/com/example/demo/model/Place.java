package com.example.demo.model;
import jakarta.persistence.*;
import lombok.*;
@Entity @Data @AllArgsConstructor @NoArgsConstructor @Builder
public class Place {
  @Id @GeneratedValue(strategy = GenerationType.IDENTITY)
  private Long id;
  private String name;
  private String imageUrl;
  private String description;
}