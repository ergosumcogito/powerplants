package de.thws.powerplants.adapters.in.api.rest.service;

import java.io.InputStream;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

import jakarta.enterprise.context.ApplicationScoped;
import jakarta.inject.Inject;
import jakarta.ws.rs.NotAuthorizedException;

import de.thws.powerplants.adapters.in.api.rest.json.JsonGroup;
import de.thws.powerplants.adapters.in.api.rest.json.JsonMapper;
import de.thws.powerplants.core.domain.Group;
import de.thws.powerplants.core.domain.Home;
import de.thws.powerplants.core.ports.in.GroupServicePortIn;
import de.thws.powerplants.core.ports.in.HomeServicePortIn;
import de.thws.powerplants.core.ports.in.ImageServicePortIn;

@ApplicationScoped
public class RestGroupService {

    @Inject
    private GroupServicePortIn groupServicePortIn;

    @Inject
    private ImageServicePortIn imageServicePortIn;

    @Inject
    private HomeServicePortIn homeServicePortIn;

    @Inject
    private JsonMapper jsonMapper;

    public RestGroupService() {}

    private void assertAccess(UUID jwtAccountId, UUID homeId) {
        boolean hasAccess = homeServicePortIn.getHomesForAccount(jwtAccountId).stream()
                .anyMatch(home -> home.getId().equals(homeId));
        if (!hasAccess) {
            throw new NotAuthorizedException("Nicht dein Zuhause");
        }
    }

    public JsonGroup createGroup(UUID jwtAccountId, UUID homeId, JsonGroup jsonGroup, InputStream image) {
        assertAccess(jwtAccountId, homeId);

        Group group = jsonMapper.toGroup(jsonGroup);
        imageServicePortIn.updateImageInHolder(group, image);
        Group result = groupServicePortIn.createGroup(homeId, group);
        JsonGroup jsonResult = jsonMapper.toJsonGroup(result);
        jsonResult.addLinks(homeId);
        return jsonResult;
    }

    public List<JsonGroup> getGroups(UUID jwtAccountId, UUID homeId) {
        assertAccess(jwtAccountId, homeId);

        List<Group> result = groupServicePortIn.getGroups(homeId);
        return result.stream()
                .map(jsonMapper::toJsonGroup)
                .peek(jsonGroup -> jsonGroup.addLinks(homeId))
                .toList();
    }

    public Optional<JsonGroup> getGroupById(UUID jwtAccountId, UUID homeId, UUID groupId) {
        assertAccess(jwtAccountId, homeId);

        return groupServicePortIn
                .getGroupById(homeId, groupId)
                .map(jsonMapper::toJsonGroup)
                .map(jsonGroup -> {
                    jsonGroup.addLinks(homeId);
                    return jsonGroup;
                });
    }

    public JsonGroup updateGroupById(UUID jwtAccountId, UUID homeId, UUID groupId, JsonGroup jsonGroup, InputStream image) {
        assertAccess(jwtAccountId, homeId);

        Group group = jsonMapper.toGroup(jsonGroup);
        imageServicePortIn.updateImageInHolder(group, image);
        Group result = groupServicePortIn.updateGroupById(homeId, groupId, group);
        JsonGroup jsonResult = jsonMapper.toJsonGroup(result);
        jsonResult.addLinks(homeId);
        return jsonResult;
    }

    public void deleteGroupById(UUID jwtAccountId, UUID homeId, UUID groupId) {
        assertAccess(jwtAccountId, homeId);
        groupServicePortIn.deleteGroupById(homeId, groupId);
    }
}
