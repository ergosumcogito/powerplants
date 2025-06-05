package de.thws.powerplants.adapters.out.persistence.jpa.entities;

import jakarta.persistence.*;

import java.io.Serializable;
import java.util.Objects;

@Entity
@Table(name = "plant_care_rule_disabled")
public class JpaPlantCareRuleDisabled {

    @EmbeddedId
    private JpaPlantCareRuleDisabledId id;

    @ManyToOne(optional = false, cascade = CascadeType.ALL)
    @MapsId("plantCareRuleId")
    @JoinColumn(name = "plant_care_rule_id", nullable = false)
    private JpaPlantCareRule plantCareRule;

    @ManyToOne(optional = false, cascade = CascadeType.ALL)
    @MapsId("accountId")
    @JoinColumn(name = "account_id", nullable = false)
    private JpaAccount account;

    public JpaPlantCareRuleDisabled() {}

    public JpaPlantCareRuleDisabledId getId() {
        return id;
    }

    public void setId(JpaPlantCareRuleDisabledId id) {
        this.id = id;
    }

    public JpaPlantCareRule getPlantCareRule() {
        return plantCareRule;
    }

    public void setPlantCareRule(JpaPlantCareRule plantCareRule) {
        this.plantCareRule = plantCareRule;
    }

    public JpaAccount getAccount() {
        return account;
    }

    public void setAccount(JpaAccount account) {
        this.account = account;
    }
}
