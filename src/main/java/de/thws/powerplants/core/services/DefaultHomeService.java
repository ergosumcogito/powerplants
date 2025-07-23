package de.thws.powerplants.core.services;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

import jakarta.enterprise.context.ApplicationScoped;
import jakarta.inject.Inject;

import de.thws.powerplants.core.domain.Home;
import de.thws.powerplants.core.ports.in.HomeServicePortIn;
import de.thws.powerplants.core.ports.out.HomeServicePortOut;

@ApplicationScoped
public class DefaultHomeService implements HomeServicePortIn {

    @Inject
    private HomeServicePortOut homeServicePortOut;

    public DefaultHomeService() {}

    @Override
    public Home createHome(Home home) {
        return homeServicePortOut.createHome(home);
    }

    @Override
    public Optional<Home> getHomeById(UUID homeId) {
        return homeServicePortOut.getHomeById(homeId);
    }

    @Override
    public Optional<Home> getHomeByIdForAccount(UUID homeId, UUID accountId) {
        return homeServicePortOut.getHomeByIdForAccount(homeId, accountId);
    }

    @Override
    public Home updateHomeById(UUID homeId, Home home) {
        return homeServicePortOut.updateHomeById(homeId, home);
    }

    @Override
    public void deleteHomeById(UUID homeId) {
        homeServicePortOut.deleteHomeById(homeId);
    }

    @Override
    public List<Home> getHomesForAccount(UUID accountId) {
        return homeServicePortOut.getHomesForAccount(accountId);
    }
}
