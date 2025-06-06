package de.thws.powerplants.adapters.out.persistence.jpa.service;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

import jakarta.enterprise.context.ApplicationScoped;
import jakarta.inject.Inject;
import jakarta.transaction.Transactional;

import de.thws.powerplants.adapters.out.persistence.jpa.entities.*;
import de.thws.powerplants.adapters.out.persistence.jpa.repositories.JpaAccountRepository;
import de.thws.powerplants.adapters.out.persistence.jpa.repositories.JpaPlantCareRuleDisabledRepository;
import de.thws.powerplants.adapters.out.persistence.jpa.repositories.JpaPlantCareRuleRepository;
import de.thws.powerplants.adapters.out.persistence.jpa.repositories.JpaPlantRepository;
import de.thws.powerplants.core.domain.*;
import de.thws.powerplants.core.ports.out.PlantCareRuleServicePortOut;

@ApplicationScoped
public class JpaPlantCareRuleService implements PlantCareRuleServicePortOut {

    @Inject
    private JpaAccountRepository jpaAccountRepository;

    @Inject
    private JpaPlantRepository jpaPlantRepository;

    @Inject
    private JpaPlantCareRuleRepository jpaPlantCareRuleRepository;

    @Inject
    private JpaPlantCareRuleDisabledRepository jpaPlantCareRuleDisabledRepository;

    @Inject
    private JpaMapper jpaMapper;

    public JpaPlantCareRuleService() {}

    protected JpaPlantCareRule copyRule(JpaPlantCareRule jpaPlantCareRule, PlantCareRule rule) {

        jpaPlantCareRule.setName(rule.getPublicName());
        jpaPlantCareRule.setEnabled(rule.isEnabled());
        jpaPlantCareRule.setCron(rule.getCron());
        jpaPlantCareRule.setInstructions(rule.getInstructions());

        switch (jpaPlantCareRule) {
            case JpaWaterPlantCareRule jpaWaterPlantCareRule
            when rule instanceof WaterPlantCareRule waterPlantCareRule ->
                jpaWaterPlantCareRule.setAmount(waterPlantCareRule.getAmount());

            case JpaSunlightPlantCareRule jpaSunlightPlantCareRule
            when rule instanceof SunlightPlantCareRule sunlightPlantCareRule ->
                jpaSunlightPlantCareRule.setDuration(sunlightPlantCareRule.getDuration());

            case JpaPruningPlantCareRule jpaPruningPlantCareRule
            when rule instanceof PruningPlantCareRule pruningPlantCareRule ->
                jpaPruningPlantCareRule.setAmount(pruningPlantCareRule.getAmount());

            case JpaCustomJpaPlantCareRule jpaCustomJpaPlantCareRule
            when rule instanceof CustomPlantCareRule customPlantCareRule ->
                jpaCustomJpaPlantCareRule.setCustomInstructions(customPlantCareRule.getCustomInstructions());

            default -> {}
        }

        return jpaPlantCareRule;
    }

    @Override
    @Transactional
    public PlantCareRule createRule(UUID plantId, PlantCareRule rule) {

        JpaPlantCareRule jpaRule = jpaMapper.toJpaPlantCareRule(rule);

        JpaPlant plant = jpaPlantRepository
                .findByIdOptional(plantId)
                .orElseThrow(() -> new IllegalStateException("Plant not found"));

        jpaRule.setPlant(plant);
        jpaPlantCareRuleRepository.persist(jpaRule);

        return jpaMapper.toPlantCareRule(jpaRule);
    }

    @Override
    @Transactional
    public List<PlantCareRule> getRules(UUID plantId) {
        return jpaPlantCareRuleRepository.find("plant.id", plantId).list().stream()
                .map(jpaMapper::toPlantCareRule)
                .toList();
    }

    @Override
    @Transactional
    public Optional<PlantCareRule> getRuleById(UUID plantId, UUID ruleId) {
        return jpaPlantCareRuleRepository.findByIdOptional(ruleId).map(jpaMapper::toPlantCareRule);
    }

    @Override
    @Transactional
    public PlantCareRule updateRuleById(UUID plantId, UUID ruleId, PlantCareRule rule) {

        return jpaPlantCareRuleRepository
                .findByIdOptional(ruleId)
                .map((v) -> copyRule(v, rule))
                .map(jpaMapper::toPlantCareRule)
                .orElseThrow(() -> new IllegalStateException("Rule not found"));
    }

    @Override
    @Transactional
    public void deleteRuleById(UUID plantId, UUID ruleId) {
        Optional<JpaPlantCareRule> ruleOpt = jpaPlantCareRuleRepository.findByIdOptional(ruleId);

        if (ruleOpt.isEmpty()) {
            throw new IllegalStateException("Rule not found: " + ruleId);
        }

        // jpaPlantCareRuleDisabledRepository.deleteAllByRuleId(ruleId);

        jpaPlantCareRuleRepository.delete(ruleOpt.get());
    }

    @Override
    @Transactional
    public void disableRuleForAccount(UUID plantId, UUID ruleId, UUID accountId) {
        JpaPlantCareRule rule = jpaPlantCareRuleRepository
                .findByIdOptional(ruleId)
                .orElseThrow(() -> new IllegalStateException("Rule not found"));

        JpaAccount account = jpaAccountRepository
                .findByIdOptional(accountId)
                .orElseThrow(() -> new IllegalStateException("Account not found"));

        JpaPlantCareRuleDisabled disabled = new JpaPlantCareRuleDisabled();
        disabled.setId(new JpaPlantCareRuleDisabledId(rule.getId(), account.getId()));
        disabled.setPlantCareRule(rule);
        disabled.setAccount(account);

        jpaPlantCareRuleDisabledRepository.persist(disabled);
    }
}
