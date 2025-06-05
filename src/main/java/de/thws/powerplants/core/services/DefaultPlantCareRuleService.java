package de.thws.powerplants.core.services;

import de.thws.powerplants.core.domain.PlantCareRule;
import de.thws.powerplants.core.ports.in.PlantCareRuleServicePortIn;
import de.thws.powerplants.core.ports.out.PlantCareRuleServicePortOut;

import jakarta.enterprise.context.ApplicationScoped;
import jakarta.inject.Inject;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

@ApplicationScoped
public class DefaultPlantCareRuleService implements PlantCareRuleServicePortIn {

    @Inject
    PlantCareRuleServicePortOut portOut;

    public DefaultPlantCareRuleService() {}

    @Override
    public List<PlantCareRule> getRulesByPlantId(UUID plantId) {
        return portOut.getRulesByPlantId(plantId);
    }

    @Override
    public PlantCareRule createRule(UUID plantId, PlantCareRule rule) {
        return portOut.createRule(plantId, rule);
    }

    @Override
    public Optional<PlantCareRule> getRuleById(UUID ruleId) {
        return portOut.getRuleById(ruleId);
    }

    @Override
    public PlantCareRule updateRule(UUID ruleId, PlantCareRule rule) {
        return portOut.updateRule(ruleId, rule);
    }

    @Override
    public void deleteRuleById(UUID ruleId) {
        portOut.deleteRuleById(ruleId);
    }

    @Override
    public void disableRuleForAccount(UUID ruleId, UUID accountId) {
        portOut.disableRuleForAccount(ruleId, accountId);
    }
}
