package nl.finwijzer.poc.model;

import jakarta.persistence.*;

@Entity
public class Onderwerp {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String naam;
}