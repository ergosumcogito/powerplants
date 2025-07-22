package de.thws.powerplants.adapters.in.api.rest;

import static io.restassured.RestAssured.given;
import static org.hamcrest.Matchers.*;
import static org.junit.jupiter.api.Assertions.assertNotNull;

import java.io.*;
import java.util.*;

import de.thws.powerplants.adapters.out.persistence.jpa.repositories.JpaHomeRepository;
import jakarta.inject.Inject;
import jakarta.transaction.Transactional;

import de.thws.powerplants.adapters.in.api.rest.auth.JwtUtils;
import de.thws.powerplants.adapters.in.api.rest.json.JsonPlant;
import de.thws.powerplants.adapters.out.persistence.jpa.entities.JpaAccount;
import de.thws.powerplants.adapters.out.persistence.jpa.entities.JpaGroup;
import de.thws.powerplants.adapters.out.persistence.jpa.entities.JpaHome;
import de.thws.powerplants.adapters.out.persistence.jpa.repositories.JpaAccountRepository;
import de.thws.powerplants.adapters.out.persistence.jpa.repositories.JpaGroupRepository;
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
@TestHTTPEndpoint(PlantResource.class)
public class PlantResourceTest {

    @Inject
    JpaAccountRepository accountRepository;

    @Inject
    JpaGroupRepository groupRepository;
    @Inject
    JpaHomeRepository homeRepository;

    @Inject
    ImageServicePortIn imageService;

    private UUID groupId;
    private UUID homeId;

    private static UUID plantId;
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

        account.setHomes(List.of(home));
        accountRepository.persist(account);

        JpaGroup group = new JpaGroup();
        group.setPublicName("Test Group");
        group.setHome(home);
        groupRepository.persist(group);

        homeId = home.getId();
        groupId = group.getId();
        jwtToken = JwtUtils.generateToken(account.getId());
    }



    @Test
    @Order(1)
    void createPlantWithImage() throws IOException {
        InputStream testImage = new FileInputStream("src/test/resources/profile.png");

        JsonPlant responsePlant = given().auth()
                .oauth2(jwtToken)
                .multiPart("plant", buildTestPlant(), "application/json")
                .multiPart("image", "", testImage)
                .pathParam("group_id", groupId)
                .when()
                .post()
                .then()
                .statusCode(201)
                .body("public_name", equalTo("Test Plant"))
                .body("description", equalTo("A test description"))
                .extract()
                .jsonPath()
                .getObject("", JsonPlant.class);

        assertNotNull(responsePlant);
        assertNotNull(responsePlant.getImageId());

        InputStream imageStream = imageService.getImageById(UUID.fromString(responsePlant.getImageId()));
        assertNotNull(imageStream);
        imageStream.close();

        plantId = responsePlant.getId();
        assertNotNull(plantId);
    }

    @Test
    @Order(2)
    void returnAllPlants() {
        given().auth()
                .oauth2(jwtToken)
                .pathParam("group_id", groupId)
                .when()
                .get()
                .then()
                .statusCode(200)
                .body("$", not(empty()))
                .body("public_name", hasItem("Test Plant"));
    }

    @Test
    @Order(3)
    void returnPlantById() {
        given().auth()
                .oauth2(jwtToken)
                .pathParam("group_id", groupId)
                .pathParam("plantId", plantId)
                .when()
                .get("/{plantId}")
                .then()
                .statusCode(200)
                .body("id", equalTo(plantId.toString()))
                .body("public_name", equalTo("Test Plant"));
    }

    @Test
    @Order(4)
    void updatePlantById() {
        JsonPlant updatedPlant = new JsonPlant();
        updatedPlant.setPublicName("Updated Plant");
        updatedPlant.setScientificName("Updatedus Plantus");
        updatedPlant.setDescription("Updated description");

        InputStream newImage = new ByteArrayInputStream("updated-image-content".getBytes());

        given().auth()
                .oauth2(jwtToken)
                .multiPart("plant", updatedPlant, "application/json")
                .multiPart("image", "updated.jpg", newImage)
                .pathParam("group_id", groupId)
                .pathParam("plantId", plantId)
                .when()
                .put("/{plantId}")
                .then()
                .statusCode(200)
                .body("public_name", equalTo("Updated Plant"))
                .body("description", equalTo("Updated description"));
    }

    @Test
    @Order(5)
    void deletePlantById() {
        given().auth()
                .oauth2(jwtToken)
                .pathParam("group_id", groupId)
                .pathParam("plantId", plantId)
                .when()
                .delete("/{plantId}")
                .then()
                .statusCode(204);
    }

    @Test
    @Order(6)
    void return404ForDeletedPlant() {
        given().auth()
                .oauth2(jwtToken)
                .pathParam("group_id", groupId)
                .pathParam("plantId", plantId)
                .when()
                .get("/{plantId}")
                .then()
                .statusCode(anyOf(is(404), is(401)));
    }

    private JsonPlant buildTestPlant() {
        JsonPlant plant = new JsonPlant();
        plant.setPublicName("Test Plant");
        plant.setScientificName("Testus Plantus");
        plant.setDescription("A test description");
        return plant;
    }
}
