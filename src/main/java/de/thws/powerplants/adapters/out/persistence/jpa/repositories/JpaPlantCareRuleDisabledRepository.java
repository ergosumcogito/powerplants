package de.thws.powerplants.adapters.out.persistence.jpa.repositories;

import de.thws.powerplants.adapters.out.persistence.jpa.entities.JpaPlantCareRuleDisabled;
import de.thws.powerplants.adapters.out.persistence.jpa.entities.JpaPlantCareRuleDisabledId;

import io.quarkus.hibernate.orm.panache.PanacheRepositoryBase;
import jakarta.enterprise.context.ApplicationScoped;

@ApplicationScoped
public class JpaPlantCareRuleDisabledRepository
        implements PanacheRepositoryBase<JpaPlantCareRuleDisabled, JpaPlantCareRuleDisabledId> {
}
