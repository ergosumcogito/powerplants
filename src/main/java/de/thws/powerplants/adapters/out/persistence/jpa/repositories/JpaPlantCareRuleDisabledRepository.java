package de.thws.powerplants.adapters.out.persistence.jpa.repositories;

import jakarta.enterprise.context.ApplicationScoped;

import de.thws.powerplants.adapters.out.persistence.jpa.entities.JpaPlantCareRuleDisabled;
import de.thws.powerplants.adapters.out.persistence.jpa.entities.JpaPlantCareRuleDisabledId;
import io.quarkus.hibernate.orm.panache.PanacheRepositoryBase;

@ApplicationScoped
public class JpaPlantCareRuleDisabledRepository
        implements PanacheRepositoryBase<JpaPlantCareRuleDisabled, JpaPlantCareRuleDisabledId> {}
