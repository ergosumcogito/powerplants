package de.thws.powerplants.adapters.in.api.rest.service;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

import jakarta.enterprise.context.ApplicationScoped;
import jakarta.inject.Inject;

import de.thws.powerplants.adapters.in.api.rest.json.JsonHome;
import de.thws.powerplants.adapters.in.api.rest.json.JsonMapper;
import de.thws.powerplants.core.domain.Home;
import de.thws.powerplants.core.ports.in.AccountServicePortIn;
import de.thws.powerplants.core.ports.in.HomeServicePortIn;

@ApplicationScoped
public class RestHomeService {

    @Inject
    private HomeServicePortIn homeServicePortIn;

    @Inject
    private JsonMapper jsonMapper;

    @Inject
    private AccountServicePortIn accountServicePortIn;

    public RestHomeService() {}

    public JsonHome createHome(UUID jwtAccountId, JsonHome jsonHome) {
        Home home = jsonMapper.toHome(jsonHome);
        Home createdHome = homeServicePortIn.createHome(home);
        accountServicePortIn.addHomeToAccount(jwtAccountId, createdHome.getId());

        JsonHome result = jsonMapper.toJsonHome(createdHome);
        result.addLinks();

        return result;
    }

    public List<JsonHome> getHomes(UUID jwtAccountId) {

        List<Home> homes = homeServicePortIn.getHomes();

        return homes.stream()
                .map(jsonMapper::toJsonHome)
                .peek(JsonHome::addLinks)
                .toList();
    }

    public List<JsonHome> getHomesForAccount(UUID jwtAccountId) {
        return homeServicePortIn.getHomesForAccount(jwtAccountId).stream()
                .map(jsonMapper::toJsonHome)
                .peek(JsonHome::addLinks)
                .toList();
    }

    public Optional<JsonHome> getHomeById(UUID jwtAccountId, UUID homeId) {

        return homeServicePortIn.getHomeById(homeId).map(jsonMapper::toJsonHome).map(home -> {
            home.addLinks();
            return home;
        });
    }

    public JsonHome updateHomeById(UUID jwtAccountId, UUID homeId, JsonHome jsonHome) {
        Home home = jsonMapper.toHome(jsonHome);

        Home updatedHome = homeServicePortIn.updateHomeById(homeId, home);
        JsonHome result = jsonMapper.toJsonHome(updatedHome);
        result.addLinks();

        return result;
    }

    public void deleteHomeById(UUID jwtAccountId, UUID homeId) {
        homeServicePortIn.deleteHomeById(homeId);
    }
}
