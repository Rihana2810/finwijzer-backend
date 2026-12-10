package nl.finwijzer.poc.model;

import jakarta.persistence.*;

@Entity
public class Beheerder {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(unique = true)
    private String gebruikersnaam;

    private String wachtwoordHash;

    // getters en setters
}