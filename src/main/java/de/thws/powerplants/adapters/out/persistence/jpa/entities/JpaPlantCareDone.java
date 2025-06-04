package de.thws.powerplants.adapters.out.persistence.jpa.entities;

import java.time.LocalDateTime;
import java.util.UUID;

import jakarta.persistence.*;

@Entity
@Table(name = "plant_care_done")
public class JpaPlantCareDone {

    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    @Column(name = "id")
    private UUID id;

    @Column(name = "completed_at", nullable = false)
    private LocalDateTime completedAt;

    @Column(name = "details")
    private String details;

    @ManyToOne(cascade = CascadeType.ALL, optional = false)
    @JoinColumn(name = "plant_id", nullable = false)
    private JpaPlant plant;

    @ManyToOne(cascade = CascadeType.ALL, optional = false)
    @JoinColumn(name = "plant_care_rule_id", nullable = false)
    private JpaPlantCareRule rule;

    @ManyToOne(cascade = CascadeType.ALL, optional = false)
    @JoinColumn(name = "completed_by", nullable = false)
    private JpaAccount completedBy;

    public JpaPlantCareDone() {}

    public UUID getId() {
        return id;
    }

    public void setId(UUID id) {
        this.id = id;
    }

    public LocalDateTime getCompletedAt() {
        return completedAt;
    }

    public void setCompletedAt(LocalDateTime completedAt) {
        this.completedAt = completedAt;
    }

    public String getDetails() {
        return details;
    }

    public void setDetails(String details) {
        this.details = details;
    }

    public JpaPlant getPlant() {
        return plant;
    }

    public void setPlant(JpaPlant plant) {
        this.plant = plant;
    }

    public JpaPlantCareRule getRule() {
        return rule;
    }

    public void setRule(JpaPlantCareRule rule) {
        this.rule = rule;
    }

    public JpaAccount getCompletedBy() {
        return completedBy;
    }

    public void setCompletedBy(JpaAccount completedBy) {
        this.completedBy = completedBy;
    }
}
