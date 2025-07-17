package de.thws.powerplants.adapters.in.api.rest.auth;

import java.time.Duration;
import java.util.Set;
import java.util.UUID;

import io.smallrye.jwt.build.Jwt;

public class JwtUtils {

    public static final String ACCOUNT_ID_CLAIM = "account_id";

    public static String generateToken(UUID accountId) {
        return Jwt.issuer("powerplants")
                .claim(ACCOUNT_ID_CLAIM, accountId.toString())
                .groups(Set.of("user"))
                .expiresIn(Duration.ofHours(3))
                .signWithSecret("super-super-super-secure-secret-key-32!");
    }
}
