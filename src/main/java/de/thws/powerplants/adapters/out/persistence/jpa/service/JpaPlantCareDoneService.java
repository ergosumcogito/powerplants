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
    JpaPlantRepository plantRepository;

    @Inject
    JpaPlantCareRuleRepository ruleRepository;

    @Inject
    JpaAccountRepository accountRepository;

    @Inject
    JpaPlantCareDoneRepository doneRepository;

    @Inject
    JpaMapper mapper;

    @Override
    @Transactional
    public PlantCareDone createDone(UUID plantId, UUID ruleId, UUID accountId, PlantCareDone done) {
        JpaPlant plant = plantRepository
                .findByIdOptional(plantId)
                .orElseThrow(() -> new IllegalStateException("Plant not found"));

        JpaPlantCareRule rule =
                ruleRepository.findByIdOptional(ruleId).orElseThrow(() -> new IllegalStateException("Rule not found"));

        JpaAccount account = accountRepository
                .findByIdOptional(accountId)
                .orElseThrow(() -> new IllegalStateException("Account not found"));

        JpaPlantCareDone entity = new JpaPlantCareDone();
        entity.setCompletedAt(done.getCompletedAt());
        entity.setDetails(done.getDetails());
        entity.setPlant(plant);
        entity.setRule(rule);
        entity.setCompletedBy(account);

        doneRepository.persist(entity);
        return mapper.toPlantCareDone(entity);
    }

    @Override
    @Transactional
    public List<PlantCareDone> getDone(UUID plantId, UUID ruleId) {
        return doneRepository.find("plant.id = ?1 and rule.id = ?2", plantId, ruleId).stream()
                .map(mapper::toPlantCareDone)
                .toList();
    }

    @Override
    @Transactional
    public Optional<PlantCareDone> getDoneById(UUID id) {
        return doneRepository.findByIdOptional(id).map(mapper::toPlantCareDone);
    }

    @Override
    @Transactional
    public PlantCareDone updateDoneById(UUID id, PlantCareDone done) {
        return doneRepository
                .findByIdOptional(id)
                .map(entity -> {
                    entity.setCompletedAt(done.getCompletedAt());
                    entity.setDetails(done.getDetails());
                    return mapper.toPlantCareDone(entity);
                })
                .orElseThrow(() -> new IllegalStateException("Done not found"));
    }

    @Override
    @Transactional
    public void deleteDoneById(UUID id) {
        doneRepository.deleteById(id);
    }
}
