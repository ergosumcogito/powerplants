package de.thws.powerplants.adapters.in.api.rest.json;

import java.util.List;
import java.util.Map;
import java.util.UUID;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import com.fasterxml.jackson.databind.PropertyNamingStrategies;
import com.fasterxml.jackson.databind.annotation.JsonNaming;

@JsonIgnoreProperties(ignoreUnknown = true)
@JsonNaming(PropertyNamingStrategies.SnakeCaseStrategy.class)
public class JsonAccount {

    private UUID id;
    private String publicName;
    private String loginName;
    private String loginPassword;
    private String imageId;
    private List<JsonHome> homes;
    private Map<String, Object> _links;

    public JsonAccount() {}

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

    public String getLoginName() {
        return loginName;
    }

    public void setLoginName(String loginName) {
        this.loginName = loginName;
    }

    public String getLoginPassword() {
        return loginPassword;
    }

    public void setLoginPassword(String loginPassword) {
        this.loginPassword = loginPassword;
    }

    public String getImageId() {
        return imageId;
    }

    public void setImageId(String imageId) {
        this.imageId = imageId;
    }

    public List<JsonHome> getHomes() {
        return homes;
    }

    public void setHomes(List<JsonHome> homes) {
        this.homes = homes;
    }

    public Map<String, Object> get_links() {
        return _links;
    }

    public void set_links(Map<String, Object> _links) {
        this._links = _links;
    }

    public void addLinks() {
        if (id == null) return;

        Map<String, Object> links = new java.util.HashMap<>();

        links.put("self", Map.of("href", "/accounts/" + id));
        links.put("update", Map.of("href", "/accounts/" + id, "method", "PUT"));
        links.put("delete", Map.of("href", "/accounts/" + id, "method", "DELETE"));
        links.put("homes", Map.of("href", "/accounts/" + id + "/homes"));
        links.put("add_home", Map.of("href", "/accounts/" + id + "/homes/{homeId}", "method", "POST"));
        links.put("create_home", Map.of("href", "/accounts/" + id + "/homes/create", "method", "POST"));
        links.put("join_home", Map.of("href", "/accounts/" + id + "/homes/join", "method", "POST"));
        links.put("profile", Map.of("href", "/accounts/" + id + "/profile"));

        if (imageId != null) {
            links.put("avatar", Map.of("href", "/images/" + imageId));
        }

        this._links = links;
    }
}
