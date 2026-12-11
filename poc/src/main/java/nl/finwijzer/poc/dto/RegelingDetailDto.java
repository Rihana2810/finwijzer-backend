package nl.finwijzer.poc.dto;

import java.util.List;


public record RegelingDetailDto(
        Long id,
        String naam,
        String uitleg,
        String onderwerp,
        String instantieNaam,
        String instantieUrl,
        List<StapDto> stappen,
        String volledigeUitlegUrl) {
}