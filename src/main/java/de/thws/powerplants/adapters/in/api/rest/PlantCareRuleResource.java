package de.thws.powerplants.adapters.in.api.rest;


import de.thws.powerplants.adapters.in.api.rest.json.JsonMapper;
import de.thws.powerplants.adapters.in.api.rest.json.JsonPlantCareRule;
import de.thws.powerplants.core.domain.PlantCareRule;
import de.thws.powerplants.core.ports.in.PlantCareRuleServicePortIn;
import jakarta.inject.Inject;
import jakarta.ws.rs.*;
import jakarta.ws.rs.core.MediaType;
import jakarta.ws.rs.core.Response;

import java.util.List;
import java.util.UUID;

@Path("/plants/{plantId}/rules")
@Produces(MediaType.APPLICATION_JSON)
@Consumes(MediaType.APPLICATION_JSON)
public class PlantCareRuleResource {

    @Inject
    PlantCareRuleServicePortIn ruleService;

    @Inject
    JsonMapper jsonMapper;

    @POST
    public Response createRule(@PathParam("plantId") UUID plantId, JsonPlantCareRule jsonRule) {
        PlantCareRule domainRule = jsonMapper.toPlantCareRule(jsonRule);
        PlantCareRule created = ruleService.createRule(plantId, domainRule);
        return Response.status(Response.Status.CREATED).entity(jsonMapper.toJsonPlantCareRule(created)).build();
    }

    @GET
    public List<JsonPlantCareRule> getRules(@PathParam("plantId") UUID plantId) {
        return ruleService.getRulesByPlantId(plantId).stream()
                .map(jsonMapper::toJsonPlantCareRule)
                .toList();
    }
}
