package de.thws.powerplants.core.services;

import java.io.InputStream;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

import jakarta.enterprise.context.ApplicationScoped;
import jakarta.inject.Inject;
import jakarta.ws.rs.NotAuthorizedException;

import de.thws.powerplants.core.domain.Group;
import de.thws.powerplants.core.domain.Home;
import de.thws.powerplants.core.domain.Plant;
import de.thws.powerplants.core.domain.ImageHolder;
import de.thws.powerplants.core.ports.in.ImageServicePortIn;
import de.thws.powerplants.core.ports.in.PlantServicePortIn;
import de.thws.powerplants.core.ports.out.ImageServicePortOut;

@ApplicationScoped
public class DefaultImageService implements ImageServicePortIn {

    @Inject
    private ImageServicePortOut imageServicePortOut;

    @Inject
    private PlantServicePortIn plantServicePortIn;

    public DefaultImageService() {}

    @Override
    public void createImage(UUID imageId, InputStream inputStream) {
        imageServicePortOut.createImage(imageId, inputStream);
    }

    @Override
    public InputStream getImageByIdWithAuth(UUID jwtAccountId, UUID imageId) {
        Plant plant = plantServicePortIn
                .getPlantByImageId(imageId)
                .orElseThrow(() -> new NotAuthorizedException("Kein Pflanze mit Bild gefunden"));

        boolean accessGranted = Optional.ofNullable(plant.getGroup())
                .map(Group::getHome)
                .map(Home::getAccounts)
                .stream()
                .flatMap(List::stream)
                .anyMatch(account -> account.getId().equals(jwtAccountId));

        if (!accessGranted) {
            throw new NotAuthorizedException("Kein Zugriff auf dieses Bild");
        }

        return imageServicePortOut.getImageById(imageId);
    }

    @Override
    public InputStream getImageById(UUID imageId) {
        return imageServicePortOut.getImageById(imageId);
    }

    @Override
    public void deleteImageById(UUID imageId) {
        imageServicePortOut.deleteImageById(imageId);
    }

    @Override
    public void updateImageInHolder(ImageHolder imageHolder, InputStream image) {
        if (imageHolder == null) {
            throw new NullPointerException("ImageHolder is null");
        }

        String oldImageId = imageHolder.getImageId();
        if (oldImageId != null) {
            deleteImageById(UUID.fromString(oldImageId));
            imageHolder.setImageId(null);
        }

        if (image != null) {
            UUID imageId = UUID.randomUUID();
            createImage(imageId, image);
            imageHolder.setImageId(imageId.toString());
        }
    }
}
