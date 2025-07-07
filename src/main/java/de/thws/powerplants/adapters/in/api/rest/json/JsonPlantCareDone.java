package de.thws.powerplants.adapters.in.api.rest.json;

import java.time.LocalDateTime;
import java.util.Map;
import java.util.UUID;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import com.fasterxml.jackson.databind.PropertyNamingStrategies;
import com.fasterxml.jackson.databind.annotation.JsonNaming;

@JsonIgnoreProperties(ignoreUnknown = true)
@JsonNaming(PropertyNamingStrategies.SnakeCaseStrategy.class)
public class JsonPlantCareDone {

    private UUID id;
    private LocalDateTime completedAt;
    private String details;

    private Map<String, Object> _links;

    public JsonPlantCareDone() {}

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

    public Map<String, Object> get_links() {
        return _links;
    }

    public void set_links(Map<String, Object> _links) {
        this._links = _links;
    }

    public void addLinks(UUID ruleId) {
        if (id == null || ruleId == null) return;

        this._links = Map.of(
                "self", Map.of("href", "/rules/" + ruleId + "/dones/" + id),
                "update", Map.of("href", "/rules/" + ruleId + "/dones/" + id, "method", "PUT"),
                "delete", Map.of("href", "/rules/" + ruleId + "/dones/" + id, "method", "DELETE"),
                "rule", Map.of("href", "/plants/{plantId}/rules/" + ruleId),
                "all_dones", Map.of("href", "/rules/" + ruleId + "/dones"));
    }
}
