package de.thws.powerplants.core.services;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

import de.thws.powerplants.core.domain.PlantCareDone;

public interface PlantCareDoneService {

    PlantCareDone createDone(UUID plantId, UUID ruleId, UUID accountId, PlantCareDone done);

    List<PlantCareDone> getDone(UUID plantId, UUID ruleId);

    Optional<PlantCareDone> getDoneById(UUID doneId);

    PlantCareDone updateDoneById(UUID doneId, PlantCareDone done);

    void deleteDoneById(UUID doneId);
}
