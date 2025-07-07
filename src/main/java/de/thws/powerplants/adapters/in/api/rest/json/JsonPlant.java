package de.thws.powerplants.adapters.in.api.rest.json;

import java.util.List;
import java.util.Map;
import java.util.UUID;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import com.fasterxml.jackson.databind.PropertyNamingStrategies;
import com.fasterxml.jackson.databind.annotation.JsonNaming;

@JsonIgnoreProperties(ignoreUnknown = true)
@JsonNaming(PropertyNamingStrategies.SnakeCaseStrategy.class)
public class JsonPlant {

    private UUID id;
    private String publicName;
    private String scientificName;
    private String description;
    private String imageId;
    private JsonPlantMetadata metadata;

    private List<? extends JsonPlantCareRule> plantCareRules;
    private List<JsonPlantCareDone> plantCareDones;
    private Map<String, Object> _links;

    public JsonPlant() {}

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

    public String getScientificName() {
        return scientificName;
    }

    public void setScientificName(String scientificName) {
        this.scientificName = scientificName;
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

    public JsonPlantMetadata getMetadata() {
        return metadata;
    }

    public void setMetadata(JsonPlantMetadata metadata) {
        this.metadata = metadata;
    }

    public List<? extends JsonPlantCareRule> getPlantCareRules() {
        return plantCareRules;
    }

    public void setPlantCareRules(List<? extends JsonPlantCareRule> plantCareRules) {
        this.plantCareRules = plantCareRules;
    }

    public List<JsonPlantCareDone> getPlantCareDones() {
        return plantCareDones;
    }

    public void setPlantCareDones(List<JsonPlantCareDone> plantCareDones) {
        this.plantCareDones = plantCareDones;
    }

    public Map<String, Object> get_links() {
        return _links;
    }

    public void set_links(Map<String, Object> _links) {
        this._links = _links;
    }

    public void addLinks(UUID groupId) {
        if (id == null || groupId == null) return;

        Map<String, Object> links = new java.util.HashMap<>();
        links.put("self", Map.of("href", "/groups/" + groupId + "/plants/" + id));
        links.put("update", Map.of("href", "/groups/" + groupId + "/plants/" + id, "method", "PUT"));
        links.put("delete", Map.of("href", "/groups/" + groupId + "/plants/" + id, "method", "DELETE"));
        links.put("care_rules", Map.of("href", "/plants/" + id + "/rules"));
        links.put("care_dones", Map.of("href", "/plants/" + id + "/care_dones"));

        if (imageId != null) {
            links.put("image", Map.of("href", "/images/" + imageId));
        }

        this._links = links;
    }
}
