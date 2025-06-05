package de.thws.powerplants.core.services;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

import de.thws.powerplants.core.domain.PlantCareRule;

public interface PlantCareRuleService {

    PlantCareRule createRule(UUID plantId, PlantCareRule rule);

    List<PlantCareRule> getRules(UUID plantId);

    Optional<PlantCareRule> getRuleById(UUID plantId, UUID ruleId);

    PlantCareRule updateRuleById(UUID plantId, UUID ruleId, PlantCareRule rule);

    void deleteRuleById(UUID plantId, UUID ruleId);

    void disableRuleForAccount(UUID plantId, UUID ruleId, UUID accountId);
}
