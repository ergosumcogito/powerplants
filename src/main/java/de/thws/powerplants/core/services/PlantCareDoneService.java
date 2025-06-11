package de.thws.powerplants.core.services;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

import de.thws.powerplants.core.domain.PlantCareDone;

public interface PlantCareDoneService {

    PlantCareDone createDone(UUID ruleId, UUID accountId, PlantCareDone done);

    List<PlantCareDone> getDones(UUID ruleId);

    Optional<PlantCareDone> getDoneById(UUID ruleId, UUID doneId);

    PlantCareDone updateDoneById(UUID ruleId, UUID doneId, PlantCareDone done);

    void deleteDoneById(UUID ruleId, UUID doneId);
}
