package de.thws.powerplants.core.services;

import de.thws.powerplants.core.domain.PlantCareRule;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

public interface PlantCareRuleService {

    PlantCareRule createRule(UUID plantId, PlantCareRule rule);

    List<PlantCareRule> getRulesByPlantId(UUID plantId);

    Optional<PlantCareRule> getRuleById(UUID ruleId);

    PlantCareRule updateRule(UUID ruleId, PlantCareRule rule);

    void deleteRuleById(UUID ruleId);

    void disableRuleForAccount(UUID ruleId, UUID accountId);
}
