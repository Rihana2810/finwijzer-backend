package nl.finwijzer.poc.model;

import jakarta.persistence.*;

@Entity
public class Instantie {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String naam;
    private String websiteUrl;

}

