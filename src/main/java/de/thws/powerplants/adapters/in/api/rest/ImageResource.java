package de.thws.powerplants.adapters.in.api.rest;

import java.io.InputStream;
import java.util.UUID;

import jakarta.annotation.security.RolesAllowed;
import jakarta.inject.Inject;
import jakarta.ws.rs.*;
import jakarta.ws.rs.core.MediaType;
import jakarta.ws.rs.core.Response;

import de.thws.powerplants.adapters.in.api.rest.auth.JwtUtils;
import de.thws.powerplants.adapters.in.api.rest.service.RestImageService;
import org.eclipse.microprofile.jwt.JsonWebToken;

@RolesAllowed(JwtUtils.USER_ROLE)
@Path("/images/{imageId}")
@Produces(MediaType.APPLICATION_OCTET_STREAM)
@Consumes(MediaType.APPLICATION_OCTET_STREAM)
public class ImageResource {

    @Inject
    private RestImageService imageService;

    @Inject
    private JsonWebToken jwt;

    public ImageResource() {}

    @PUT
    public Response createImage(@PathParam("imageId") UUID imageId, InputStream inputStream) {

        UUID jwtAccountId = UUID.fromString(jwt.getClaim(JwtUtils.ACCOUNT_ID_CLAIM));

        imageService.createImage(jwtAccountId, imageId, inputStream);

        return Response.ok().build();
    }

    @GET
    public Response getImageByIdWithAuth(@PathParam("imageId") UUID imageId) {
        UUID jwtAccountId = UUID.fromString(jwt.getClaim(JwtUtils.ACCOUNT_ID_CLAIM));
        InputStream inputStream = imageService.getImageByIdWithAuth(jwtAccountId, imageId);
        return Response.ok(inputStream).build();
    }

}
