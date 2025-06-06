package de.thws.powerplants.adapters.out.persistence.jpa.repositories;

import java.util.UUID;

import jakarta.enterprise.context.ApplicationScoped;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.persistence.Query;
import jakarta.transaction.Transactional;

import de.thws.powerplants.adapters.out.persistence.jpa.entities.JpaPlantCareRuleDisabled;
import de.thws.powerplants.adapters.out.persistence.jpa.entities.JpaPlantCareRuleDisabledId;
import io.quarkus.hibernate.orm.panache.PanacheRepositoryBase;

@ApplicationScoped
public class JpaPlantCareRuleDisabledRepository
        implements PanacheRepositoryBase<JpaPlantCareRuleDisabled, JpaPlantCareRuleDisabledId> {

    @PersistenceContext
    private EntityManager entityManager;

    public JpaPlantCareRuleDisabledRepository() {}

    @Transactional
    public void deleteAllByRuleId(UUID ruleId) {
        Query query = entityManager.createQuery(
                "DELETE FROM JpaPlantCareRuleDisabled d WHERE d.id.plantCareRuleId = :ruleId");
        query.setParameter("ruleId", ruleId);
        query.executeUpdate();
    }
}
