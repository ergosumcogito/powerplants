package de.thws.powerplants.core.services;

import de.thws.powerplants.core.domain.PlantCareDone;
import de.thws.powerplants.core.ports.in.PlantCareDoneServicePortIn;
import de.thws.powerplants.core.ports.out.PlantCareDoneServicePortOut;

import jakarta.enterprise.context.ApplicationScoped;
import jakarta.inject.Inject;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

@ApplicationScoped
public class DefaultPlantCareDoneService implements PlantCareDoneServicePortIn {

    @Inject
    private PlantCareDoneServicePortOut plantCareDoneServicePortOut;

    public DefaultPlantCareDoneService() {}

    @Override
    public PlantCareDone createDone(UUID plantId, UUID ruleId, UUID accountId, PlantCareDone done) {
        return plantCareDoneServicePortOut.createDone(plantId, ruleId, accountId, done);
    }

    @Override
    public List<PlantCareDone> getDone(UUID plantId, UUID ruleId) {
        return plantCareDoneServicePortOut.getDone(plantId, ruleId);
    }

    @Override
    public Optional<PlantCareDone> getDoneById(UUID doneId) {
        return plantCareDoneServicePortOut.getDoneById(doneId);
    }

    @Override
    public PlantCareDone updateDoneById(UUID doneId, PlantCareDone done) {
        return plantCareDoneServicePortOut.updateDoneById(doneId, done);
    }

    @Override
    public void deleteDoneById(UUID doneId) {
        plantCareDoneServicePortOut.deleteDoneById(doneId);
    }
}
