package de.thws.powerplants.core.services;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

import jakarta.enterprise.context.ApplicationScoped;
import jakarta.inject.Inject;

import de.thws.powerplants.core.domain.PlantCareRule;
import de.thws.powerplants.core.ports.in.PlantCareRuleServicePortIn;
import de.thws.powerplants.core.ports.out.PlantCareRuleServicePortOut;

@ApplicationScoped
public class DefaultPlantCareRuleService implements PlantCareRuleServicePortIn {

    @Inject
    private PlantCareRuleServicePortOut plantCareRuleServicePortOut;

    public DefaultPlantCareRuleService() {}

    @Override
    public PlantCareRule createRule(UUID plantId, PlantCareRule rule) {
        return plantCareRuleServicePortOut.createRule(plantId, rule);
    }

    @Override
    public List<PlantCareRule> getRules(UUID plantId) {
        return plantCareRuleServicePortOut.getRules(plantId);
    }

    @Override
    public Optional<PlantCareRule> getRuleById(UUID plantId, UUID ruleId) {
        return plantCareRuleServicePortOut.getRuleById(plantId, ruleId);
    }

    @Override
    public PlantCareRule updateRuleById(UUID plantId, UUID ruleId, PlantCareRule rule) {
        return plantCareRuleServicePortOut.updateRuleById(plantId, ruleId, rule);
    }

    @Override
    public void deleteRuleById(UUID plantId, UUID ruleId) {
        plantCareRuleServicePortOut.deleteRuleById(plantId, ruleId);
    }

    @Override
    public void disableRuleForAccount(UUID plantId, UUID ruleId, UUID accountId) {
        plantCareRuleServicePortOut.disableRuleForAccount(plantId, ruleId, accountId);
    }
}
