package de.thws.powerplants.adapters.in.api.rest;

import de.thws.powerplants.adapters.in.api.rest.json.JsonPlantCareRule;
import de.thws.powerplants.adapters.in.api.rest.service.RestPlantCareRuleService;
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
    RestPlantCareRuleService restService;

    @POST
    public Response createRule(@PathParam("plantId") UUID plantId, JsonPlantCareRule jsonRule) {
        JsonPlantCareRule created = restService.createRule(plantId, jsonRule);
        return Response.status(Response.Status.CREATED).entity(created).build();
    }

    @GET
    public List<JsonPlantCareRule> getRules(@PathParam("plantId") UUID plantId) {
        return restService.getRules(plantId);
    }

    @PUT
    @Path("/{ruleId}")
    public JsonPlantCareRule updateRuleById(@PathParam("plantId") UUID plantId,
            @PathParam("ruleId") UUID ruleId,
            JsonPlantCareRule jsonRule) {
        return restService.updateRuleById(plantId, ruleId, jsonRule);
    }

    @DELETE
    @Path("/{ruleId}")
    public void deleteRuleById(@PathParam("plantId") UUID plantId, @PathParam("ruleId") UUID ruleId) {
        restService.deleteRuleById(plantId, ruleId);
    }

    @POST
    @Path("/{ruleId}/disable/{accountId}")
    public void disableRuleForAccount(
            @PathParam("ruleId") UUID ruleId,
            @PathParam("accountId") UUID accountId) {
        restService.disableRuleForAccount(ruleId, accountId);
    }
}