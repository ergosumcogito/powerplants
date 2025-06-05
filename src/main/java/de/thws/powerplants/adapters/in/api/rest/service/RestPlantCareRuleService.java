package de.thws.powerplants.adapters.in.api.rest.service;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

import jakarta.enterprise.context.ApplicationScoped;
import jakarta.inject.Inject;

import de.thws.powerplants.adapters.in.api.rest.json.JsonMapper;
import de.thws.powerplants.adapters.in.api.rest.json.JsonPlantCareRule;
import de.thws.powerplants.core.domain.PlantCareRule;
import de.thws.powerplants.core.ports.in.PlantCareRuleServicePortIn;

@ApplicationScoped
public class RestPlantCareRuleService {

    @Inject
    private PlantCareRuleServicePortIn plantCareRuleServicePortIn;

    @Inject
    private JsonMapper jsonMapper;

    public RestPlantCareRuleService() {}

    public JsonPlantCareRule createRule(UUID plantId, JsonPlantCareRule jsonRule) {
        PlantCareRule domainRule = jsonMapper.toPlantCareRule(jsonRule);
        PlantCareRule created = plantCareRuleServicePortIn.createRule(plantId, domainRule);
        return jsonMapper.toJsonPlantCareRule(created);
    }

    public List<JsonPlantCareRule> getRules(UUID plantId) {
        List<PlantCareRule> rules = plantCareRuleServicePortIn.getRules(plantId);
        return rules.stream().map(jsonMapper::toJsonPlantCareRule).toList();
    }

    public Optional<JsonPlantCareRule> getRuleById(UUID plantId, UUID ruleId) {
        Optional<PlantCareRule> plantCareRule = plantCareRuleServicePortIn.getRuleById(plantId, ruleId);
        return plantCareRule.map(jsonMapper::toJsonPlantCareRule);
    }

    public JsonPlantCareRule updateRuleById(UUID plantId, UUID ruleId, JsonPlantCareRule jsonRule) {
        PlantCareRule domainRule = jsonMapper.toPlantCareRule(jsonRule);
        PlantCareRule updated = plantCareRuleServicePortIn.updateRuleById(plantId, ruleId, domainRule);
        return jsonMapper.toJsonPlantCareRule(updated);
    }

    public void deleteRuleById(UUID plantId, UUID ruleId) {
        plantCareRuleServicePortIn.deleteRuleById(plantId, ruleId);
    }

    public void disableRuleForAccount(UUID plantId, UUID ruleId, UUID accountId) {
        plantCareRuleServicePortIn.disableRuleForAccount(plantId, ruleId, accountId);
    }
}
