package nl.finwijzer.poc.repository;

import nl.finwijzer.poc.model.Vraag;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;

public interface ContentRepository extends JpaRepository<Vraag, Long> {

    List<Vraag> findTop10ByOrderByVolgordeAsc();
}