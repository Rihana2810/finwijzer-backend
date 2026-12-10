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

    // getters en setters
}
