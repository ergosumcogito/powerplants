package de.thws.powerplants.adapters.in.api.rest.auth;

import java.lang.annotation.Annotation;
import java.lang.reflect.Type;

import jakarta.enterprise.context.ApplicationScoped;
import jakarta.inject.Inject;
import jakarta.ws.rs.ext.ParamConverter;
import jakarta.ws.rs.ext.ParamConverterProvider;
import jakarta.ws.rs.ext.Provider;

import io.quarkus.security.identity.SecurityIdentity;

@Provider
@ApplicationScoped
public class AccountParamConverterProvider implements ParamConverterProvider {

    /*@Inject
    private SecurityIdentity securityIdentity;*/

    public AccountParamConverterProvider() {}

    @Override
    public <T> ParamConverter<T> getConverter(Class<T> rawType, Type genericType, Annotation[] annotations) {

        // todo mit @Auth
        return null;
    }
}
