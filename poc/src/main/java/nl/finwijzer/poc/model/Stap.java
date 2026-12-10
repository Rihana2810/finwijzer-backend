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

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public int getVolgorde() { return volgorde; }
    public void setVolgorde(int volgorde) { this.volgorde = volgorde; }

    public String getOmschrijving() { return omschrijving; }
    public void setOmschrijving(String omschrijving) { this.omschrijving = omschrijving; }

    public Regeling getRegeling() { return regeling; }
    public void setRegeling(Regeling regeling) { this.regeling = regeling; }
}