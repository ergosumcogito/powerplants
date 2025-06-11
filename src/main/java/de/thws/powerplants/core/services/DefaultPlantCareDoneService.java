package de.thws.powerplants.core.services;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

import jakarta.enterprise.context.ApplicationScoped;
import jakarta.inject.Inject;

import de.thws.powerplants.core.domain.PlantCareDone;
import de.thws.powerplants.core.ports.in.PlantCareDoneServicePortIn;
import de.thws.powerplants.core.ports.out.PlantCareDoneServicePortOut;

@ApplicationScoped
public class DefaultPlantCareDoneService implements PlantCareDoneServicePortIn {

    @Inject
    private PlantCareDoneServicePortOut plantCareDoneServicePortOut;

    public DefaultPlantCareDoneService() {}

    @Override
    public PlantCareDone createDone(UUID ruleId, UUID accountId, PlantCareDone done) {
        return plantCareDoneServicePortOut.createDone(ruleId, accountId, done);
    }

    @Override
    public List<PlantCareDone> getDones(UUID ruleId) {
        return plantCareDoneServicePortOut.getDones(ruleId);
    }

    @Override
    public Optional<PlantCareDone> getDoneById(UUID ruleId, UUID doneId) {
        return plantCareDoneServicePortOut.getDoneById(ruleId, doneId);
    }

    @Override
    public PlantCareDone updateDoneById(UUID ruleId, UUID doneId, PlantCareDone done) {
        return plantCareDoneServicePortOut.updateDoneById(ruleId, doneId, done);
    }

    @Override
    public void deleteDoneById(UUID ruleId, UUID doneId) {
        plantCareDoneServicePortOut.deleteDoneById(ruleId, doneId);
    }
}
