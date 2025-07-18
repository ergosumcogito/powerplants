package de.thws.powerplants.adapters.in.api.rest;

import java.io.InputStream;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

import jakarta.inject.Inject;
import jakarta.ws.rs.*;
import jakarta.ws.rs.core.MediaType;
import jakarta.ws.rs.core.Response;

import de.thws.powerplants.adapters.in.api.rest.auth.JwtUtils;
import de.thws.powerplants.adapters.in.api.rest.json.JsonAccount;
import de.thws.powerplants.adapters.in.api.rest.json.JsonLoginRequest;
import de.thws.powerplants.adapters.in.api.rest.service.RestAccountService;
import org.eclipse.microprofile.jwt.JsonWebToken;
import org.jboss.resteasy.reactive.PartType;
import org.jboss.resteasy.reactive.RestForm;

@Path("/accounts")
@Produces(MediaType.APPLICATION_JSON)
@Consumes(MediaType.APPLICATION_JSON)
public class AccountResource {

    @Inject
    private RestAccountService accountService;

    @Inject
    private JsonWebToken jwt;

    public AccountResource() {}

    @POST
    @Path("/login")
    public Response login(JsonLoginRequest loginRequest) {

        String token = accountService.login(loginRequest.getLoginName(), loginRequest.getLoginPassword());

        return Response.ok(token).build();
    }

    @POST
    @Consumes(MediaType.MULTIPART_FORM_DATA)
    public Response createAccount(
            @RestForm("account") @PartType(MediaType.APPLICATION_JSON) JsonAccount jsonAccount,
            @RestForm InputStream image) {

        JsonAccount result = accountService.createAccount(jsonAccount, image);

        return Response.status(Response.Status.CREATED).entity(result).build();
    }

    @GET
    public Response getAccounts() {

        UUID jwtAccountId = UUID.fromString(jwt.getClaim(JwtUtils.ACCOUNT_ID_CLAIM));

        List<JsonAccount> jsonAccounts = accountService.getAccounts();

        return Response.ok(jsonAccounts).build();
    }

    @GET
    @Path("/{id}")
    public Response getAccountById(@PathParam("id") UUID id) {

        UUID jwtAccountId = UUID.fromString(jwt.getClaim(JwtUtils.ACCOUNT_ID_CLAIM));

        Optional<JsonAccount> jsonAccount = accountService.getAccountById(id);
        if (jsonAccount.isEmpty()) {
            throw new NotFoundException();
        }

        return Response.ok(jsonAccount.get()).build();
    }

    @PUT
    @Path("/{id}")
    @Consumes(MediaType.MULTIPART_FORM_DATA)
    public Response updateAccount(
            @PathParam("id") UUID id,
            @RestForm("account") @PartType(MediaType.APPLICATION_JSON) JsonAccount jsonAccount,
            @RestForm InputStream image) {

        UUID jwtAccountId = UUID.fromString(jwt.getClaim(JwtUtils.ACCOUNT_ID_CLAIM));

        JsonAccount result = accountService.updateAccountById(id, jsonAccount, image);

        return Response.ok(result).build();
    }

    @DELETE
    @Path("/{id}")
    public Response deleteAccount(@PathParam("id") UUID id) {

        UUID jwtAccountId = UUID.fromString(jwt.getClaim(JwtUtils.ACCOUNT_ID_CLAIM));

        accountService.deleteAccountById(id);
        return Response.noContent().build();
    }

    @POST
    @Path("/{accountId}/homes/{homeId}")
    public Response addHomeToAccount(@PathParam("accountId") UUID accountId, @PathParam("homeId") UUID homeId) {

        UUID jwtAccountId = UUID.fromString(jwt.getClaim(JwtUtils.ACCOUNT_ID_CLAIM));

        accountService.addHomeToAccount(accountId, homeId);
        return Response.ok().build();
    }
}
