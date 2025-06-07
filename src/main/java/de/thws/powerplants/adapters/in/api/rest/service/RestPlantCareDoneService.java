package de.thws.powerplants.adapters.in.api.rest.service;

import de.thws.powerplants.adapters.in.api.rest.json.JsonMapper;
import de.thws.powerplants.adapters.in.api.rest.json.JsonPlantCareDone;
import de.thws.powerplants.core.domain.PlantCareDone;
import de.thws.powerplants.core.ports.in.PlantCareDoneServicePortIn;

import jakarta.enterprise.context.ApplicationScoped;
import jakarta.inject.Inject;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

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

    public List<JsonPlantCareDone> getAll(UUID plantId, UUID ruleId) {
        return plantCareDoneServicePortIn.getDone(plantId, ruleId)
                .stream()
                .map(jsonMapper::toJsonPlantCareDone)
                .toList();
    }

    public Optional<JsonPlantCareDone> getById(UUID id) {
        return plantCareDoneServicePortIn.getDoneById(id)
                .map(jsonMapper::toJsonPlantCareDone);
    }

    public JsonPlantCareDone updateById(UUID id, JsonPlantCareDone jsonDone) {
        PlantCareDone domain = jsonMapper.toPlantCareDone(jsonDone);
        PlantCareDone result = plantCareDoneServicePortIn.updateDoneById(id, domain);
        return jsonMapper.toJsonPlantCareDone(result);
    }

    public void deleteById(UUID id) {
        plantCareDoneServicePortIn.deleteDoneById(id);
    }
}
