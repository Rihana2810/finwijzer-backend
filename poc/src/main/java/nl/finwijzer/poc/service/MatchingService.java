package nl.finwijzer.poc.service;

import nl.finwijzer.poc.dto.RegelingOverzichtDto;
import nl.finwijzer.poc.model.Regeling;
import nl.finwijzer.poc.repository.ContentRepository;
import org.springframework.stereotype.Service;

import java.util.Comparator;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.function.Function;
import java.util.stream.Collectors;

@Service
public class MatchingService {

    static final int MAX_REGELINGEN = 8;

    private final ContentRepository contentRepository;

    public MatchingService(ContentRepository contentRepository) {
        this.contentRepository = contentRepository;
    }

    // Geeft maximaal 8 regelingen terug, de regeling met de meeste treffers eerst.
    // Een regeling zonder treffer komt niet in het overzicht.
    public List<RegelingOverzichtDto> bepaalRelevanteRegelingen(List<Long> optieIds) {
        if (optieIds == null || optieIds.isEmpty()) {
            return List.of();
        }

        List<Object[]> rijen = contentRepository.telTreffersPerRegeling(
                optieIds.stream().distinct().toList());

        List<Long> besteIds = rijen.stream()
                .map(rij -> new Treffer(((Number) rij[0]).longValue(), ((Number) rij[1]).longValue()))
                .filter(treffer -> treffer.aantal() >= 1)
                .sorted(Comparator.comparingLong(Treffer::aantal).reversed()
                        .thenComparingLong(Treffer::regelingId))
                .limit(MAX_REGELINGEN)
                .map(Treffer::regelingId)
                .toList();

        Map<Long, Regeling> perId = contentRepository.findRegelingenByIds(besteIds).stream()
                .collect(Collectors.toMap(Regeling::getId, Function.identity()));

        // De volgorde van besteIds bepaalt de volgorde van het overzicht.
        return besteIds.stream()
                .map(perId::get)
                .filter(Objects::nonNull)
                .map(this::naarDto)
                .toList();
    }

    private RegelingOverzichtDto naarDto(Regeling regeling) {
        String onderwerp = regeling.getOnderwerp() == null ? null : regeling.getOnderwerp().getNaam();
        return new RegelingOverzichtDto(regeling.getId(), regeling.getNaam(), onderwerp);
    }

    private record Treffer(long regelingId, long aantal) {
    }
}