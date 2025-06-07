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

@Path("/plants/{plantId}/rules/{ruleId}/done")
@Produces(MediaType.APPLICATION_JSON)
@Consumes(MediaType.APPLICATION_JSON)
public class PlantCareDoneResource {

    @Inject
    RestPlantCareDoneService restPlantCareDoneService;

    public PlantCareDoneResource() {}

    @POST
    @Path("/{accountId}")
    public Response createDone(
            @PathParam("plantId") UUID plantId,
            @PathParam("ruleId") UUID ruleId,
            @PathParam("accountId") UUID accountId,
            JsonPlantCareDone jsonDone) {

        JsonPlantCareDone created = restPlantCareDoneService.createDone(plantId, ruleId, accountId, jsonDone);
        return Response.status(Response.Status.CREATED).entity(created).build();
    }

    @GET
    public Response getAllDone(@PathParam("plantId") UUID plantId, @PathParam("ruleId") UUID ruleId) {
        List<JsonPlantCareDone> done = restPlantCareDoneService.getDone(plantId, ruleId);
        return Response.ok(done).build();
    }

    @GET
    @Path("/{id}")
    public Response getDoneById(@PathParam("id") UUID id) {
        Optional<JsonPlantCareDone> json = restPlantCareDoneService.getDoneById(id);
        if (json.isEmpty()) {
            throw new NotFoundException();
        }
        return Response.ok(json.get()).build();
    }

    @PUT
    @Path("/{id}")
    public Response updateDoneById(@PathParam("id") UUID id, JsonPlantCareDone jsonDone) {
        JsonPlantCareDone updated = restPlantCareDoneService.updateDoneById(id, jsonDone);
        return Response.ok(updated).build();
    }

    @DELETE
    @Path("/{id}")
    public Response deleteDoneById(@PathParam("id") UUID id) {
        restPlantCareDoneService.deleteDoneById(id);
        return Response.noContent().build();
    }
}
