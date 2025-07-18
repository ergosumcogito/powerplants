package de.thws.powerplants.adapters.in.api.rest;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

import jakarta.annotation.security.RolesAllowed;
import jakarta.inject.Inject;
import jakarta.ws.rs.*;
import jakarta.ws.rs.core.MediaType;
import jakarta.ws.rs.core.Response;

import de.thws.powerplants.adapters.in.api.rest.auth.JwtUtils;
import de.thws.powerplants.adapters.in.api.rest.json.JsonPlantCareRule;
import de.thws.powerplants.adapters.in.api.rest.service.RestPlantCareRuleService;
import org.eclipse.microprofile.jwt.JsonWebToken;

@RolesAllowed(JwtUtils.USER_ROLE)
@Path("/plants/{plantId}/rules")
@Produces(MediaType.APPLICATION_JSON)
@Consumes(MediaType.APPLICATION_JSON)
public class PlantCareRuleResource {

    @Inject
    private RestPlantCareRuleService restPlantCareRuleService;

    @Inject
    private JsonWebToken jwt;

    public PlantCareRuleResource() {}

    @POST
    public Response createRule(@PathParam("plantId") UUID plantId, JsonPlantCareRule jsonPlantCareRule) {

        UUID jwtAccountId = UUID.fromString(jwt.getClaim(JwtUtils.ACCOUNT_ID_CLAIM));

        JsonPlantCareRule created = restPlantCareRuleService.createRule(jwtAccountId, plantId, jsonPlantCareRule);

        return Response.status(Response.Status.CREATED).entity(created).build();
    }

    @GET
    public Response getRules(@PathParam("plantId") UUID plantId) {

        UUID jwtAccountId = UUID.fromString(jwt.getClaim(JwtUtils.ACCOUNT_ID_CLAIM));

        List<JsonPlantCareRule> rules = restPlantCareRuleService.getRules(jwtAccountId, plantId);

        return Response.ok(rules).build();
    }

    @GET
    @Path("/{ruleId}")
    public Response getRuleById(@PathParam("plantId") UUID plantId, @PathParam("ruleId") UUID ruleId) {

        UUID jwtAccountId = UUID.fromString(jwt.getClaim(JwtUtils.ACCOUNT_ID_CLAIM));

        Optional<JsonPlantCareRule> jsonPlantCareRule =
                restPlantCareRuleService.getRuleById(jwtAccountId, plantId, ruleId);
        if (jsonPlantCareRule.isEmpty()) {
            throw new NotFoundException();
        }

        return Response.ok(jsonPlantCareRule.get()).build();
    }

    @PUT
    @Path("/{ruleId}")
    public Response updateRuleById(
            @PathParam("plantId") UUID plantId, @PathParam("ruleId") UUID ruleId, JsonPlantCareRule jsonPlantCareRule) {

        UUID jwtAccountId = UUID.fromString(jwt.getClaim(JwtUtils.ACCOUNT_ID_CLAIM));

        JsonPlantCareRule result =
                restPlantCareRuleService.updateRuleById(jwtAccountId, plantId, ruleId, jsonPlantCareRule);

        return Response.ok(result).build();
    }

    @DELETE
    @Path("/{ruleId}")
    public Response deleteRuleById(@PathParam("plantId") UUID plantId, @PathParam("ruleId") UUID ruleId) {

        UUID jwtAccountId = UUID.fromString(jwt.getClaim(JwtUtils.ACCOUNT_ID_CLAIM));

        restPlantCareRuleService.deleteRuleById(jwtAccountId, plantId, ruleId);

        return Response.noContent().build();
    }

    @POST
    @Path("/{ruleId}/disabled/{accountId}")
    public Response disableRuleForAccount(
            @PathParam("plantId") UUID plantId,
            @PathParam("ruleId") UUID ruleId,
            @PathParam("accountId") UUID accountId) {

        UUID jwtAccountId = UUID.fromString(jwt.getClaim(JwtUtils.ACCOUNT_ID_CLAIM));

        restPlantCareRuleService.disableRuleForAccount(jwtAccountId, plantId, ruleId, accountId);

        return Response.ok().build();
    }
}
