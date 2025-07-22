package de.thws.powerplants.adapters.in.api.rest;

import static io.restassured.RestAssured.given;
import static org.hamcrest.Matchers.*;
import static org.junit.jupiter.api.Assertions.assertNotNull;

import java.util.*;

import jakarta.inject.Inject;
import jakarta.transaction.Transactional;

import de.thws.powerplants.adapters.in.api.rest.auth.JwtUtils;
import de.thws.powerplants.adapters.in.api.rest.json.JsonHome;
import de.thws.powerplants.adapters.out.persistence.jpa.entities.JpaAccount;
import de.thws.powerplants.adapters.out.persistence.jpa.repositories.JpaAccountRepository;
import de.thws.powerplants.test.S3MockTestResource;
import io.quarkus.test.common.QuarkusTestResource;
import io.quarkus.test.common.http.TestHTTPEndpoint;
import io.quarkus.test.junit.QuarkusTest;
import org.junit.jupiter.api.*;

@TestMethodOrder(MethodOrderer.OrderAnnotation.class)
@TestInstance(TestInstance.Lifecycle.PER_CLASS)
@QuarkusTest
@QuarkusTestResource(S3MockTestResource.class)
@TestHTTPEndpoint(HomeResource.class)
public class HomeResourceTest {

    @Inject
    JpaAccountRepository accountRepository;

    private String jwtToken;
    private static UUID homeId;

    @BeforeAll
    @Transactional
    void initTestData() {
        UUID randomId = UUID.randomUUID();

        JpaAccount account = new JpaAccount();
        account.setLoginName("login-" + randomId);
        account.setLoginPassword("password-" + randomId);
        account.setPublicName("user-" + randomId);

        accountRepository.persist(account);
        jwtToken = JwtUtils.generateToken(account.getId());
    }

    @Test
    @Order(1)
    void createHome() {
        JsonHome newHome = buildTestHome();

        homeId = given().auth()
                .oauth2(jwtToken)
                .contentType("application/json")
                .body(newHome)
                .when()
                .post()
                .then()
                .statusCode(201)
                .body("public_name", equalTo("Test Home"))
                .body("description", equalTo("Description for test home"))
                .extract()
                .jsonPath()
                .getObject("id", UUID.class);

        assertNotNull(homeId);
    }

    @Test
    @Order(2)
    void returnHomeById() {
        given().auth()
                .oauth2(jwtToken)
                .pathParam("id", homeId)
                .when()
                .get("/{id}")
                .then()
                .statusCode(200)
                .body("id", equalTo(homeId.toString()))
                .body("public_name", equalTo("Test Home"));
    }

    @Test
    @Order(3)
    void updateHomeById() {
        JsonHome updatedHome = new JsonHome();
        updatedHome.setPublicName("Updated Home");
        updatedHome.setDescription("Updated description");

        given().auth()
                .oauth2(jwtToken)
                .contentType("application/json")
                .pathParam("id", homeId)
                .body(updatedHome)
                .when()
                .put("/{id}")
                .then()
                .statusCode(200)
                .body("public_name", equalTo("Updated Home"))
                .body("description", equalTo("Updated description"));
    }

    @Test
    @Order(4)
    void deleteHomeById() {
        given().auth()
                .oauth2(jwtToken)
                .pathParam("id", homeId)
                .when()
                .delete("/{id}")
                .then()
                .statusCode(204);
    }

    @Test
    @Order(5)
    void return404AfterDeletingHome() {
        given().auth()
                .oauth2(jwtToken)
                .pathParam("id", homeId)
                .when()
                .get("/{id}")
                .then()
                .statusCode(anyOf(is(404), is(401)));
    }

    private JsonHome buildTestHome() {
        JsonHome home = new JsonHome();
        home.setPublicName("Test Home");
        home.setDescription("Description for test home");
        return home;
    }
}
