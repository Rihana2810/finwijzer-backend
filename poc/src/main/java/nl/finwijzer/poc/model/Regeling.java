package nl.finwijzer.poc.model;

import jakarta.persistence.*;
import java.util.List;

@Entity
public class Regeling {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String naam;

    @Column(columnDefinition = "TEXT")
    private String uitleg;

    @ManyToOne
    private Instantie instantie;

    @ManyToOne
    private Onderwerp onderwerp;

    @OneToMany(mappedBy = "regeling")
    private List<Stap> stappen;

    @ManyToMany
    @JoinTable(
            name = "antwoordoptieRegeling",
            joinColumns = @JoinColumn(name = "regeling_id"),
            inverseJoinColumns = @JoinColumn(name = "antwoordoptie_id"))
    private List<Antwoordoptie> antwoordopties;

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public String getNaam() { return naam; }
    public void setNaam(String naam) { this.naam = naam; }

    public String getUitleg() { return uitleg; }
    public void setUitleg(String uitleg) { this.uitleg = uitleg; }

    public Instantie getInstantie() { return instantie; }
    public void setInstantie(Instantie instantie) { this.instantie = instantie; }

    public Onderwerp getOnderwerp() { return onderwerp; }
    public void setOnderwerp(Onderwerp onderwerp) { this.onderwerp = onderwerp; }

    public List<Stap> getStappen() { return stappen; }
    public void setStappen(List<Stap> stappen) { this.stappen = stappen; }

    public List<Antwoordoptie> getAntwoordopties() { return antwoordopties; }
    public void setAntwoordopties(List<Antwoordoptie> antwoordopties) { this.antwoordopties = antwoordopties; }
}