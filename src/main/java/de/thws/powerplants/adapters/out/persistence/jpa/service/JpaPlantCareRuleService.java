package de.thws.powerplants.adapters.out.persistence.jpa.service;

import de.thws.powerplants.adapters.out.persistence.jpa.entities.*;
import de.thws.powerplants.adapters.out.persistence.jpa.repositories.JpaAccountRepository;
import de.thws.powerplants.adapters.out.persistence.jpa.repositories.JpaPlantCareRuleDisabledRepository;
import de.thws.powerplants.adapters.out.persistence.jpa.repositories.JpaPlantCareRuleRepository;
import de.thws.powerplants.adapters.out.persistence.jpa.repositories.JpaPlantRepository;
import de.thws.powerplants.core.domain.PlantCareRule;
import de.thws.powerplants.core.ports.out.PlantCareRuleServicePortOut;

import jakarta.enterprise.context.ApplicationScoped;
import jakarta.inject.Inject;
import jakarta.transaction.Transactional;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

@ApplicationScoped
public class JpaPlantCareRuleService implements PlantCareRuleServicePortOut {

    @Inject
    JpaPlantCareRuleRepository ruleRepository;

    @Inject
    JpaPlantRepository plantRepository;

    @Inject
    JpaPlantCareRuleDisabledRepository disabledRepository;

    @Inject
    JpaMapper mapper;
    @Inject
    JpaAccountRepository accountRepository;

    public JpaPlantCareRuleService() {}

    @Override
    @Transactional
    public List<PlantCareRule> getRulesByPlantId(UUID plantId) {
        return ruleRepository.find("plant.id", plantId).list().stream()
                .map(mapper::toPlantCareRule)
                .toList();
    }

    @Override
    @Transactional
    public PlantCareRule createRule(UUID plantId, PlantCareRule rule) {
        JpaPlantCareRule jpaRule = mapper.toJpaPlantCareRule(rule);

        JpaPlant plant = plantRepository.findByIdOptional(plantId)
                .orElseThrow(() -> new IllegalStateException("Plant not found"));

        jpaRule.setPlant(plant);
        ruleRepository.persist(jpaRule);

        return mapper.toPlantCareRule(jpaRule);
    }

    @Override
    @Transactional
    public Optional<PlantCareRule> getRuleById(UUID ruleId) {
        return ruleRepository.findByIdOptional(ruleId).map(mapper::toPlantCareRule);
    }

    @Override
    @Transactional
    public PlantCareRule updateRule(UUID ruleId, PlantCareRule rule) {
        return ruleRepository.findByIdOptional(ruleId)
                .map(existing -> {
                    existing.setName(rule.getPublicName());
                    existing.setEnabled(rule.isEnabled());
                    existing.setCron(rule.getCron());
                    existing.setInstructions(rule.getInstructions());
                    return mapper.toPlantCareRule(existing);
                })
                .orElseThrow(() -> new IllegalStateException("Rule not found"));
    }

    @Override
    @Transactional
    public void deleteRuleById(UUID ruleId) {
        ruleRepository.deleteById(ruleId);
    }

    @Override
    @Transactional
    public void disableRuleForAccount(UUID ruleId, UUID accountId) {
        JpaPlantCareRule rule = ruleRepository.findByIdOptional(ruleId)
                .orElseThrow(() -> new IllegalStateException("Rule not found"));

        JpaAccount account = accountRepository.findByIdOptional(accountId)
                .orElseThrow(() -> new IllegalStateException("Account not found"));

        JpaPlantCareRuleDisabled disabled = new JpaPlantCareRuleDisabled();
        disabled.setId(new JpaPlantCareRuleDisabledId(ruleId, accountId));
        disabled.setPlantCareRule(rule);
        disabled.setAccount(account);

        disabledRepository.persist(disabled);
    }

}
