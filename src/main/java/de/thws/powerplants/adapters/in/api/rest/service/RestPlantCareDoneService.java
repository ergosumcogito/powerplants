package de.thws.powerplants.adapters.in.api.rest.service;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

import jakarta.enterprise.context.ApplicationScoped;
import jakarta.inject.Inject;

import de.thws.powerplants.adapters.in.api.rest.json.JsonMapper;
import de.thws.powerplants.adapters.in.api.rest.json.JsonPlantCareDone;
import de.thws.powerplants.core.domain.PlantCareDone;
import de.thws.powerplants.core.ports.in.PlantCareDoneServicePortIn;

@ApplicationScoped
public class RestPlantCareDoneService {

    @Inject
    private PlantCareDoneServicePortIn plantCareDoneServicePortIn;

    @Inject
    private JsonMapper jsonMapper;

    public RestPlantCareDoneService() {}

    public JsonPlantCareDone createDone(UUID ruleId, UUID accountId, JsonPlantCareDone jsonDone) {
        PlantCareDone done = jsonMapper.toPlantCareDone(jsonDone);
        PlantCareDone result = plantCareDoneServicePortIn.createDone(ruleId, accountId, done);
        return jsonMapper.toJsonPlantCareDone(result);
    }

    public List<JsonPlantCareDone> getDones(UUID ruleId) {
        return plantCareDoneServicePortIn.getDones(ruleId).stream()
                .map(jsonMapper::toJsonPlantCareDone)
                .toList();
    }

    public Optional<JsonPlantCareDone> getDoneById(UUID ruleId, UUID doneId) {
        return plantCareDoneServicePortIn.getDoneById(ruleId, doneId).map(jsonMapper::toJsonPlantCareDone);
    }

    public JsonPlantCareDone updateDoneById(UUID ruleId, UUID doneId, JsonPlantCareDone jsonDone) {
        PlantCareDone domain = jsonMapper.toPlantCareDone(jsonDone);
        PlantCareDone result = plantCareDoneServicePortIn.updateDoneById(ruleId, doneId, domain);
        return jsonMapper.toJsonPlantCareDone(result);
    }

    public void deleteDoneById(UUID ruleId, UUID doneId) {
        plantCareDoneServicePortIn.deleteDoneById(ruleId, doneId);
    }
}
