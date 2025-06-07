package de.thws.powerplants.adapters.in.api.rest;

import static io.restassured.RestAssured.given;
import static org.hamcrest.Matchers.*;
import static org.junit.jupiter.api.Assertions.assertNotNull;

import java.util.UUID;

import jakarta.inject.Inject;
import jakarta.transaction.Transactional;

import de.thws.powerplants.adapters.in.api.rest.json.*;
import de.thws.powerplants.adapters.out.persistence.jpa.entities.*;
import de.thws.powerplants.adapters.out.persistence.jpa.repositories.*;
import de.thws.powerplants.test.S3MockTestResource;
import io.quarkus.test.common.QuarkusTestResource;
import io.quarkus.test.common.http.TestHTTPEndpoint;
import io.quarkus.test.junit.QuarkusTest;
import io.restassured.response.Response;
import org.junit.jupiter.api.*;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

@TestMethodOrder(MethodOrderer.OrderAnnotation.class)
@TestInstance(TestInstance.Lifecycle.PER_CLASS)
@QuarkusTest
@QuarkusTestResource(S3MockTestResource.class)
@TestHTTPEndpoint(PlantCareRuleResource.class)
class PlantCareRuleResourceTest {

    private static final Logger log = LoggerFactory.getLogger(PlantCareRuleResourceTest.class);

    @Inject
    private JpaAccountRepository accountRepository;

    @Inject
    private JpaHomeRepository homeRepository;

    @Inject
    private JpaGroupRepository groupRepository;

    @Inject
    private JpaPlantRepository plantRepository;

    private UUID plantId;
    private UUID createdRuleId;
    private UUID existingAccountId;

    @BeforeAll
    @Transactional
    void setup() {
        JpaHome home = new JpaHome();
        home.setPublicName("Test Home");
        homeRepository.persist(home);

        JpaGroup group = new JpaGroup();
        group.setPublicName("Test Group");
        group.setHome(home);
        groupRepository.persist(group);

        JpaPlant plant = new JpaPlant();
        plant.setPublicName("Test Plant");
        plant.setScientificName("Testus Plantus");
        plant.setGroup(group);
        plantRepository.persist(plant);

        plantId = plant.getId();

        JpaAccount account = new JpaAccount();
        account.setPublicName("Test Account");
        account.setLoginName("testuser");
        account.setLoginPassword("test123");
        accountRepository.persist(account);
        existingAccountId = account.getId();
    }

    @Transactional
    UUID createNewPlant() {
        JpaHome home = new JpaHome();
        home.setPublicName("Temp Home");
        homeRepository.persist(home);

        JpaGroup group = new JpaGroup();
        group.setPublicName("Temp Group");
        group.setHome(home);
        groupRepository.persist(group);

        JpaPlant plant = new JpaPlant();
        plant.setPublicName("Temp Plant");
        plant.setScientificName("Plantus Temporarius");
        plant.setGroup(group);
        plantRepository.persist(plant);

        return plant.getId();
    }

    JsonPlantCareRule createTestRule() {
        JsonWaterPlantCareRule rule = new JsonWaterPlantCareRule();
        rule.setPublicName("Test Rule");
        rule.setEnabled(true);
        rule.setAmount(200L);
        rule.setCron("0 0 * * *");
        rule.setInstructions("Water the plant daily");
        return rule;
    }

    @Test
    @Order(1)
    void createRule() {
        JsonPlantCareRule rule = createTestRule();

        createdRuleId = given().contentType("application/json")
                .body(rule)
                .pathParam("plantId", plantId)
                .when()
                .post()
                .then()
                .statusCode(201)
                .body("public_name", equalTo("Test Rule"))
                .body("cron", equalTo("0 0 * * *"))
                .extract()
                .jsonPath()
                .getUUID("id");

        assertNotNull(createdRuleId);
    }

    @Test
    @Order(2)
    void getAllRules() {
        given().pathParam("plantId", plantId)
                .when()
                .get()
                .then()
                .statusCode(200)
                .body("$", not(empty()));
    }

