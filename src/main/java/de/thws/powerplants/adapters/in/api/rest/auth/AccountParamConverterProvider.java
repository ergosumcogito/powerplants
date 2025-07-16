package de.thws.powerplants.adapters.in.api.rest.auth;

import java.lang.annotation.Annotation;
import java.lang.reflect.Type;
import java.util.UUID;

import io.smallrye.jwt.auth.principal.DefaultJWTCallerPrincipal;
import jakarta.enterprise.context.ApplicationScoped;
import jakarta.inject.Inject;
import jakarta.ws.rs.core.Context;
import jakarta.ws.rs.core.SecurityContext;
import jakarta.ws.rs.ext.ParamConverter;
import jakarta.ws.rs.ext.ParamConverterProvider;
import jakarta.ws.rs.ext.Provider;

import io.quarkus.security.identity.SecurityIdentity;

@Provider
@ApplicationScoped
public class AccountParamConverterProvider implements ParamConverterProvider {

    @Context
    SecurityContext securityContext;

    @Override
    public <T> ParamConverter<T> getConverter(Class<T> rawType, Type genericType, Annotation[] annotations) {
        if (rawType.equals(UUID.class) && hasAuthAnnotation(annotations)) {
            return new ParamConverter<T>() {
                @Override
                public T fromString(String value) {
                    if (securityContext.getUserPrincipal() instanceof DefaultJWTCallerPrincipal jwt) {
                        String accountId = jwt.getSubject();
                        return rawType.cast(UUID.fromString(accountId));
                    }
                    throw new RuntimeException("No valid JWT");
                }

                @Override
                public String toString(T value) {
                    return value.toString();
                }
            };
        }
        return null;
    }

    private boolean hasAuthAnnotation(Annotation[] annotations) {
        for (Annotation annotation : annotations) {
            if (annotation.annotationType().equals(Auth.class)) {
                return true;
            }
        }
        return false;
    }
}
