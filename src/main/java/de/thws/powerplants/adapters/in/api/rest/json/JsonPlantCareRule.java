package de.thws.powerplants.adapters.in.api.rest.json;

import java.util.Map;
import java.util.UUID;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import com.fasterxml.jackson.annotation.JsonSubTypes;
import com.fasterxml.jackson.annotation.JsonTypeInfo;
import com.fasterxml.jackson.databind.PropertyNamingStrategies;
import com.fasterxml.jackson.databind.annotation.JsonNaming;

@JsonIgnoreProperties(ignoreUnknown = true)
@JsonNaming(PropertyNamingStrategies.SnakeCaseStrategy.class)
@JsonTypeInfo(use = JsonTypeInfo.Id.NAME, include = JsonTypeInfo.As.PROPERTY, property = "type", visible = true)
@JsonSubTypes({
    @JsonSubTypes.Type(value = JsonWaterPlantCareRule.class, name = "water"),
    @JsonSubTypes.Type(value = JsonSunlightPlantCareRule.class, name = "sunlight"),
    @JsonSubTypes.Type(value = JsonPruningPlantCareRule.class, name = "pruning"),
    @JsonSubTypes.Type(value = JsonCustomPlantCareRule.class, name = "custom")
})
public abstract class JsonPlantCareRule {

    private UUID id;
    private String publicName;
    private boolean enabled;
    private String cron;
    private String instructions;
    private Map<String, Object> _links;

    protected JsonPlantCareRule() {}

    public UUID getId() {
        return id;
    }

    public void setId(UUID id) {
        this.id = id;
    }

    public String getPublicName() {
        return publicName;
    }

    public void setPublicName(String publicName) {
        this.publicName = publicName;
    }

    public boolean isEnabled() {
        return enabled;
    }

    public void setEnabled(boolean enabled) {
        this.enabled = enabled;
    }

    public String getCron() {
        return cron;
    }

    public void setCron(String cron) {
        this.cron = cron;
    }

    public String getInstructions() {
        return instructions;
    }

    public void setInstructions(String instructions) {
        this.instructions = instructions;
    }

    public Map<String, Object> get_links() {
        return _links;
    }

    public void set_links(Map<String, Object> _links) {
        this._links = _links;
    }

    public void addLinks(UUID plantId) {
        if (id == null || plantId == null) return;

        this._links = Map.of(
                "self", Map.of("href", "/plants/" + plantId + "/rules/" + id),
                "update", Map.of("href", "/plants/" + plantId + "/rules/" + id, "method", "PUT"),
                "delete", Map.of("href", "/plants/" + plantId + "/rules/" + id, "method", "DELETE"),
                "disable",
                        Map.of(
                                "href",
                                "/plants/" + plantId + "/rules/" + id + "/disabled/{accountId}",
                                "method",
                                "POST"),
                "create_done", Map.of("href", "/rules/" + id + "/dones/{accountId}", "method", "POST"),
                "dones", Map.of("href", "/rules/" + id + "/dones"));
    }
}
