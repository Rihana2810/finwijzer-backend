package nl.finwijzer.poc.Controller;

import nl.finwijzer.poc.controller.RegelingController;
import nl.finwijzer.poc.dto.RegelingOverzichtDto;
import nl.finwijzer.poc.service.MatchingService;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.http.MediaType;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.setup.MockMvcBuilders;

import java.util.List;

import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.when;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

class RegelingControllerTest {

    private MatchingService matchingService;
    private MockMvc mockMvc;

    @BeforeEach
    void setUp() {
        matchingService = mock(MatchingService.class);
        mockMvc = MockMvcBuilders.standaloneSetup(new RegelingController(matchingService)).build();
    }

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
}