package de.thws.powerplants.adapters.in.api.rest;

import java.util.List;
import java.util.UUID;

import jakarta.inject.Inject;
import jakarta.ws.rs.*;
import jakarta.ws.rs.core.MediaType;
import jakarta.ws.rs.core.Response;

import de.thws.powerplants.adapters.in.api.rest.json.JsonPlantCareRule;
import de.thws.powerplants.adapters.in.api.rest.service.RestPlantCareRuleService;

@Path("/plants/{plantId}/rules")
@Produces(MediaType.APPLICATION_JSON)
@Consumes(MediaType.APPLICATION_JSON)
public class PlantCareRuleResource {

    @Inject
    private RestPlantCareRuleService restPlantCareRuleService;

    public PlantCareRuleResource() {}

    @POST
    public Response createRule(@PathParam("plantId") UUID plantId, JsonPlantCareRule jsonPlantCareRule) {

        JsonPlantCareRule result = restPlantCareRuleService.createRule(plantId, jsonPlantCareRule);

        return Response.status(Response.Status.CREATED).entity(result).build();
    }

    @GET
    public Response getRules(@PathParam("plantId") UUID plantId) {

        List<JsonPlantCareRule> rules = restPlantCareRuleService.getRules(plantId);

        return Response.ok(rules).build();
    }
}
