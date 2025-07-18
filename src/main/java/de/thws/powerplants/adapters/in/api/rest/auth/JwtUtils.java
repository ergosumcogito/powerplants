package de.thws.powerplants.adapters.in.api.rest.auth;

import java.time.Duration;
import java.util.Set;
import java.util.UUID;

import io.smallrye.jwt.build.Jwt;

public class JwtUtils {

    public static final String USER_ROLE = "user";

    public static final String ACCOUNT_ID_CLAIM = "account_id";

    public static String generateToken(UUID accountId) {
        return Jwt.upn(accountId.toString())
                .groups(Set.of(USER_ROLE))
                .claim(ACCOUNT_ID_CLAIM, accountId.toString())
                .expiresIn(Duration.ofHours(8))
                .sign();
    }
}
