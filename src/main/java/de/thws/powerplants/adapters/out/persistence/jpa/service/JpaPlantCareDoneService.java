package de.thws.powerplants.adapters.out.persistence.jpa.service;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

import jakarta.enterprise.context.ApplicationScoped;
import jakarta.inject.Inject;
import jakarta.transaction.Transactional;

import de.thws.powerplants.adapters.out.persistence.jpa.entities.*;
import de.thws.powerplants.adapters.out.persistence.jpa.repositories.*;
import de.thws.powerplants.core.domain.PlantCareDone;
import de.thws.powerplants.core.ports.out.PlantCareDoneServicePortOut;

@ApplicationScoped
public class JpaPlantCareDoneService implements PlantCareDoneServicePortOut {

    @Inject
    private JpaAccountRepository jpaAccountRepository;

    @Inject
    private JpaPlantCareRuleRepository jpaPlantCareRuleRepository;

    @Inject
    private JpaPlantCareDoneRepository jpaPlantCareDoneRepository;

    @Inject
    private JpaMapper jpaMapper;

    protected JpaPlantCareDone copyDone(JpaPlantCareDone jpaPlantCareDone, PlantCareDone done) {

        jpaPlantCareDone.setCompletedAt(done.getCompletedAt());
        jpaPlantCareDone.setDetails(done.getDetails());

        return jpaPlantCareDone;
    }

    @Override
    @Transactional
    public PlantCareDone createDone(UUID ruleId, UUID accountId, PlantCareDone done) {

        JpaPlantCareRule rule = jpaPlantCareRuleRepository
                .findByIdOptional(ruleId)
                .orElseThrow(() -> new IllegalStateException("Rule not found"));

        JpaAccount account = jpaAccountRepository
                .findByIdOptional(accountId)
                .orElseThrow(() -> new IllegalStateException("Account not found"));

        JpaPlantCareDone entity = new JpaPlantCareDone();
        entity.setCompletedAt(done.getCompletedAt());
        entity.setDetails(done.getDetails());
        entity.setPlant(rule.getPlant());
        entity.setRule(rule);
        entity.setCompletedBy(account);

        jpaPlantCareDoneRepository.persist(entity);

        return jpaMapper.toPlantCareDone(entity);
    }

    @Override
    @Transactional
    public List<PlantCareDone> getDones(UUID ruleId) {
        return jpaPlantCareDoneRepository.find("rule.id", ruleId).list().stream()
                .map(jpaMapper::toPlantCareDone)
                .toList();
    }

    @Override
    @Transactional
    public Optional<PlantCareDone> getDoneById(UUID ruleId, UUID doneId) {
        return jpaPlantCareDoneRepository.findByIdOptional(doneId).map(jpaMapper::toPlantCareDone);
    }

    @Override
    @Transactional
    public PlantCareDone updateDoneById(UUID ruleId, UUID doneId, PlantCareDone done) {
        return jpaPlantCareDoneRepository
                .findByIdOptional(doneId)
                .map((v) -> copyDone(v, done))
                .map(jpaMapper::toPlantCareDone)
                .orElseThrow(() -> new IllegalStateException("Rule not found"));
    }

    @Override
    @Transactional
    public void deleteDoneById(UUID ruleId, UUID doneId) {
        jpaPlantCareDoneRepository.deleteById(doneId);
    }
}
