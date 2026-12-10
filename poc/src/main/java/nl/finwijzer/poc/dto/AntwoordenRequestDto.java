package nl.finwijzer.poc.dto;

import java.util.List;

// Wat de frontend naar POST /api/antwoorden stuurt: de gekozen antwoordopties.
public record AntwoordenRequestDto(List<Long> optieIds) {
}
