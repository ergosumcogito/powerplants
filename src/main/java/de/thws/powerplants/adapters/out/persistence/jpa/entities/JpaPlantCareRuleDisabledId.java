package de.thws.powerplants.adapters.out.persistence.jpa.entities;

import java.io.Serializable;
import java.util.Objects;
import java.util.UUID;

public class JpaPlantCareRuleDisabledId implements Serializable {

    private UUID plantCareRule;
    private UUID accountId;

    public JpaPlantCareRuleDisabledId() {}

    public JpaPlantCareRuleDisabledId(UUID plantCareRule, UUID accountId) {
        this.plantCareRule = plantCareRule;
        this.accountId = accountId;
    }

    public UUID getPlantCareRule() {
        return plantCareRule;
    }

    public void setPlantCareRule(UUID plantCareRule) {
        this.plantCareRule = plantCareRule;
    }

    public UUID getAccountId() {
        return accountId;
    }

    public void setAccountId(UUID accountId) {
        this.accountId = accountId;
    }

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (!(o instanceof JpaPlantCareRuleDisabledId that)) return false;
        return Objects.equals(plantCareRule, that.plantCareRule) &&
                Objects.equals(accountId, that.accountId);
    }

    @Override
    public int hashCode() {
        return Objects.hash(plantCareRule, accountId);
    }
}
