package de.thws.powerplants.adapters.out.persistence.jpa.entities;

import jakarta.persistence.*;

import de.thws.powerplants.core.domain.PruningPlantCareRule;

@Entity
@Table(name = "plant_care_rule_pruning")
public class JpaPruningPlantCareRule extends JpaPlantCareRule {

    @Enumerated(EnumType.STRING)
    @Column(name = "amount", nullable = false)
    private PruningPlantCareRule.Amount amount;

    public JpaPruningPlantCareRule() {}

    public PruningPlantCareRule.Amount getAmount() {
        return amount;
    }

    public void setAmount(PruningPlantCareRule.Amount amount) {
        this.amount = amount;
    }
}
