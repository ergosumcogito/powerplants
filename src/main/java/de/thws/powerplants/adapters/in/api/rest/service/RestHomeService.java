package de.thws.powerplants.adapters.in.api.rest.service;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

import jakarta.enterprise.context.ApplicationScoped;
import jakarta.inject.Inject;
import jakarta.ws.rs.NotAuthorizedException;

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
        List<Home> homes = homeServicePortIn.getHomesForAccount(jwtAccountId);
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
        Optional<Home> home = homeServicePortIn.getHomeById(homeId);
        if (home.isEmpty() || home.get().getAccounts().stream().noneMatch(a -> a.getId().equals(jwtAccountId))) {
            throw new NotAuthorizedException("Nicht dein Home");
        }
        return home.map(jsonMapper::toJsonHome).map(json -> {
            json.addLinks();
            return json;
        });
    }

    public JsonHome updateHomeById(UUID jwtAccountId, UUID homeId, JsonHome jsonHome) {
        Optional<Home> existing = homeServicePortIn.getHomeById(homeId);
        if (existing.isEmpty() || existing.get().getAccounts().stream().noneMatch(a -> a.getId().equals(jwtAccountId))) {
            throw new NotAuthorizedException("Nicht dein Home");
        }

        Home updated = homeServicePortIn.updateHomeById(homeId, jsonMapper.toHome(jsonHome));
        JsonHome result = jsonMapper.toJsonHome(updated);
        result.addLinks();
        return result;
    }

    public void deleteHomeById(UUID jwtAccountId, UUID homeId) {
        Optional<Home> existing = homeServicePortIn.getHomeById(homeId);
        if (existing.isEmpty() || existing.get().getAccounts().stream().noneMatch(a -> a.getId().equals(jwtAccountId))) {
            throw new NotAuthorizedException("Nicht dein Home");
        }

        homeServicePortIn.deleteHomeById(homeId);
    }
}
