package de.thws.powerplants.adapters.out.persistence.jpa.entities;

import jakarta.persistence.*;

import java.util.UUID;

@Entity
@Table(name = "plant_care_rule_disabled")
@IdClass(JpaPlantCareRuleDisabledId.class)
public class JpaPlantCareRuleDisabled {

    @Id
    @ManyToOne
    @JoinColumn(name = "plant_care_rule_id", nullable = false)
    private JpaPlantCareRule plantCareRule;

    @Id
    @Column(name = "account_id", nullable = false)
    private UUID accountId;

    public JpaPlantCareRuleDisabled() {}

    public JpaPlantCareRule getPlantCareRule() {
        return plantCareRule;
    }

    public void setPlantCareRule(JpaPlantCareRule plantCareRule) {
        this.plantCareRule = plantCareRule;
    }

    public UUID getAccountId() {
        return accountId;
    }

    public void setAccountId(UUID accountId) {
        this.accountId = accountId;
    }
}
