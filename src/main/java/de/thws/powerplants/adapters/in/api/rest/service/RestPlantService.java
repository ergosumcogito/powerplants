package de.thws.powerplants.adapters.in.api.rest.service;

import java.io.InputStream;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

import jakarta.enterprise.context.ApplicationScoped;
import jakarta.inject.Inject;
import jakarta.ws.rs.NotAuthorizedException;

import de.thws.powerplants.adapters.in.api.rest.json.JsonMapper;
import de.thws.powerplants.adapters.in.api.rest.json.JsonPlant;
import de.thws.powerplants.core.domain.Group;
import de.thws.powerplants.core.domain.Plant;
import de.thws.powerplants.core.ports.in.ImageServicePortIn;
import de.thws.powerplants.core.ports.in.PlantServicePortIn;
import de.thws.powerplants.core.ports.in.GroupServicePortIn;

@ApplicationScoped
public class RestPlantService {

    @Inject
    private PlantServicePortIn plantServicePortIn;

    @Inject
    private ImageServicePortIn imageServicePortIn;

    @Inject
    private JsonMapper jsonMapper;

    @Inject
    private GroupServicePortIn groupServicePortIn;

    public RestPlantService() {}

    private void checkAccessToGroup(UUID jwtAccountId, UUID groupId) {
        Optional<Plant> anyPlant = plantServicePortIn.getPlants(groupId).stream().findFirst();
        if (anyPlant.isEmpty()) {
            throw new NotAuthorizedException("Zugriff verweigert, keine Pflanze in Gruppe");
        }

        UUID homeId = anyPlant.get().getGroup().getHome().getId();

        Optional<Group> group = groupServicePortIn.getGroupById(homeId, groupId);
        if (group.isEmpty() || group.get().getHome().getAccounts().stream().noneMatch(a -> a.getId().equals(jwtAccountId))) {
            throw new NotAuthorizedException("Nicht deine Gruppe");
        }
    }

    public JsonPlant createPlant(UUID jwtAccountId, UUID groupId, JsonPlant jsonPlant, InputStream image) {
        checkAccessToGroup(jwtAccountId, groupId);

        Plant plant = jsonMapper.toPlant(jsonPlant);
        imageServicePortIn.updateImageInHolder(plant, image);
        Plant result = plantServicePortIn.createPlant(groupId, plant);

        JsonPlant jsonResult = jsonMapper.toJsonPlant(result);
        jsonResult.addLinks(groupId);
        return jsonResult;
    }

    public List<JsonPlant> getPlants(UUID jwtAccountId, UUID groupId) {
        checkAccessToGroup(jwtAccountId, groupId);

        List<Plant> plants = plantServicePortIn.getPlants(groupId);
        return plants.stream()
                .map(jsonMapper::toJsonPlant)
                .peek(p -> p.addLinks(groupId))
                .toList();
    }

    public Optional<JsonPlant> getPlantById(UUID jwtAccountId, UUID groupId, UUID plantId) {
        checkAccessToGroup(jwtAccountId, groupId);

        return plantServicePortIn
                .getPlantById(groupId, plantId)
                .map(jsonMapper::toJsonPlant)
                .map(p -> {
                    p.addLinks(groupId);
                    return p;
                });
    }

    public JsonPlant updatePlantById(UUID jwtAccountId, UUID groupId, UUID plantId, JsonPlant jsonPlant, InputStream image) {
        checkAccessToGroup(jwtAccountId, groupId);

        Plant plant = jsonMapper.toPlant(jsonPlant);
        imageServicePortIn.updateImageInHolder(plant, image);
        Plant result = plantServicePortIn.updatePlantById(groupId, plantId, plant);

        JsonPlant jsonResult = jsonMapper.toJsonPlant(result);
        jsonResult.addLinks(groupId);
        return jsonResult;
    }

    public void deletePlantById(UUID jwtAccountId, UUID groupId, UUID plantId) {
        checkAccessToGroup(jwtAccountId, groupId);
        plantServicePortIn.deletePlantById(groupId, plantId);
    }
}
