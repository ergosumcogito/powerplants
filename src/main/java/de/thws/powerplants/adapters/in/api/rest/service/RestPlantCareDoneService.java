package de.thws.powerplants.adapters.in.api.rest.service;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

import jakarta.enterprise.context.ApplicationScoped;
import jakarta.inject.Inject;

import de.thws.powerplants.adapters.in.api.rest.json.JsonMapper;
import de.thws.powerplants.adapters.in.api.rest.json.JsonPlantCareDone;
import de.thws.powerplants.core.domain.*;
import de.thws.powerplants.core.ports.in.PlantCareDoneServicePortIn;
import de.thws.powerplants.core.ports.in.PlantCareRuleServicePortIn;
import de.thws.powerplants.core.ports.in.PlantServicePortIn;

@ApplicationScoped
public class RestPlantCareDoneService {

    @Inject
    private PlantCareDoneServicePortIn plantCareDoneServicePortIn;

    @Inject
    private PlantCareRuleServicePortIn plantCareRuleServicePortIn;

    @Inject
    private PlantServicePortIn plantServicePortIn;

    @Inject
    private JsonMapper jsonMapper;

    public RestPlantCareDoneService() {}

    public JsonPlantCareDone createDone(UUID jwtAccountId, UUID ruleId, UUID accountId, JsonPlantCareDone jsonDone) {

        PlantCareDone done = jsonMapper.toPlantCareDone(jsonDone);
        PlantCareDone result = plantCareDoneServicePortIn.createDone(ruleId, accountId, done);
        JsonPlantCareDone jsonResult = jsonMapper.toJsonPlantCareDone(result);
        jsonResult.addLinks(ruleId);
        return jsonResult;
    }

    public List<JsonPlantCareDone> getDones(UUID jwtAccountId, UUID ruleId) {

        return plantCareDoneServicePortIn.getDones(ruleId).stream()
                .map(jsonMapper::toJsonPlantCareDone)
                .peek(done -> done.addLinks(ruleId))
                .toList();
    }

    public Optional<JsonPlantCareDone> getDoneById(UUID jwtAccountId, UUID ruleId, UUID doneId) {

        return plantCareDoneServicePortIn
                .getDoneById(ruleId, doneId)
                .map(jsonMapper::toJsonPlantCareDone)
                .map(json -> {
                    json.addLinks(ruleId);
                    return json;
                });
    }

    public JsonPlantCareDone updateDoneById(UUID jwtAccountId, UUID ruleId, UUID doneId, JsonPlantCareDone jsonDone) {

        PlantCareDone domain = jsonMapper.toPlantCareDone(jsonDone);
        PlantCareDone result = plantCareDoneServicePortIn.updateDoneById(ruleId, doneId, domain);
        JsonPlantCareDone jsonResult = jsonMapper.toJsonPlantCareDone(result);
        jsonResult.addLinks(ruleId);
        return jsonResult;
    }

    public void deleteDoneById(UUID jwtAccountId, UUID ruleId, UUID doneId) {

        plantCareDoneServicePortIn.deleteDoneById(ruleId, doneId);
    }
}
