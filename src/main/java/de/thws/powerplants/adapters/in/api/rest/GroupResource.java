package de.thws.powerplants.adapters.in.api.rest;

import java.io.InputStream;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

import jakarta.annotation.security.RolesAllowed;
import jakarta.inject.Inject;
import jakarta.ws.rs.*;
import jakarta.ws.rs.core.MediaType;
import jakarta.ws.rs.core.Response;

import de.thws.powerplants.adapters.in.api.rest.auth.JwtUtils;
import de.thws.powerplants.adapters.in.api.rest.json.JsonGroup;
import de.thws.powerplants.adapters.in.api.rest.service.RestGroupService;
import org.eclipse.microprofile.jwt.JsonWebToken;
import org.jboss.resteasy.reactive.PartType;
import org.jboss.resteasy.reactive.RestForm;

@RolesAllowed(JwtUtils.USER_ROLE)
@Path("/homes/{home_id}/groups")
@Produces(MediaType.APPLICATION_JSON)
@Consumes(MediaType.APPLICATION_JSON)
public class GroupResource {

    @Inject
    private RestGroupService groupService;

    @Inject
    private JsonWebToken jwt;

    public GroupResource() {}

    @POST
    @Consumes(MediaType.MULTIPART_FORM_DATA)
    public Response createGroup(
            @PathParam("home_id") UUID homeId,
            @RestForm("group") @PartType(MediaType.APPLICATION_JSON) JsonGroup jsonGroup,
            @RestForm InputStream image) {

        UUID jwtAccountId = UUID.fromString(jwt.getClaim(JwtUtils.ACCOUNT_ID_CLAIM));

        JsonGroup result = groupService.createGroup(jwtAccountId, homeId, jsonGroup, image);

        return Response.status(Response.Status.CREATED).entity(result).build();
    }

    @GET
    public Response getGroups(@PathParam("home_id") UUID homeId) {

        UUID jwtAccountId = UUID.fromString(jwt.getClaim(JwtUtils.ACCOUNT_ID_CLAIM));

        List<JsonGroup> jsonGroups = groupService.getGroups(jwtAccountId, homeId);

        return Response.ok(jsonGroups).build();
    }

    @GET
    @Path("/{groupId}")
    public Response getGroupById(@PathParam("home_id") UUID homeId, @PathParam("groupId") UUID groupId) {

        UUID jwtAccountId = UUID.fromString(jwt.getClaim(JwtUtils.ACCOUNT_ID_CLAIM));

        Optional<JsonGroup> jsonGroup = groupService.getGroupById(jwtAccountId, homeId, groupId);
        if (jsonGroup.isEmpty()) {
            throw new NotFoundException();
        }

        return Response.ok(jsonGroup.get()).build();
    }

    @PUT
    @Path("/{groupId}")
    @Consumes(MediaType.MULTIPART_FORM_DATA)
    public Response updateGroupById(
            @PathParam("home_id") UUID homeId,
            @PathParam("groupId") UUID groupId,
            @RestForm("group") @PartType(MediaType.APPLICATION_JSON) JsonGroup jsonGroup,
            @RestForm InputStream image) {

        UUID jwtAccountId = UUID.fromString(jwt.getClaim(JwtUtils.ACCOUNT_ID_CLAIM));

        JsonGroup result = groupService.updateGroupById(jwtAccountId, homeId, groupId, jsonGroup, image);

        return Response.ok(result).build();
    }

    @DELETE
    @Path("/{groupId}")
    public Response deleteGroupById(@PathParam("home_id") UUID homeId, @PathParam("groupId") UUID groupId) {

        UUID jwtAccountId = UUID.fromString(jwt.getClaim(JwtUtils.ACCOUNT_ID_CLAIM));

        groupService.deleteGroupById(jwtAccountId, homeId, groupId);
        return Response.noContent().build();
    }
}
