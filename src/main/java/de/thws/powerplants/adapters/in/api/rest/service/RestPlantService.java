package de.thws.powerplants.adapters.in.api.rest.service;

import java.io.InputStream;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

import jakarta.enterprise.context.ApplicationScoped;
import jakarta.inject.Inject;

import de.thws.powerplants.adapters.in.api.rest.json.JsonMapper;
import de.thws.powerplants.adapters.in.api.rest.json.JsonPlant;
import de.thws.powerplants.core.domain.Plant;
import de.thws.powerplants.core.ports.in.GroupServicePortIn;
import de.thws.powerplants.core.ports.in.ImageServicePortIn;
import de.thws.powerplants.core.ports.in.PlantServicePortIn;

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

    public JsonPlant createPlant(UUID jwtAccountId, UUID groupId, JsonPlant jsonPlant, InputStream image) {

        Plant plant = jsonMapper.toPlant(jsonPlant);
        imageServicePortIn.updateImageInHolder(plant, image);
        Plant result = plantServicePortIn.createPlant(groupId, plant);

        JsonPlant jsonResult = jsonMapper.toJsonPlant(result);
        jsonResult.addLinks(groupId);
        return jsonResult;
    }

    public List<JsonPlant> getPlants(UUID jwtAccountId, UUID groupId) {

        List<Plant> plants = plantServicePortIn.getPlants(groupId);
        return plants.stream()
                .map(jsonMapper::toJsonPlant)
                .peek(p -> p.addLinks(groupId))
                .toList();
    }

    public Optional<JsonPlant> getPlantById(UUID jwtAccountId, UUID groupId, UUID plantId) {

        return plantServicePortIn
                .getPlantById(groupId, plantId)
                .map(jsonMapper::toJsonPlant)
                .map(p -> {
                    p.addLinks(groupId);
                    return p;
                });
    }

    public JsonPlant updatePlantById(
            UUID jwtAccountId, UUID groupId, UUID plantId, JsonPlant jsonPlant, InputStream image) {

        Plant plant = jsonMapper.toPlant(jsonPlant);
        imageServicePortIn.updateImageInHolder(plant, image);
        Plant result = plantServicePortIn.updatePlantById(groupId, plantId, plant);

        JsonPlant jsonResult = jsonMapper.toJsonPlant(result);
        jsonResult.addLinks(groupId);
        return jsonResult;
    }

    public void deletePlantById(UUID jwtAccountId, UUID groupId, UUID plantId) {

        plantServicePortIn.deletePlantById(groupId, plantId);
    }
}