    @Test
    @Order(3)
    void getRuleById() {
        given().pathParam("plantId", plantId)
                .pathParam("ruleId", createdRuleId)
                .when()
                .get("/{ruleId}")
                .then()
                .statusCode(200)
                .body("id", equalTo(createdRuleId.toString()))
                .body("public_name", equalTo("Test Rule"));
    }

    @Test
    @Order(4)
    void updateRuleById() {
        JsonWaterPlantCareRule updated = new JsonWaterPlantCareRule();
        updated.setPublicName("Updated Rule");
        updated.setEnabled(false);
        updated.setAmount(150L);
        updated.setCron("0 12 * * *");
        updated.setInstructions("Updated instructions");

        given().contentType("application/json")
                .body(updated)
                .pathParam("plantId", plantId)
                .pathParam("ruleId", createdRuleId)
                .when()
                .put("/{ruleId}")
                .then()
                .statusCode(200)
                .body("public_name", equalTo("Updated Rule"))
                .body("enabled", equalTo(false))
                .body("amount", equalTo(150));
    }

    @Test
    @Order(5)
    void disableRuleForAccount() {
        given().contentType("application/json")
                .pathParam("plantId", plantId)
                .pathParam("ruleId", createdRuleId)
                .pathParam("accountId", existingAccountId)
                .when()
                .post("/{ruleId}/disabled/{accountId}")
                .then()
                .statusCode(200);
    }

    @Test
    @Order(6)
    void deleteRule() {
        Response response = given().pathParam("plantId", plantId)
                .pathParam("ruleId", createdRuleId)
                .when()
                .delete("/{ruleId}")
                .then()
                .extract()
                .response();

        log.info(response.prettyPrint());
        log.info("Created Rule ID: {}", createdRuleId);
        log.info("Deleting rule: {}", createdRuleId);
    }

    @Test
    @Order(7)
    void getDeletedRule_shouldReturn404() {
        given().pathParam("plantId", plantId)
                .pathParam("ruleId", createdRuleId)
                .when()
                .get("/{ruleId}")
                .then()
                .statusCode(404);
    }

    @Test
    @Order(8)
    void createSunlightRule() {
        UUID newPlantId = createNewPlant();
        JsonSunlightPlantCareRule rule = new JsonSunlightPlantCareRule();
        rule.setPublicName("Sunlight Rule");
        rule.setEnabled(true);
        rule.setCron("0 9 * * *");
        rule.setInstructions("Place plant in sunlight for 3 hours");
        rule.setDuration(180L);

        given().contentType("application/json")
                .body(rule)
                .pathParam("plantId", newPlantId)
                .when()
                .post()
                .then()
                .statusCode(201)
                .body("public_name", equalTo("Sunlight Rule"))
                .body("duration", equalTo(180));
    }

    @Test
    @Order(9)
    void createPruningRule() {
        UUID newPlantId = createNewPlant();
        JsonPruningPlantCareRule rule = new JsonPruningPlantCareRule();
        rule.setPublicName("Pruning Rule");
        rule.setEnabled(true);
        rule.setCron("0 7 * * 1");
        rule.setInstructions("Prune weekly");
        rule.setAmount(JsonPruningPlantCareRule.Amount.MORE);

        given().contentType("application/json")
                .body(rule)
                .pathParam("plantId", newPlantId)
                .when()
                .post()
                .then()
                .statusCode(201)
                .body("public_name", equalTo("Pruning Rule"))
                .body("amount", equalTo("MORE"));
    }

    @Test
    @Order(10)
    void createCustomRule() {
        UUID newPlantId = createNewPlant();
        JsonCustomPlantCareRule rule = new JsonCustomPlantCareRule();
        rule.setPublicName("Custom Rule");
        rule.setEnabled(true);
        rule.setCron("0 15 * * *");
        rule.setInstructions("Follow custom steps");
        rule.setCustomInstructions("1. Do this. 2. Do that.");

        given().contentType("application/json")
                .body(rule)
                .pathParam("plantId", newPlantId)
                .when()
                .post()
                .then()
                .statusCode(201)
                .body("public_name", equalTo("Custom Rule"))
                .body("custom_instructions", equalTo("1. Do this. 2. Do that."));
    }
}
