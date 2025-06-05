package de.thws.powerplants.adapters.out.persistence.jpa.entities;

import jakarta.persistence.Embeddable;

import java.io.Serializable;
import java.util.Objects;
import java.util.UUID;

@Embeddable
public class JpaPlantCareRuleDisabledId implements Serializable {

    private UUID plantCareRuleId;
    private UUID accountId;

    public JpaPlantCareRuleDisabledId() {}

    public JpaPlantCareRuleDisabledId(UUID plantCareRuleId, UUID accountId) {
        this.plantCareRuleId = plantCareRuleId;
        this.accountId = accountId;
    }

    public UUID getPlantCareRuleId() {
        return plantCareRuleId;
    }

    public void setPlantCareRuleId(UUID plantCareRuleId) {
        this.plantCareRuleId = plantCareRuleId;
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
        return Objects.equals(plantCareRuleId, that.plantCareRuleId) &&
                Objects.equals(accountId, that.accountId);
    }

    @Override
    public int hashCode() {
        return Objects.hash(plantCareRuleId, accountId);
    }
}
