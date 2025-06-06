package de.thws.powerplants.adapters.in.api.rest;

import java.util.List;
import java.util.Optional;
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

        JsonPlantCareRule created = restPlantCareRuleService.createRule(plantId, jsonPlantCareRule);

        return Response.status(Response.Status.CREATED).entity(created).build();
    }

    @GET
    public Response getRules(@PathParam("plantId") UUID plantId) {

        List<JsonPlantCareRule> rules = restPlantCareRuleService.getRules(plantId);

        return Response.ok(rules).build();
    }

    @GET
    @Path("/{ruleId}")
    public Response getRuleById(@PathParam("plantId") UUID plantId, @PathParam("ruleId") UUID ruleId) {

        Optional<JsonPlantCareRule> jsonPlantCareRule = restPlantCareRuleService.getRuleById(plantId, ruleId);
        if (jsonPlantCareRule.isEmpty()) {
            throw new NotFoundException();
        }

        return Response.ok(jsonPlantCareRule.get()).build();
    }

    @PUT
    @Path("/{ruleId}")
    public Response updateRuleById(
            @PathParam("plantId") UUID plantId, @PathParam("ruleId") UUID ruleId, JsonPlantCareRule jsonPlantCareRule) {

        JsonPlantCareRule result = restPlantCareRuleService.updateRuleById(plantId, ruleId, jsonPlantCareRule);

        return Response.ok(result).build();
    }

    @DELETE
    @Path("/{ruleId}")
    public Response deleteRuleById(@PathParam("plantId") UUID plantId, @PathParam("ruleId") UUID ruleId) {

        restPlantCareRuleService.deleteRuleById(plantId, ruleId);

        return Response.noContent().build();
    }

    @POST
    @Path("/{ruleId}/disabled/{accountId}")
    @Consumes(MediaType.WILDCARD)
    public Response disableRuleForAccount(
            @PathParam("plantId") UUID plantId,
            @PathParam("ruleId") UUID ruleId,
            @PathParam("accountId") UUID accountId) {

        restPlantCareRuleService.disableRuleForAccount(plantId, ruleId, accountId);

        return Response.ok().build();
    }
}
