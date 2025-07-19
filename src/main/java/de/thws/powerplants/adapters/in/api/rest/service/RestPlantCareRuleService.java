package de.thws.powerplants.adapters.in.api.rest.service;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

import jakarta.enterprise.context.ApplicationScoped;
import jakarta.inject.Inject;
import jakarta.ws.rs.NotAuthorizedException;

import de.thws.powerplants.adapters.in.api.rest.json.JsonMapper;
import de.thws.powerplants.adapters.in.api.rest.json.JsonPlantCareRule;
import de.thws.powerplants.core.domain.Plant;
import de.thws.powerplants.core.domain.PlantCareRule;
import de.thws.powerplants.core.ports.in.PlantCareRuleServicePortIn;
import de.thws.powerplants.core.ports.in.PlantServicePortIn;

@ApplicationScoped
public class RestPlantCareRuleService {

    @Inject
    private PlantCareRuleServicePortIn plantCareRuleServicePortIn;

    @Inject
    private PlantServicePortIn plantServicePortIn;

    @Inject
    private JsonMapper jsonMapper;

    public RestPlantCareRuleService() {}

    public JsonPlantCareRule createRule(UUID jwtAccountId, UUID plantId, JsonPlantCareRule jsonPlantCareRule) {

        Plant plant = plantServicePortIn.getPlantById(null, plantId)
                .orElseThrow(() -> new NotAuthorizedException("Pflanze nicht gefunden"));

        if (plant.getGroup() == null || plant.getGroup().getHome() == null ||
                plant.getGroup().getHome().getAccounts().stream().noneMatch(a -> a.getId().equals(jwtAccountId))) {
            throw new NotAuthorizedException("Nicht deine Pflanze");
        }

        PlantCareRule plantCareRule = jsonMapper.toPlantCareRule(jsonPlantCareRule);

        PlantCareRule result = plantCareRuleServicePortIn.createRule(plantId, plantCareRule);
        JsonPlantCareRule jsonResult = jsonMapper.toJsonPlantCareRule(result);
        jsonResult.addLinks(plantId);

        return jsonResult;
    }

    public List<JsonPlantCareRule> getRules(UUID jwtAccountId, UUID plantId) {

        Plant plant = plantServicePortIn.getPlantById(null, plantId)
                .orElseThrow(() -> new NotAuthorizedException("Pflanze nicht gefunden"));

        if (plant.getGroup() == null || plant.getGroup().getHome() == null ||
                plant.getGroup().getHome().getAccounts().stream().noneMatch(a -> a.getId().equals(jwtAccountId))) {
            throw new NotAuthorizedException("Nicht deine Pflanze");
        }

        List<PlantCareRule> result = plantCareRuleServicePortIn.getRules(plantId);
        return result.stream()
                .map(jsonMapper::toJsonPlantCareRule)
                .peek(r -> r.addLinks(plantId))
                .toList();
    }

    public Optional<JsonPlantCareRule> getRuleById(UUID jwtAccountId, UUID plantId, UUID ruleId) {

        Plant plant = plantServicePortIn.getPlantById(null, plantId)
                .orElseThrow(() -> new NotAuthorizedException("Pflanze nicht gefunden"));

        if (plant.getGroup() == null || plant.getGroup().getHome() == null ||
                plant.getGroup().getHome().getAccounts().stream().noneMatch(a -> a.getId().equals(jwtAccountId))) {
            throw new NotAuthorizedException("Nicht deine Pflanze");
        }

        return plantCareRuleServicePortIn.getRuleById(plantId, ruleId)
                .map(jsonMapper::toJsonPlantCareRule)
                .map(json -> {
                    json.addLinks(plantId);
                    return json;
                });
    }

    public JsonPlantCareRule updateRuleById(UUID jwtAccountId, UUID plantId, UUID ruleId, JsonPlantCareRule jsonPlantCareRule) {

        Plant plant = plantServicePortIn.getPlantById(null, plantId)
                .orElseThrow(() -> new NotAuthorizedException("Pflanze nicht gefunden"));

        if (plant.getGroup() == null || plant.getGroup().getHome() == null ||
                plant.getGroup().getHome().getAccounts().stream().noneMatch(a -> a.getId().equals(jwtAccountId))) {
            throw new NotAuthorizedException("Nicht deine Pflanze");
        }

        PlantCareRule plantCareRule = jsonMapper.toPlantCareRule(jsonPlantCareRule);

        PlantCareRule updated = plantCareRuleServicePortIn.updateRuleById(plantId, ruleId, plantCareRule);
        JsonPlantCareRule jsonResult = jsonMapper.toJsonPlantCareRule(updated);
        jsonResult.addLinks(plantId);

        return jsonResult;
    }

    public void deleteRuleById(UUID jwtAccountId, UUID plantId, UUID ruleId) {

        Plant plant = plantServicePortIn.getPlantById(null, plantId)
                .orElseThrow(() -> new NotAuthorizedException("Pflanze nicht gefunden"));

        if (plant.getGroup() == null || plant.getGroup().getHome() == null ||
                plant.getGroup().getHome().getAccounts().stream().noneMatch(a -> a.getId().equals(jwtAccountId))) {
            throw new NotAuthorizedException("Nicht deine Pflanze");
        }

        plantCareRuleServicePortIn.deleteRuleById(plantId, ruleId);
    }

    public void disableRuleForAccount(UUID jwtAccountId, UUID plantId, UUID ruleId, UUID accountId) {

        Plant plant = plantServicePortIn.getPlantById(null, plantId)
                .orElseThrow(() -> new NotAuthorizedException("Pflanze nicht gefunden"));

        if (plant.getGroup() == null || plant.getGroup().getHome() == null ||
                plant.getGroup().getHome().getAccounts().stream().noneMatch(a -> a.getId().equals(jwtAccountId))) {
            throw new NotAuthorizedException("Nicht deine Pflanze");
        }

        plantCareRuleServicePortIn.disableRuleForAccount(plantId, ruleId, accountId);
    }
}
