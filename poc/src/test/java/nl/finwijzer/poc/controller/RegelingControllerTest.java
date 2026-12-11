package nl.finwijzer.poc.controller;

import nl.finwijzer.poc.dto.RegelingDetailDto;
import nl.finwijzer.poc.dto.RegelingOverzichtDto;
import nl.finwijzer.poc.dto.StapDto;
import nl.finwijzer.poc.service.MatchingService;
import nl.finwijzer.poc.service.RegelingService;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.http.MediaType;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.setup.MockMvcBuilders;

import java.util.List;
import java.util.Optional;

import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.when;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

class RegelingControllerTest {

    private MatchingService matchingService;
    private RegelingService regelingService;
    private MockMvc mockMvc;

    @BeforeEach
    void setUp() {
        matchingService = mock(MatchingService.class);
        regelingService = mock(RegelingService.class);
        mockMvc = MockMvcBuilders
                .standaloneSetup(new RegelingController(matchingService, regelingService))
                .build();
    }

    // ---------- FR-02: POST /api/antwoorden ----------

    @Test
    void geeftStatus200EnHetOverzichtBijGeldigeAntwoorden() throws Exception {
        // Arrange
        when(matchingService.bepaalRelevanteRegelingen(List.of(11L, 23L)))
                .thenReturn(List.of(new RegelingOverzichtDto(1L, "Huurtoeslag", "Toeslagen")));

        // Act
        var resultaat = mockMvc.perform(post("/api/antwoorden")
                .contentType(MediaType.APPLICATION_JSON)
                .content("{\"optieIds\":[11,23]}"));

        // Assert
        resultaat.andExpect(status().isOk())
                .andExpect(jsonPath("$[0].naam").value("Huurtoeslag"))
                .andExpect(jsonPath("$[0].onderwerp").value("Toeslagen"));
    }

    @Test
    void geeftStatus400AlsErGeenAntwoordenZijn() throws Exception {
        // Arrange
        String lijstZonderAntwoorden = "{\"optieIds\":[]}";

        // Act
        var resultaat = mockMvc.perform(post("/api/antwoorden")
                .contentType(MediaType.APPLICATION_JSON)
                .content(lijstZonderAntwoorden));

        // Assert
        resultaat.andExpect(status().isBadRequest());
    }

    @Test
    void geeftStatus400AlsErMeerDanTienAntwoordenZijn() throws Exception {
        // Arrange
        String elfAntwoorden = "{\"optieIds\":[11,21,31,41,51,61,71,81,91,101,102]}";

        // Act
        var resultaat = mockMvc.perform(post("/api/antwoorden")
                .contentType(MediaType.APPLICATION_JSON)
                .content(elfAntwoorden));

        // Assert
        resultaat.andExpect(status().isBadRequest());
    }

    // ---------- FR-03: GET /api/regelingen/{id} ----------

    @Test
    void geeftStatus200EnDeDetailsAlsDeRegelingBestaat() throws Exception {
        // Arrange
        RegelingDetailDto detail = new RegelingDetailDto(
                1L, "Huurtoeslag", "Een bijdrage in je huur.", "Toeslagen",
                "Belastingdienst Toeslagen", "https://www.toeslagen.nl",
                List.of(new StapDto(1, "Check of je huur niet te hoog is.")), null);
        when(regelingService.haalDetailOp(1L)).thenReturn(Optional.of(detail));

        // Act
        var resultaat = mockMvc.perform(get("/api/regelingen/1"));

        // Assert
        resultaat.andExpect(status().isOk())
                .andExpect(jsonPath("$.naam").value("Huurtoeslag"))
                .andExpect(jsonPath("$.stappen[0].volgorde").value(1))
                .andExpect(jsonPath("$.instantieUrl").value("https://www.toeslagen.nl"));
    }

    @Test
    void geeftStatus404AlsDeRegelingNietBestaat() throws Exception {
        // Arrange
        when(regelingService.haalDetailOp(99L)).thenReturn(Optional.empty());

        // Act
        var resultaat = mockMvc.perform(get("/api/regelingen/99"));

        // Assert
        resultaat.andExpect(status().isNotFound());
    }
}