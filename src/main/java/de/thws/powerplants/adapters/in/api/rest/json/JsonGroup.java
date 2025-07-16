package de.thws.powerplants.adapters.in.api.rest.json;

import java.util.List;
import java.util.Map;
import java.util.UUID;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import com.fasterxml.jackson.databind.PropertyNamingStrategies;
import com.fasterxml.jackson.databind.annotation.JsonNaming;

@JsonIgnoreProperties(ignoreUnknown = true)
@JsonNaming(PropertyNamingStrategies.SnakeCaseStrategy.class)
public class JsonGroup {

    private UUID id;
    private String publicName;
    private String description;
    private String imageId;

    private List<JsonPlant> plants;
    private Map<String, Object> _links;

    public JsonGroup() {}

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

    public String getImageId() {
        return imageId;
    }

    public void setImageId(String imageId) {
        this.imageId = imageId;
    }

    public List<JsonPlant> getPlants() {
        return plants;
    }

    public void setPlants(List<JsonPlant> plants) {
        this.plants = plants;
    }

    public Map<String, Object> get_links() {
        return _links;
    }

    public void set_links(Map<String, Object> _links) {
        this._links = _links;
    }

    public void addLinks(UUID homeId) {
        if (id == null || homeId == null) return;

        Map<String, Object> links = new java.util.HashMap<>();

        links.put("self", Map.of("href", "/homes/" + homeId + "/groups/" + id));
        links.put("update", Map.of("href", "/homes/" + homeId + "/groups/" + id, "method", "PUT"));
        links.put("delete", Map.of("href", "/homes/" + homeId + "/groups/" + id, "method", "DELETE"));
        links.put("plants", Map.of("href", "/homes/" + homeId + "/groups/" + id + "/plants"));
        links.put("add_plant", Map.of("href", "/homes/" + homeId + "/groups/" + id + "/plants", "method", "POST"));
        links.put("edit", Map.of("href", "/homes/" + homeId + "/groups/" + id + "/edit"));

        if (imageId != null) {
            links.put("image", Map.of("href", "/images/" + imageId));
        }

        this._links = links;
    }
}
