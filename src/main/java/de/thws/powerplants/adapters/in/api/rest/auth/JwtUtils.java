package de.thws.powerplants.adapters.in.api.rest.auth;

import io.smallrye.jwt.build.Jwt;

import java.time.Duration;
import java.util.Set;
import java.util.UUID;

public class JwtUtils {

    public static String generateToken(UUID accountId) {
        return Jwt.issuer("powerplants")
                .upn(accountId.toString())
                .groups(Set.of("user"))
                .expiresIn(Duration.ofHours(3))
                .sign();
    }
}
