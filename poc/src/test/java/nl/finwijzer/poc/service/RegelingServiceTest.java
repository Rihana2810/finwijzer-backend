package nl.finwijzer.poc.service;

import nl.finwijzer.poc.dto.RegelingDetailDto;
import nl.finwijzer.poc.model.Instantie;
import nl.finwijzer.poc.model.Onderwerp;
import nl.finwijzer.poc.model.Regeling;
import nl.finwijzer.poc.model.Stap;
import nl.finwijzer.poc.repository.ContentRepository;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertTrue;
import static org.mockito.Mockito.lenient;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.when;

@ExtendWith(MockitoExtension.class)
class RegelingServiceTest {

    private static final String INSTANTIE_URL = "https://www.toeslagen.nl";

    @Mock
    private ContentRepository contentRepository;

    @InjectMocks
    private RegelingService regelingService;

    // Maakt een regeling met 'aantalStappen' stappen. De stappen staan bewust in omgekeerde
    // volgorde in de lijst, zodat de test ook laat zien dat het systeem ze sorteert.
    private Regeling regelingMetStappen(int aantalStappen) {
        List<Stap> stappen = new ArrayList<>();
        for (int volgorde = aantalStappen; volgorde >= 1; volgorde--) {
            Stap stap = mock(Stap.class);
            lenient().when(stap.getVolgorde()).thenReturn(volgorde);
            lenient().when(stap.getOmschrijving()).thenReturn("Stap " + volgorde);
            stappen.add(stap);
        }

        Instantie instantie = mock(Instantie.class);
        lenient().when(instantie.getNaam()).thenReturn("Belastingdienst Toeslagen");
        lenient().when(instantie.getWebsiteUrl()).thenReturn(INSTANTIE_URL);

        Onderwerp onderwerp = mock(Onderwerp.class);
        lenient().when(onderwerp.getNaam()).thenReturn("Toeslagen");

        Regeling regeling = mock(Regeling.class);
        lenient().when(regeling.getId()).thenReturn(1L);
        lenient().when(regeling.getNaam()).thenReturn("Huurtoeslag");
        lenient().when(regeling.getUitleg()).thenReturn("Een bijdrage in je huur.");
        lenient().when(regeling.getStappen()).thenReturn(stappen);
        lenient().when(regeling.getInstantie()).thenReturn(instantie);
        lenient().when(regeling.getOnderwerp()).thenReturn(onderwerp);
        return regeling;
    }

    @Test
    void toontMaximaalDrieStappenEnEenLinkNaarDeVolledigeUitlegBijVijfStappen() {
        // Arrange
        Regeling regeling = regelingMetStappen(5);
        when(contentRepository.findRegelingMetStappen(1L)).thenReturn(Optional.of(regeling));

        // Act
        RegelingDetailDto detail = regelingService.haalDetailOp(1L).orElseThrow();

        // Assert
        assertEquals(3, detail.stappen().size());
        assertEquals(INSTANTIE_URL, detail.volledigeUitlegUrl());
    }

    @Test
    void toontAlleStappenZonderLinkNaarDeVolledigeUitlegBijTweeStappen() {
        // Arrange
        Regeling regeling = regelingMetStappen(2);
        when(contentRepository.findRegelingMetStappen(1L)).thenReturn(Optional.of(regeling));

        // Act
        RegelingDetailDto detail = regelingService.haalDetailOp(1L).orElseThrow();

        // Assert
        assertEquals(2, detail.stappen().size());
        assertNull(detail.volledigeUitlegUrl());
    }

    @Test
    void toontDeEerste3StappenOpVolgorde() {
        // Arrange
        Regeling regeling = regelingMetStappen(5);
        when(contentRepository.findRegelingMetStappen(1L)).thenReturn(Optional.of(regeling));

        // Act
        RegelingDetailDto detail = regelingService.haalDetailOp(1L).orElseThrow();

        // Assert
        assertEquals(1, detail.stappen().get(0).volgorde());
        assertEquals(2, detail.stappen().get(1).volgorde());
        assertEquals(3, detail.stappen().get(2).volgorde());
    }

    @Test
    void toontAltijdDeNaamEenKorteUitlegEnEenLinkNaarDeInstantie() {
        // Arrange
        Regeling regeling = regelingMetStappen(1);
        when(contentRepository.findRegelingMetStappen(1L)).thenReturn(Optional.of(regeling));

        // Act
        RegelingDetailDto detail = regelingService.haalDetailOp(1L).orElseThrow();

        // Assert
        assertEquals("Huurtoeslag", detail.naam());
        assertEquals("Een bijdrage in je huur.", detail.uitleg());
        assertEquals(INSTANTIE_URL, detail.instantieUrl());
    }

    @Test
    void geeftNietsTerugAlsDeRegelingNietBestaat() {
        // Arrange
        when(contentRepository.findRegelingMetStappen(99L)).thenReturn(Optional.empty());

        // Act
        Optional<RegelingDetailDto> detail = regelingService.haalDetailOp(99L);

        // Assert
        assertTrue(detail.isEmpty());
    }
}