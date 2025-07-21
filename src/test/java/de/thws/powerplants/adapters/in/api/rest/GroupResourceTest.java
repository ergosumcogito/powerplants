package de.thws.powerplants.adapters.in.api.rest;

import static io.restassured.RestAssured.given;
import static org.hamcrest.Matchers.*;
import static org.junit.jupiter.api.Assertions.assertNotNull;

import java.io.*;
import java.util.*;

import jakarta.inject.Inject;
import jakarta.transaction.Transactional;

import de.thws.powerplants.adapters.in.api.rest.auth.JwtUtils;
import de.thws.powerplants.adapters.in.api.rest.json.JsonGroup;
import de.thws.powerplants.adapters.out.persistence.jpa.entities.JpaAccount;
import de.thws.powerplants.adapters.out.persistence.jpa.entities.JpaHome;
import de.thws.powerplants.adapters.out.persistence.jpa.repositories.JpaAccountRepository;
import de.thws.powerplants.adapters.out.persistence.jpa.repositories.JpaHomeRepository;
import de.thws.powerplants.core.ports.in.ImageServicePortIn;
import de.thws.powerplants.test.S3MockTestResource;
import io.quarkus.test.common.QuarkusTestResource;
import io.quarkus.test.common.http.TestHTTPEndpoint;
import io.quarkus.test.junit.QuarkusTest;
import org.junit.jupiter.api.*;

@TestMethodOrder(MethodOrderer.OrderAnnotation.class)
@TestInstance(TestInstance.Lifecycle.PER_CLASS)
@QuarkusTest
@QuarkusTestResource(S3MockTestResource.class)
@TestHTTPEndpoint(GroupResource.class)
public class GroupResourceTest {

    @Inject
    JpaAccountRepository accountRepository;

    @Inject
    JpaHomeRepository homeRepository;

    @Inject
    ImageServicePortIn imageService;

    private UUID homeId;
    private static UUID groupId;
    private String jwtToken;

    @BeforeAll
    @Transactional
    void initTestData() {
        UUID randomId = UUID.randomUUID();

        JpaAccount account = new JpaAccount();
        account.setLoginName("login-" + randomId);
        account.setLoginPassword("password-" + randomId);
        account.setPublicName("user-" + randomId);

        JpaHome home = new JpaHome();
        home.setPublicName("Test Home");

        homeRepository.persist(home);
        homeId = home.getId();

        account.setHomes(List.of(home));
        accountRepository.persist(account);

        jwtToken = JwtUtils.generateToken(account.getId());
    }

    @Test
    @Order(1)
    void createGroupWithImage() throws IOException {
        InputStream testImage = new FileInputStream("src/test/resources/profile.png");

        JsonGroup responseGroup = given().auth()
                .oauth2(jwtToken)
                .multiPart("group", buildTestGroup(), "application/json")
                .multiPart("image", "", testImage)
                .pathParam("home_id", homeId)
                .when()
                .post()
                .then()
                .statusCode(201)
                .body("public_name", equalTo("Test Group"))
                .body("description", equalTo("Test description"))
                .extract()
                .jsonPath()
                .getObject("", JsonGroup.class);

        assertNotNull(responseGroup);
        assertNotNull(responseGroup.getImageId());

        InputStream imageStream = imageService.getImageById(UUID.fromString(responseGroup.getImageId()));
        assertNotNull(imageStream);
        imageStream.close();

        groupId = responseGroup.getId();
        assertNotNull(groupId);
    }

    @Test
    @Order(2)
    void returnAllGroups() {
        given().auth()
                .oauth2(jwtToken)
                .pathParam("home_id", homeId)
                .when()
                .get()
                .then()
                .statusCode(200)
                .body("$", not(empty()))
                .body("public_name", hasItem("Test Group"));
    }

    @Test
    @Order(3)
    void returnGroupById() {
        given().auth()
                .oauth2(jwtToken)
                .pathParam("home_id", homeId)
                .pathParam("groupId", groupId)
                .when()
                .get("/{groupId}")
                .then()
                .statusCode(200)
                .body("id", equalTo(groupId.toString()))
                .body("public_name", equalTo("Test Group"));
    }

    @Test
    @Order(4)
    void updateGroupById() {
        JsonGroup updatedGroup = new JsonGroup();
        updatedGroup.setPublicName("Updated Group");
        updatedGroup.setDescription("Updated description");

        InputStream newImage = new ByteArrayInputStream("updated-image-content".getBytes());

        given().auth()
                .oauth2(jwtToken)
                .multiPart("group", updatedGroup, "application/json")
                .multiPart("image", "updated.jpg", newImage)
                .pathParam("home_id", homeId)
                .pathParam("groupId", groupId)
                .when()
                .put("/{groupId}")
                .then()
                .statusCode(200)
                .body("public_name", equalTo("Updated Group"))
                .body("description", equalTo("Updated description"));
    }

    @Test
    @Order(5)
    void deleteGroupById() {
        given().auth()
                .oauth2(jwtToken)
                .pathParam("home_id", homeId)
                .pathParam("groupId", groupId)
                .when()
                .delete("/{groupId}")
                .then()
                .statusCode(204);
    }

    @Test
    @Order(6)
    void return404ForDeletedGroup() {
        given().auth()
                .oauth2(jwtToken)
                .pathParam("home_id", homeId)
                .pathParam("groupId", groupId)
                .when()
                .get("/{groupId}")
                .then()
                .statusCode(anyOf(is(404), is(401)));
    }

    private JsonGroup buildTestGroup() {
        JsonGroup group = new JsonGroup();
        group.setPublicName("Test Group");
        group.setDescription("Test description");
        return group;
    }
}
