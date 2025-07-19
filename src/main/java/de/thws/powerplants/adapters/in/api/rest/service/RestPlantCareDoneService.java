package de.thws.powerplants.adapters.in.api.rest.service;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

import de.thws.powerplants.core.domain.*;
import jakarta.enterprise.context.ApplicationScoped;
import jakarta.inject.Inject;
import jakarta.ws.rs.NotAuthorizedException;

import de.thws.powerplants.adapters.in.api.rest.json.JsonMapper;
import de.thws.powerplants.adapters.in.api.rest.json.JsonPlantCareDone;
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

    private PlantCareRule assertAccessToRule(UUID jwtAccountId, UUID ruleId) {
        PlantCareRule rule = plantCareRuleServicePortIn
                .getRuleById(null, ruleId)
                .orElseThrow(() -> new NotAuthorizedException("Rule not found"));

        Plant plant = plantServicePortIn
                .getPlantById(null, rule.getPlant().getId())
                .orElseThrow(() -> new NotAuthorizedException("Plant not found"));

        boolean accessGranted = Optional.ofNullable(plant.getGroup())
                .map(Group::getHome)
                .map(Home::getAccounts)
                .stream()
                .flatMap(List::stream)
                .anyMatch(a -> a.getId().equals(jwtAccountId));

        if (!accessGranted) {
            throw new NotAuthorizedException("Access denied");
        }

        return rule;
    }

    public JsonPlantCareDone createDone(UUID jwtAccountId, UUID ruleId, UUID accountId, JsonPlantCareDone jsonDone) {
        PlantCareRule rule = assertAccessToRule(jwtAccountId, ruleId);

        PlantCareDone done = jsonMapper.toPlantCareDone(jsonDone);
        PlantCareDone result = plantCareDoneServicePortIn.createDone(ruleId, accountId, done);
        JsonPlantCareDone jsonResult = jsonMapper.toJsonPlantCareDone(result);
        jsonResult.addLinks(ruleId);
        return jsonResult;
    }

    public List<JsonPlantCareDone> getDones(UUID jwtAccountId, UUID ruleId) {
        assertAccessToRule(jwtAccountId, ruleId);

        return plantCareDoneServicePortIn.getDones(ruleId).stream()
                .map(jsonMapper::toJsonPlantCareDone)
                .peek(done -> done.addLinks(ruleId))
                .toList();
    }

    public Optional<JsonPlantCareDone> getDoneById(UUID jwtAccountId, UUID ruleId, UUID doneId) {
        assertAccessToRule(jwtAccountId, ruleId);

        return plantCareDoneServicePortIn.getDoneById(ruleId, doneId)
                .map(jsonMapper::toJsonPlantCareDone)
                .map(json -> {
                    json.addLinks(ruleId);
                    return json;
                });
    }

    public JsonPlantCareDone updateDoneById(UUID jwtAccountId, UUID ruleId, UUID doneId, JsonPlantCareDone jsonDone) {
        assertAccessToRule(jwtAccountId, ruleId);

        PlantCareDone domain = jsonMapper.toPlantCareDone(jsonDone);
        PlantCareDone result = plantCareDoneServicePortIn.updateDoneById(ruleId, doneId, domain);
        JsonPlantCareDone jsonResult = jsonMapper.toJsonPlantCareDone(result);
        jsonResult.addLinks(ruleId);
        return jsonResult;
    }

    public void deleteDoneById(UUID jwtAccountId, UUID ruleId, UUID doneId) {
        assertAccessToRule(jwtAccountId, ruleId);
        plantCareDoneServicePortIn.deleteDoneById(ruleId, doneId);
    }
}
