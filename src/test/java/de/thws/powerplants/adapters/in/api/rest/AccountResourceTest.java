package de.thws.powerplants.adapters.in.api.rest;

import static io.restassured.RestAssured.given;
import static org.hamcrest.Matchers.*;
import static org.junit.jupiter.api.Assertions.assertNotNull;

import java.io.ByteArrayInputStream;
import java.io.InputStream;
import java.util.List;
import java.util.UUID;

import jakarta.inject.Inject;
import jakarta.transaction.Transactional;

import de.thws.powerplants.adapters.in.api.rest.auth.JwtUtils;
import de.thws.powerplants.adapters.in.api.rest.json.JsonAccount;
import de.thws.powerplants.adapters.in.api.rest.json.JsonLoginRequest;
import de.thws.powerplants.adapters.out.persistence.jpa.entities.JpaAccount;
import de.thws.powerplants.adapters.out.persistence.jpa.entities.JpaHome;
import de.thws.powerplants.adapters.out.persistence.jpa.repositories.JpaAccountRepository;
import de.thws.powerplants.adapters.out.persistence.jpa.repositories.JpaHomeRepository;
import de.thws.powerplants.test.S3MockTestResource;
import io.quarkus.test.common.QuarkusTestResource;
import io.quarkus.test.common.http.TestHTTPEndpoint;
import io.quarkus.test.junit.QuarkusTest;
import org.junit.jupiter.api.*;

@TestMethodOrder(MethodOrderer.OrderAnnotation.class)
@TestInstance(TestInstance.Lifecycle.PER_CLASS)
@QuarkusTest
@QuarkusTestResource(S3MockTestResource.class)
@TestHTTPEndpoint(AccountResource.class)
public class AccountResourceTest {

    @Inject
    JpaAccountRepository accountRepository;

    @Inject
    JpaHomeRepository homeRepository;

    private UUID accountId;
    private UUID homeId;
    private String jwtToken;

    @BeforeAll
    @Transactional
    void initTestData() {
        UUID rand = UUID.randomUUID();

        JpaHome home = new JpaHome();
        home.setPublicName("Test Home");
        homeRepository.persist(home);
        homeId = home.getId();

        JpaAccount account = new JpaAccount();
        account.setLoginName("login-" + rand);
        account.setLoginPassword("password-" + rand);
        account.setPublicName("user-" + rand);
        account.setHomes(List.of(home));
        accountRepository.persist(account);
        accountId = account.getId();

        jwtToken = JwtUtils.generateToken(accountId);
    }

    JsonAccount buildNewAccount() {
        JsonAccount account = new JsonAccount();
        account.setLoginName("new-login");
        account.setLoginPassword("new-password");
        account.setPublicName("New Account");
        return account;
    }

    InputStream dummyImage() {
        return new ByteArrayInputStream("dummy-image".getBytes());
    }

    @Test
    @Order(1)
    void createAccountWithImage() {
        given()
                .multiPart("account", buildNewAccount(), "application/json")
                .multiPart("image", "account.png", dummyImage())
                .when()
                .post()
                .then()
                .statusCode(201)
                .body("public_name", equalTo("New Account"));
    }

    @Test
    @Order(2)
    void getAccountById() {
        given()
                .auth().oauth2(jwtToken)
                .pathParam("id", accountId)
                .when()
                .get("/{id}")
                .then()
                .statusCode(200)
                .body("id", equalTo(accountId.toString()))
                .body("public_name", startsWith("user-"));
    }

    @Test
    @Order(3)
    void updateAccount() {
        JsonAccount updated = new JsonAccount();
        updated.setLoginName("updated-login");
        updated.setLoginPassword("updated-password");
        updated.setPublicName("Updated User");

        given()
                .auth().oauth2(jwtToken)
                .multiPart("account", updated, "application/json")
                .multiPart("image", "update.jpg", dummyImage())
                .pathParam("id", accountId)
                .when()
                .put("/{id}")
                .then()
                .statusCode(200)
                .body("public_name", equalTo("Updated User"));
    }

    @Test
    @Order(4)
    void addHomeToAccount() {
        given()
                .auth().oauth2(jwtToken)
                .pathParam("accountId", accountId)
                .pathParam("homeId", homeId)
                .body("") // просто явно говорим: "нет тела"
                .when()
                .post("/{accountId}/homes/{homeId}")
                .then()
                .statusCode(200);

    }

    @Test
    @Order(5)
    void loginWithValidCredentials() {
        JsonLoginRequest login = new JsonLoginRequest();
        login.setLoginName("updated-login");
        login.setLoginPassword("updated-password");

        given()
                .contentType("application/json")
                .body(login)
                .when()
                .post("/login")
                .then()
                .statusCode(200)
                .body(not(emptyString()));
    }

    @Test
    @Order(6)
    void loginWithInvalidCredentials() {
        JsonLoginRequest login = new JsonLoginRequest();
        login.setLoginName("updated-login");
        login.setLoginPassword("wrong-password");

        given()
                .contentType("application/json")
                .body(login)
                .when()
                .post("/login")
                .then()
                .statusCode(401);
    }

    @Test
    @Order(7)
    void deleteAccount() {
        given()
                .auth().oauth2(jwtToken)
                .pathParam("id", accountId)
                .when()
                .delete("/{id}")
                .then()
                .statusCode(204);
    }

    @Test
    @Order(8)
    void getDeletedAccountById() {
        given()
                .auth().oauth2(jwtToken)
                .pathParam("id", accountId)
                .when()
                .get("/{id}")
                .then()
                .statusCode(404);
    }
}
