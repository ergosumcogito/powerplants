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
import de.thws.powerplants.adapters.in.api.rest.json.JsonHome;
import de.thws.powerplants.adapters.in.api.rest.service.RestHomeService;
import org.eclipse.microprofile.jwt.JsonWebToken;

@RolesAllowed(JwtUtils.USER_ROLE)
@Path("/homes")
@Produces(MediaType.APPLICATION_JSON)
@Consumes(MediaType.APPLICATION_JSON)
public class HomeResource {

    @Inject
    private RestHomeService homeService;

    @Inject
    private JsonWebToken jwt;

    public HomeResource() {}

    @POST
    public Response createHome(JsonHome jsonHome) {

        UUID jwtAccountId = UUID.fromString(jwt.getClaim(JwtUtils.ACCOUNT_ID_CLAIM));

        JsonHome result = homeService.createHome(jwtAccountId, jsonHome);

        return Response.status(Response.Status.CREATED).entity(result).build();
    }

    @GET
    public Response getHomes() {

        UUID jwtAccountId = UUID.fromString(jwt.getClaim(JwtUtils.ACCOUNT_ID_CLAIM));

        List<JsonHome> jsonHomes = homeService.getHomesForAccount(jwtAccountId);

        return Response.ok(jsonHomes).build();
    }

    @GET
    @Path("/{id}")
    public Response getHomeById(@PathParam("id") UUID id) {

        UUID jwtAccountId = UUID.fromString(jwt.getClaim(JwtUtils.ACCOUNT_ID_CLAIM));

        Optional<JsonHome> jsonHome = homeService.getHomeById(jwtAccountId, id);
        if (jsonHome.isEmpty()) {
            throw new NotFoundException();
        }

        return Response.ok(jsonHome.get()).build();
    }

    @PUT
    @Path("/{id}")
    public Response updateHome(@PathParam("id") UUID id, JsonHome jsonHome) {

        UUID jwtAccountId = UUID.fromString(jwt.getClaim(JwtUtils.ACCOUNT_ID_CLAIM));

        JsonHome result = homeService.updateHomeById(jwtAccountId, id, jsonHome);
        return Response.ok(result).build();
    }

    @DELETE
    @Path("/{id}")
    public Response deleteHome(@PathParam("id") UUID id) {

        UUID jwtAccountId = UUID.fromString(jwt.getClaim(JwtUtils.ACCOUNT_ID_CLAIM));

        homeService.deleteHomeById(jwtAccountId, id);

        return Response.noContent().build();
    }
}
