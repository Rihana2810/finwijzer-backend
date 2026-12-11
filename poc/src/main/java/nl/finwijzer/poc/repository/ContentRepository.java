package nl.finwijzer.poc.repository;

import nl.finwijzer.poc.model.Regeling;
import nl.finwijzer.poc.model.Vraag;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.Collection;
import java.util.List;
import java.util.Optional;

public interface ContentRepository extends JpaRepository<Vraag, Long> {

    List<Vraag> findTop10ByOrderByVolgordeAsc();


    @Query(value = """
            SELECT regeling_id, COUNT(*)
            FROM antwoordoptie_regeling
            WHERE antwoordoptie_id IN (:optieIds)
            GROUP BY regeling_id
            """, nativeQuery = true)
    List<Object[]> telTreffersPerRegeling(@Param("optieIds") Collection<Long> optieIds);


    @Query("SELECT r FROM Regeling r WHERE r.id IN :ids")
    List<Regeling> findRegelingenByIds(@Param("ids") Collection<Long> ids);


    // FR-03: één regeling met haar stappen, instantie en onderwerp in één query.
    @Query("""
            SELECT DISTINCT r FROM Regeling r
            LEFT JOIN FETCH r.stappen
            JOIN FETCH r.instantie
            JOIN FETCH r.onderwerp
            WHERE r.id = :id
            """)
    Optional<Regeling> findRegelingMetStappen(@Param("id") Long id);
}