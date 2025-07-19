package de.thws.powerplants.core.services;

import java.util.Optional;
import java.util.UUID;

import de.thws.powerplants.core.domain.Account;

public interface AccountService {

    Account createAccount(Account account);

    Optional<Account> getAccountById(UUID accountId);

    Optional<Account> getAccountByLoginName(String loginName);

    Account updateAccountById(UUID accountId, Account account);

    void deleteAccountById(UUID accountId);

    void addHomeToAccount(UUID accountId, UUID homeId);
}
