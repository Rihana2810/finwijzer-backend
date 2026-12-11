package nl.finwijzer.poc.service;

import nl.finwijzer.poc.dto.RegelingDetailDto;
import nl.finwijzer.poc.dto.StapDto;
import nl.finwijzer.poc.model.Regeling;
import nl.finwijzer.poc.model.Stap;
import nl.finwijzer.poc.repository.ContentRepository;
import org.springframework.stereotype.Service;

import java.util.Comparator;
import java.util.List;
import java.util.Optional;

@Service
public class RegelingService {

    // Beperking FR-03: bij meer dan 3 stappen tonen we alleen de eerste 3.
    static final int MAX_STAPPEN = 3;

    private final ContentRepository contentRepository;

    public RegelingService(ContentRepository contentRepository) {
        this.contentRepository = contentRepository;
    }

    public  Optional<RegelingDetailDto> haalDetailOp(Long id) {
        return contentRepository.findRegelingMetStappen(id).map(this::naarDto);
    }

    private RegelingDetailDto naarDto(Regeling regeling) {
        List<Stap> opVolgorde = regeling.getStappen().stream()
                .sorted(Comparator.comparingInt(Stap::getVolgorde))
                .toList();

        boolean meerDanMaximum = opVolgorde.size() > MAX_STAPPEN;

        List<StapDto> stappen = opVolgorde.stream()
                .limit(MAX_STAPPEN)
                .map(stap -> new StapDto(stap.getVolgorde(), stap.getOmschrijving()))
                .toList();

        String instantieUrl = regeling.getInstantie().getWebsiteUrl();

        return new RegelingDetailDto(
                regeling.getId(),
                regeling.getNaam(),
                regeling.getUitleg(),
                regeling.getOnderwerp().getNaam(),
                regeling.getInstantie().getNaam(),
                instantieUrl,
                stappen,
                meerDanMaximum ? instantieUrl : null);
    }
}