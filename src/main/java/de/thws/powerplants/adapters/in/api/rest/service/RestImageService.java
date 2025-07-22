package de.thws.powerplants.adapters.in.api.rest.service;

import java.io.InputStream;
import java.util.UUID;

import jakarta.enterprise.context.ApplicationScoped;
import jakarta.inject.Inject;

import de.thws.powerplants.core.ports.in.ImageServicePortIn;

@ApplicationScoped
public class RestImageService {

    @Inject
    private ImageServicePortIn imageServicePortIn;

    public RestImageService() {}

    public void createImage(UUID jwtAccountId, UUID imageId, InputStream inputStream) {
        imageServicePortIn.createImage(imageId, inputStream);
    }

    public InputStream getImageByIdWithAuth(UUID jwtAccountId, UUID imageId) {
        return imageServicePortIn.getImageByIdWithAuth(jwtAccountId, imageId);
    }

}
