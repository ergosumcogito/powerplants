package de.thws.powerplants.adapters.in.api.rest.service;

import de.thws.powerplants.adapters.in.api.rest.json.JsonMapper;
import de.thws.powerplants.adapters.in.api.rest.json.JsonPlantCareRule;
import de.thws.powerplants.core.domain.PlantCareRule;
import de.thws.powerplants.core.ports.in.PlantCareRuleServicePortIn;

import jakarta.enterprise.context.ApplicationScoped;
import jakarta.inject.Inject;

import java.util.List;
import java.util.UUID;

@ApplicationScoped
public class RestPlantCareRuleService {

    @Inject
    PlantCareRuleServicePortIn plantCareRuleService;

    @Inject
    JsonMapper jsonMapper;

    public RestPlantCareRuleService() {}

    public List<JsonPlantCareRule> getRulesByPlantId(UUID plantId) {
        List<PlantCareRule> rules = plantCareRuleService.getRulesByPlantId(plantId);
        return rules.stream().map(jsonMapper::toJsonPlantCareRule).toList();
    }

    public JsonPlantCareRule createRule(UUID plantId, JsonPlantCareRule jsonRule) {
        PlantCareRule rule = jsonMapper.toPlantCareRule(jsonRule);
        PlantCareRule saved = plantCareRuleService.createRule(plantId, rule);
        return jsonMapper.toJsonPlantCareRule(saved);
    }
}
