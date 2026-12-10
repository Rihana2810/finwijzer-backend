package nl.finwijzer.poc.repository;

import nl.finwijzer.poc.model.Regeling;
import nl.finwijzer.poc.model.Vraag;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.Collection;
import java.util.List;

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
}