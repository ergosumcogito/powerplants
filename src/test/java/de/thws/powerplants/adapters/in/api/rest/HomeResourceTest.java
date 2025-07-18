package de.thws.powerplants.adapters.in.api.rest;

import static io.restassured.RestAssured.given;
import static org.hamcrest.Matchers.*;
import static org.junit.jupiter.api.Assertions.assertNotNull;

import java.util.UUID;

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
    private JpaAccountRepository accountRepository;

    JsonHome createTestJsonHome() {
        JsonHome home = new JsonHome();
        home.setPublicName("Test Home");
        home.setDescription("Description for test home");
        return home;
    }

    private static UUID createdHomeId;

    private String jwtToken;

    @BeforeAll
    @Transactional
    void createAccountAndJwt() {

        UUID tempId = UUID.randomUUID();

        JpaAccount jpaAccount = new JpaAccount();
        jpaAccount.setLoginName("test-login-name " + tempId);
        jpaAccount.setLoginPassword("test-login-password " + tempId);
        jpaAccount.setPublicName("test-public-name " + tempId);

        accountRepository.persist(jpaAccount);

        jwtToken = JwtUtils.generateToken(jpaAccount.getId());
    }

    @Test
    @Order(1)
    void createHome() {
        createdHomeId = given().auth()
                .oauth2(jwtToken)
                .contentType("application/json")
                .body(createTestJsonHome())
                .when()
                .post()
                .then()
                .statusCode(201)
                .body("public_name", equalTo("Test Home"))
                .body("description", equalTo("Description for test home"))
                .extract()
                .jsonPath()
                .getObject("id", UUID.class);

        assertNotNull(createdHomeId);
    }

    @Test
    @Order(2)
    void getHomes() {
        given().auth().oauth2(jwtToken).when().get().then().statusCode(200).body("$", not(empty()));
    }

    @Test
    @Order(3)
    void getHomeById() {
        given().auth()
                .oauth2(jwtToken)
                .pathParam("id", createdHomeId)
                .when()
                .get("/{id}")
                .then()
                .statusCode(200)
                .body("id", equalTo(createdHomeId.toString()))
                .body("public_name", equalTo("Test Home"));
    }

    @Test
    @Order(4)
    void updateHome() {
        JsonHome updatedHome = new JsonHome();
        updatedHome.setPublicName("Updated Home");
        updatedHome.setDescription("Updated description");

        given().auth()
                .oauth2(jwtToken)
                .contentType("application/json")
                .pathParam("id", createdHomeId)
                .body(updatedHome)
                .when()
                .put("/{id}")
                .then()
                .statusCode(200)
                .body("public_name", equalTo("Updated Home"))
                .body("description", equalTo("Updated description"));
    }

    @Test
    @Order(5)
    void deleteHome() {
        given().auth()
                .oauth2(jwtToken)
                .pathParam("id", createdHomeId)
                .when()
                .delete("/{id}")
                .then()
                .statusCode(204);
    }

    @Test
    @Order(6)
    void getHomeByIdAfterDelete() {
        given().auth()
                .oauth2(jwtToken)
                .pathParam("id", createdHomeId)
                .when()
                .get("/{id}")
                .then()
                .statusCode(404);
    }
}
