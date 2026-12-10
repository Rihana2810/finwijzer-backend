package nl.finwijzer.poc.service;

import nl.finwijzer.poc.dto.RegelingOverzichtDto;
import nl.finwijzer.poc.model.Regeling;
import nl.finwijzer.poc.repository.ContentRepository;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import java.util.ArrayList;
import java.util.List;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;
import static org.mockito.ArgumentMatchers.anyCollection;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.never;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

@ExtendWith(MockitoExtension.class)
class MatchingServiceTest {

    @Mock
    private ContentRepository contentRepository;

    @InjectMocks
    private MatchingService matchingService;

    private Regeling regeling(long id) {
        Regeling regeling = mock(Regeling.class);
        when(regeling.getId()).thenReturn(id);
        when(regeling.getNaam()).thenReturn("Regeling " + id);
        return regeling;
    }

    // Bootst de database na: er passen 'aantal' regelingen, regeling 1 heeft de meeste treffers.
    private void laatRegelingenPassen(int aantal) {
        List<Object[]> rijen = new ArrayList<>();
        for (long id = 1; id <= aantal; id++) {
            rijen.add(new Object[]{id, (long) (aantal - id + 1)});
        }
        when(contentRepository.telTreffersPerRegeling(anyCollection())).thenReturn(rijen);
        when(contentRepository.findRegelingenByIds(anyCollection())).thenAnswer(aanroep -> {
            List<Regeling> gevonden = new ArrayList<>();
            for (Object id : (Iterable<?>) aanroep.getArgument(0)) {
                gevonden.add(regeling((Long) id));
            }
            return gevonden;
        });
    }

    @Test
    void toontMaximaalAchtRegelingenAlsErTwaalfPassen() {
        // Arrange
        laatRegelingenPassen(12);
        List<Long> gekozenOpties = List.of(11L, 23L, 31L);

        // Act
        List<RegelingOverzichtDto> resultaat = matchingService.bepaalRelevanteRegelingen(gekozenOpties);

        // Assert
        assertEquals(8, resultaat.size());
    }

    @Test
    void zetDeRegelingMetDeMeesteTreffersBovenaan() {
        // Arrange
        laatRegelingenPassen(12);
        List<Long> gekozenOpties = List.of(11L, 23L, 31L);

        // Act
        List<RegelingOverzichtDto> resultaat = matchingService.bepaalRelevanteRegelingen(gekozenOpties);

        // Assert
        assertEquals(1L, resultaat.get(0).id());
        assertEquals(8L, resultaat.get(7).id());
    }

    @Test
    void geeftEenLegeLijstAlsGeenRegelingPast() {
        // Arrange
        when(contentRepository.telTreffersPerRegeling(anyCollection())).thenReturn(List.of());
        when(contentRepository.findRegelingenByIds(anyCollection())).thenReturn(List.of());

        // Act
        List<RegelingOverzichtDto> resultaat = matchingService.bepaalRelevanteRegelingen(List.of(11L));

        // Assert
        assertTrue(resultaat.isEmpty());
    }

    @Test
    void vraagGeenRegelingenOpAlsErGeenAntwoordenZijn() {
        // Arrange
        List<Long> geenOpties = List.of();

        // Act
        List<RegelingOverzichtDto> resultaat = matchingService.bepaalRelevanteRegelingen(geenOpties);

        // Assert
        assertTrue(resultaat.isEmpty());
        verify(contentRepository, never()).telTreffersPerRegeling(anyCollection());
    }
}