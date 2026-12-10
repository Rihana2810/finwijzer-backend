package nl.finwijzer.poc.model;

import jakarta.persistence.*;

@Entity
public class Stap {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private int volgorde;

    @Column(length = 500)
    private String omschrijving;

    @ManyToOne
    private Regeling regeling;
}