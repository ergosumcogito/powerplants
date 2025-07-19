package de.thws.powerplants.adapters.in.api.rest.service;

import java.io.InputStream;
import java.util.List;
import java.util.Optional;
import java.util.UUID;
import java.util.function.Supplier;

import jakarta.enterprise.context.ApplicationScoped;
import jakarta.inject.Inject;
import jakarta.ws.rs.NotAuthorizedException;

import de.thws.powerplants.adapters.in.api.rest.auth.JwtUtils;
import de.thws.powerplants.adapters.in.api.rest.json.JsonAccount;
import de.thws.powerplants.adapters.in.api.rest.json.JsonMapper;
import de.thws.powerplants.core.domain.Account;
import de.thws.powerplants.core.ports.in.AccountServicePortIn;
import de.thws.powerplants.core.ports.in.ImageServicePortIn;

@ApplicationScoped
public class RestAccountService {

    @Inject
    private AccountServicePortIn accountServicePortIn;

    @Inject
    private ImageServicePortIn imageServicePortIn;

    @Inject
    private JsonMapper jsonMapper;

    public RestAccountService() {}

    public String login(String name, String password) {
        Supplier<NotAuthorizedException> sup = () -> new NotAuthorizedException("invalid username or password");

        Account account = accountServicePortIn.getAccountByLoginName(name).orElseThrow(sup);
        if (!password.equals(account.getLoginPassword())) {
            throw sup.get();
        }

        return JwtUtils.generateToken(account.getId());
    }

    public JsonAccount createAccount(JsonAccount jsonAccount, InputStream image) {

        Account account = jsonMapper.toAccount(jsonAccount);

        imageServicePortIn.updateImageInHolder(account, image);

        Account result = accountServicePortIn.createAccount(account);

        JsonAccount jsonResult = jsonMapper.toJsonAccount(result);
        jsonResult.addLinks();
        return jsonResult;
    }

    public List<JsonAccount> getAccounts(UUID jwtAccountId) {

        List<Account> accounts = accountServicePortIn.getAccounts();

        return accounts.stream()
                .map(jsonMapper::toJsonAccount)
                .peek(JsonAccount::addLinks)
                .toList();
    }

    public Optional<JsonAccount> getAccountById(UUID jwtAccountId, UUID id) {
        if (!jwtAccountId.equals(id)) {
            throw new NotAuthorizedException("Du darfst nur dein eigenes Konto sehen");
        }

        return accountServicePortIn
                .getAccountById(id)
                .map(jsonMapper::toJsonAccount)
                .map(json -> {
                    json.addLinks();
                    return json;
                });
    }


    public JsonAccount updateAccountById(UUID jwtAccountId, UUID id, JsonAccount jsonAccount, InputStream image) {
        if (!jwtAccountId.equals(id)) {
            throw new NotAuthorizedException("Du darfst nur dein eigenes Konto ändern");
        }

        Account account = jsonMapper.toAccount(jsonAccount);
        imageServicePortIn.updateImageInHolder(account, image);
        Account result = accountServicePortIn.updateAccountById(id, account);
        JsonAccount jsonResult = jsonMapper.toJsonAccount(result);
        jsonResult.addLinks();
        return jsonResult;
    }


    public void deleteAccountById(UUID jwtAccountId, UUID id) {
        if (!jwtAccountId.equals(id)) {
            throw new NotAuthorizedException("Du darfst nur dein eigenes Konto löschen");
        }

        accountServicePortIn.deleteAccountById(id);
    }

    public void addHomeToAccount(UUID jwtAccountId, UUID accountId, UUID homeId) {
        if (!jwtAccountId.equals(accountId)) {
            throw new NotAuthorizedException("Nicht erlaubt: darfst nur dir selbst ein Zuhause zuweisen");
        }

        accountServicePortIn.addHomeToAccount(accountId, homeId);
    }


}
