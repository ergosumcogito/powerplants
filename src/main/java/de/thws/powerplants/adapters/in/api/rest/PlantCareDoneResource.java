package de.thws.powerplants.adapters.in.api.rest;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

import jakarta.inject.Inject;
import jakarta.ws.rs.*;
import jakarta.ws.rs.core.MediaType;
import jakarta.ws.rs.core.Response;

import de.thws.powerplants.adapters.in.api.rest.json.JsonPlantCareDone;
import de.thws.powerplants.adapters.in.api.rest.service.RestPlantCareDoneService;

@Path("/rules/{ruleId}/dones")
@Produces(MediaType.APPLICATION_JSON)
@Consumes(MediaType.APPLICATION_JSON)
public class PlantCareDoneResource {

    @Inject
    private RestPlantCareDoneService restPlantCareDoneService;

    public PlantCareDoneResource() {}

    @POST
    @Path("/{accountId}")
    public Response createDone(
            @PathParam("ruleId") UUID ruleId,
            @PathParam("accountId") UUID accountId,
            JsonPlantCareDone jsonPlantCareDone) {

        JsonPlantCareDone created = restPlantCareDoneService.createDone(ruleId, accountId, jsonPlantCareDone);

        return Response.status(Response.Status.CREATED).entity(created).build();
    }

    @GET
    public Response getAllDone(@PathParam("ruleId") UUID ruleId) {

        List<JsonPlantCareDone> dones = restPlantCareDoneService.getDones(ruleId);

        return Response.ok(dones).build();
    }

    @GET
    @Path("/{doneId}")
    public Response getDoneById(@PathParam("ruleId") UUID ruleId, @PathParam("doneId") UUID doneId) {

        Optional<JsonPlantCareDone> jsonPlantCareDone = restPlantCareDoneService.getDoneById(ruleId, doneId);
        if (jsonPlantCareDone.isEmpty()) {
            throw new NotFoundException();
        }

        return Response.ok(jsonPlantCareDone.get()).build();
    }

    @PUT
    @Path("/{doneId}")
    public Response updateDoneById(
            @PathParam("ruleId") UUID ruleId, @PathParam("doneId") UUID doneId, JsonPlantCareDone jsonPlantCareDone) {

        JsonPlantCareDone updated = restPlantCareDoneService.updateDoneById(ruleId, doneId, jsonPlantCareDone);

        return Response.ok(updated).build();
    }

    @DELETE
    @Path("/{doneId}")
    public Response deleteDoneById(@PathParam("ruleId") UUID ruleId, @PathParam("doneId") UUID doneId) {

        restPlantCareDoneService.deleteDoneById(ruleId, doneId);

        return Response.noContent().build();
    }
}
