package de.thws.powerplants.adapters.in.api.rest;

import static io.restassured.RestAssured.given;
import static org.hamcrest.Matchers.*;
import static org.junit.jupiter.api.Assertions.*;

import java.io.ByteArrayInputStream;
import java.io.InputStream;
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
    private JpaAccountRepository accountRepository;

    @Inject
    private JpaHomeRepository homeRepository;

    private String jwtToken;

    private UUID existingAccountId;
    private UUID homeId;

    JsonAccount createTestJsonAccount() {
        JsonAccount jsonAccount = new JsonAccount();
        jsonAccount.setLoginName("test-login-2");
        jsonAccount.setLoginPassword("test-password-2");
        jsonAccount.setPublicName("Test Account-2");
        return jsonAccount;
    }

    InputStream createTestImageInputStream() {
        return new ByteArrayInputStream("fake-image-data".getBytes());
    }

    @BeforeAll
    @Transactional
    void setup() {
        JpaAccount account = new JpaAccount();
        account.setPublicName("Test Account");
        account.setLoginName("test-login-db");
        account.setLoginPassword("pw");
        accountRepository.persist(account);
        existingAccountId = account.getId();

        JpaHome home = new JpaHome();
        home.setPublicName("Test Home");
        homeRepository.persist(home);
        homeId = home.getId();

        jwtToken = JwtUtils.generateToken(existingAccountId);
    }

    @Test
    @Order(1)
    void createAccount() {
        given().multiPart("account", createTestJsonAccount(), "application/json")
                .multiPart("image", "fake.png", createTestImageInputStream())
                .when()
                .post()
                .then()
                .statusCode(201)
                .body("public_name", equalTo("Test Account-2"));
    }

    @Test
    @Order(2)
    void getAccounts() {
        given().auth().oauth2(jwtToken).when().get().then().statusCode(200).body("$", not(empty()));
    }

    @Test
    @Order(3)
    void getAccountById() {
        given().auth()
                .oauth2(jwtToken)
                .pathParam("id", existingAccountId)
                .when()
                .get("/{id}")
                .then()
                .statusCode(200)
                .body("id", equalTo(existingAccountId.toString()))
                .body("public_name", equalTo("Test Account"));
    }

    @Test
    @Order(4)
    void updateAccount() {
        JsonAccount updated = new JsonAccount();
        updated.setLoginName("updated-login");
        updated.setLoginPassword("updated-password");
        updated.setPublicName("Updated Account");

        given().auth()
                .oauth2(jwtToken)
                .multiPart("account", updated, "application/json")
                .multiPart("image", "update.jpg", createTestImageInputStream())
                .pathParam("id", existingAccountId)
                .when()
                .put("/{id}")
                .then()
                .statusCode(200)
                .body("public_name", equalTo("Updated Account"));
    }

    @Test
    @Order(5)
    void addHomeToAccount() {
        given().auth()
                .oauth2(jwtToken)
                .contentType("application/json")
                .pathParam("accountId", existingAccountId)
                .pathParam("homeId", homeId)
                .when()
                .post("/{accountId}/homes/{homeId}")
                .then()
                .statusCode(200);
    }

    @Test
    @Order(6)
    void loginWithValidCredentials() {
        JsonLoginRequest loginRequest = new JsonLoginRequest();
        loginRequest.setLoginName("updated-login");
        loginRequest.setLoginPassword("updated-password");

        given().contentType("application/json")
                .body(loginRequest)
                .when()
                .post("/login")
                .then()
                .statusCode(200)
                .body(not(emptyString()));
    }

    @Test
    @Order(7)
    void loginWithInvalidCredentials() {
        JsonLoginRequest loginRequest = new JsonLoginRequest();
        loginRequest.setLoginName("updated-login");
        loginRequest.setLoginPassword("wrong-password");

        given().contentType("application/json")
                .body(loginRequest)
                .when()
                .post("/login")
                .then()
                .statusCode(401);
    }

    @Test
    @Order(8)
    void deleteAccount() {
        given().auth()
                .oauth2(jwtToken)
                .pathParam("id", existingAccountId)
                .when()
                .delete("/{id}")
                .then()
                .statusCode(204);
    }

    @Test
    @Order(9)
    void getDeletedAccountById() {
        given().auth()
                .oauth2(jwtToken)
                .pathParam("id", existingAccountId)
                .when()
                .get("/{id}")
                .then()
                .statusCode(404);
    }
}
