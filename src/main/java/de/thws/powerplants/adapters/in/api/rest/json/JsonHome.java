package de.thws.powerplants.adapters.in.api.rest.json;

import java.util.List;
import java.util.Map;
import java.util.UUID;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import com.fasterxml.jackson.databind.PropertyNamingStrategies;
import com.fasterxml.jackson.databind.annotation.JsonNaming;

@JsonIgnoreProperties(ignoreUnknown = true)
@JsonNaming(PropertyNamingStrategies.SnakeCaseStrategy.class)
public class JsonHome {

    private UUID id;
    private String publicName;
    private String description;

    private List<JsonAccount> accounts;
    private List<JsonGroup> groups;
    private Map<String, Object> _links;

    public JsonHome() {}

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

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public List<JsonAccount> getAccounts() {
        return accounts;
    }

    public void setAccounts(List<JsonAccount> accounts) {
        this.accounts = accounts;
    }

    public List<JsonGroup> getGroups() {
        return groups;
    }

    public void setGroups(List<JsonGroup> groups) {
        this.groups = groups;
    }

    public Map<String, Object> get_links() {
        return _links;
    }

    public void set_links(Map<String, Object> _links) {
        this._links = _links;
    }

    public void addLinks() {
        if (id == null) return;

        this._links = Map.of(
                "self", Map.of("href", "/homes/" + id),
                "update", Map.of("href", "/homes/" + id, "method", "PUT"),
                "delete", Map.of("href", "/homes/" + id, "method", "DELETE"),
                "members", Map.of("href", "/homes/" + id + "/members"),
                "groups", Map.of("href", "/homes/" + id + "/groups"),
                "dashboard", Map.of("href", "/homes/" + id + "/dashboard"),
                "join", Map.of("href", "/homes/join", "method", "POST"));
    }
}
