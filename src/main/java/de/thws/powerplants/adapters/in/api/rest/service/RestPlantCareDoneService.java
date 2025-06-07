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

    public JsonPlantCareDone createDone(UUID plantId, UUID ruleId, UUID accountId, JsonPlantCareDone jsonDone) {
        PlantCareDone done = jsonMapper.toPlantCareDone(jsonDone);
        PlantCareDone result = plantCareDoneServicePortIn.createDone(plantId, ruleId, accountId, done);
        return jsonMapper.toJsonPlantCareDone(result);
    }

    public List<JsonPlantCareDone> getDone(UUID plantId, UUID ruleId) {
        return plantCareDoneServicePortIn.getDone(plantId, ruleId).stream()
                .map(jsonMapper::toJsonPlantCareDone)
                .toList();
    }

    public Optional<JsonPlantCareDone> getDoneById(UUID id) {
        return plantCareDoneServicePortIn.getDoneById(id).map(jsonMapper::toJsonPlantCareDone);
    }

    public JsonPlantCareDone updateDoneById(UUID id, JsonPlantCareDone jsonDone) {
        PlantCareDone domain = jsonMapper.toPlantCareDone(jsonDone);
        PlantCareDone result = plantCareDoneServicePortIn.updateDoneById(id, domain);
        return jsonMapper.toJsonPlantCareDone(result);
    }

    public void deleteDoneById(UUID id) {
        plantCareDoneServicePortIn.deleteDoneById(id);
    }
}
