package nl.finwijzer.poc.controller;

import nl.finwijzer.poc.dto.AntwoordenRequestDto;
import nl.finwijzer.poc.dto.RegelingOverzichtDto;
import nl.finwijzer.poc.service.MatchingService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@RequestMapping("/api")
public class RegelingController {

    private static final int MAX_ANTWOORDEN = 10;

    private final MatchingService matchingService;

    public RegelingController(MatchingService matchingService) {
        this.matchingService = matchingService;
    }

    // FR-02: de antwoorden worden niet opgeslagen (privacy). Ze worden alleen
    // gebruikt om het overzicht van regelingen te bepalen.
    @PostMapping("/antwoorden")
    public ResponseEntity<List<RegelingOverzichtDto>> verwerkAntwoorden(@RequestBody AntwoordenRequestDto request) {
        if (request == null || request.optieIds() == null
                || request.optieIds().isEmpty()
                || request.optieIds().size() > MAX_ANTWOORDEN) {
            return ResponseEntity.badRequest().build();
        }
        return ResponseEntity.ok(matchingService.bepaalRelevanteRegelingen(request.optieIds()));
    }
}