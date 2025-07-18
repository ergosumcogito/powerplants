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
import de.thws.powerplants.adapters.in.api.rest.json.JsonPlantCareDone;
import de.thws.powerplants.adapters.in.api.rest.service.RestPlantCareDoneService;
import org.eclipse.microprofile.jwt.JsonWebToken;

@RolesAllowed(JwtUtils.USER_ROLE)
@Path("/rules/{ruleId}/dones")
@Produces(MediaType.APPLICATION_JSON)
@Consumes(MediaType.APPLICATION_JSON)
public class PlantCareDoneResource {

    @Inject
    private RestPlantCareDoneService restPlantCareDoneService;

    @Inject
    private JsonWebToken jwt;

    public PlantCareDoneResource() {}

    @POST
    @Path("/{accountId}")
    public Response createDone(
            @PathParam("ruleId") UUID ruleId,
            @PathParam("accountId") UUID accountId,
            JsonPlantCareDone jsonPlantCareDone) {

        UUID jwtAccountId = UUID.fromString(jwt.getClaim(JwtUtils.ACCOUNT_ID_CLAIM));

        JsonPlantCareDone created =
                restPlantCareDoneService.createDone(jwtAccountId, ruleId, accountId, jsonPlantCareDone);

        return Response.status(Response.Status.CREATED).entity(created).build();
    }

    @GET
    public Response getDones(@PathParam("ruleId") UUID ruleId) {

        UUID jwtAccountId = UUID.fromString(jwt.getClaim(JwtUtils.ACCOUNT_ID_CLAIM));

        List<JsonPlantCareDone> dones = restPlantCareDoneService.getDones(jwtAccountId, ruleId);

        return Response.ok(dones).build();
    }

    @GET
    @Path("/{doneId}")
    public Response getDoneById(@PathParam("ruleId") UUID ruleId, @PathParam("doneId") UUID doneId) {

        UUID jwtAccountId = UUID.fromString(jwt.getClaim(JwtUtils.ACCOUNT_ID_CLAIM));

        Optional<JsonPlantCareDone> jsonPlantCareDone =
                restPlantCareDoneService.getDoneById(jwtAccountId, ruleId, doneId);
        if (jsonPlantCareDone.isEmpty()) {
            throw new NotFoundException();
        }

        return Response.ok(jsonPlantCareDone.get()).build();
    }

    @PUT
    @Path("/{doneId}")
    public Response updateDoneById(
            @PathParam("ruleId") UUID ruleId, @PathParam("doneId") UUID doneId, JsonPlantCareDone jsonPlantCareDone) {

        UUID jwtAccountId = UUID.fromString(jwt.getClaim(JwtUtils.ACCOUNT_ID_CLAIM));

        JsonPlantCareDone updated =
                restPlantCareDoneService.updateDoneById(jwtAccountId, ruleId, doneId, jsonPlantCareDone);

        return Response.ok(updated).build();
    }

    @DELETE
    @Path("/{doneId}")
    public Response deleteDoneById(@PathParam("ruleId") UUID ruleId, @PathParam("doneId") UUID doneId) {

        UUID jwtAccountId = UUID.fromString(jwt.getClaim(JwtUtils.ACCOUNT_ID_CLAIM));

        restPlantCareDoneService.deleteDoneById(jwtAccountId, ruleId, doneId);

        return Response.noContent().build();
    }
}
