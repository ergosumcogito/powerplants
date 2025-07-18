package de.thws.powerplants.adapters.in.api.rest;

import static io.restassured.RestAssured.given;
import static org.hamcrest.Matchers.*;
import static org.junit.jupiter.api.Assertions.assertNotNull;

import java.util.UUID;

import jakarta.inject.Inject;
import jakarta.transaction.Transactional;

import de.thws.powerplants.adapters.in.api.rest.auth.JwtUtils;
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
public class PlantCareRuleResourceTest {

    private static final Logger log = LoggerFactory.getLogger(PlantCareRuleResourceTest.class);

    @Inject
    private JpaAccountRepository accountRepository;

    @Inject
    private JpaHomeRepository homeRepository;

    @Inject
    private JpaGroupRepository groupRepository;

    @Inject
    private JpaPlantRepository plantRepository;

    private String jwtToken;

    private UUID plantId;
    private UUID createdRuleId;
    private UUID existingAccountId;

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

        createdRuleId = given().auth()
                .oauth2(jwtToken)
                .contentType("application/json")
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
        given().auth()
                .oauth2(jwtToken)
                .pathParam("plantId", plantId)
                .when()
                .get()
                .then()
                .statusCode(200)
                .body("$", not(empty()));
    }

    @Test
    @Order(3)
    void getRuleById() {
        given().auth()
                .oauth2(jwtToken)
                .pathParam("plantId", plantId)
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

        given().auth()
                .oauth2(jwtToken)
                .contentType("application/json")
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
        given().auth()
                .oauth2(jwtToken)
                .contentType("application/json")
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
        Response response = given().auth()
                .oauth2(jwtToken)
                .pathParam("plantId", plantId)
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
        given().auth()
                .oauth2(jwtToken)
                .pathParam("plantId", plantId)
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

        given().auth()
                .oauth2(jwtToken)
                .contentType("application/json")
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

        given().auth()
                .oauth2(jwtToken)
                .contentType("application/json")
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

        given().auth()
                .oauth2(jwtToken)
                .contentType("application/json")
                .body(rule)
                .pathParam("plantId", newPlantId)
                .when()
                .post()
                .then()
                .statusCode(201)
                .body("public_name", equalTo("Custom Rule"))
                .body("custom_instructions", equalTo("1. Do this. 2. Do that."));
    }

    @Test
    @Order(11)
    void fullCrudForSunlightRule() {
        UUID sunlightRuleId;

        UUID newPlantId = createNewPlant();

        JsonSunlightPlantCareRule rule = new JsonSunlightPlantCareRule();
        rule.setPublicName("Sunlight Rule");
        rule.setEnabled(true);
        rule.setCron("0 9 * * *");
        rule.setInstructions("Place in sunlight");
        rule.setDuration(180L);

        // Create
        sunlightRuleId = given().auth()
                .oauth2(jwtToken)
                .contentType("application/json")
                .body(rule)
                .pathParam("plantId", newPlantId)
                .when()
                .post()
                .then()
                .statusCode(201)
                .body("duration", equalTo(180))
                .extract()
                .jsonPath()
                .getUUID("id");

        // Read by ID
        given().auth()
                .oauth2(jwtToken)
                .pathParam("plantId", newPlantId)
                .pathParam("ruleId", sunlightRuleId)
                .when()
                .get("/{ruleId}")
                .then()
                .statusCode(200)
                .body("public_name", equalTo("Sunlight Rule"));

        // Update
        rule.setDuration(300L);
        rule.setInstructions("Updated Sunlight Instruction");
        rule.setPublicName("Updated Sun");

        given().auth()
                .oauth2(jwtToken)
                .contentType("application/json")
                .body(rule)
                .pathParam("plantId", newPlantId)
                .pathParam("ruleId", sunlightRuleId)
                .when()
                .put("/{ruleId}")
                .then()
                .statusCode(200)
                .body("duration", equalTo(300))
                .body("instructions", equalTo("Updated Sunlight Instruction"));

        // Delete
        given().auth()
                .oauth2(jwtToken)
                .pathParam("plantId", newPlantId)
                .pathParam("ruleId", sunlightRuleId)
                .when()
                .delete("/{ruleId}")
                .then()
                .statusCode(204);

        // 404 on deleted
        given().auth()
                .oauth2(jwtToken)
                .pathParam("plantId", newPlantId)
                .pathParam("ruleId", sunlightRuleId)
                .when()
                .get("/{ruleId}")
                .then()
                .statusCode(404);
    }

    @Test
    @Order(12)
    void fullCrudForWaterRule() {
        UUID newPlantId = createNewPlant();
        JsonWaterPlantCareRule rule = new JsonWaterPlantCareRule();
        rule.setPublicName("Water Rule");
        rule.setEnabled(true);
        rule.setAmount(250L);
        rule.setCron("0 6 * * *");
        rule.setInstructions("Water in the morning");

        UUID id = given().auth()
                .oauth2(jwtToken)
                .contentType("application/json")
                .body(rule)
                .pathParam("plantId", newPlantId)
                .when()
                .post()
                .then()
                .statusCode(201)
                .extract()
                .jsonPath()
                .getUUID("id");

        given().auth()
                .oauth2(jwtToken)
                .pathParam("plantId", newPlantId)
                .pathParam("ruleId", id)
                .when()
                .get("/{ruleId}")
                .then()
                .statusCode(200);

        rule.setAmount(300L);
        rule.setInstructions("Updated water rule");

        given().auth()
                .oauth2(jwtToken)
                .contentType("application/json")
                .body(rule)
                .pathParam("plantId", newPlantId)
                .pathParam("ruleId", id)
                .when()
                .put("/{ruleId}")
                .then()
                .statusCode(200)
                .body("amount", equalTo(300));

        given().auth()
                .oauth2(jwtToken)
                .pathParam("plantId", newPlantId)
                .pathParam("ruleId", id)
                .when()
                .delete("/{ruleId}")
                .then()
                .statusCode(204);

        given().auth()
                .oauth2(jwtToken)
                .pathParam("plantId", newPlantId)
                .pathParam("ruleId", id)
                .when()
                .get("/{ruleId}")
                .then()
                .statusCode(404);
    }

    @Test
    @Order(13)
    void fullCrudForPruningRule() {
        UUID newPlantId = createNewPlant();
        JsonPruningPlantCareRule rule = new JsonPruningPlantCareRule();
        rule.setPublicName("Prune Rule");
        rule.setEnabled(true);
        rule.setCron("0 8 * * 2");
        rule.setInstructions("Prune every Tuesday");
        rule.setAmount(JsonPruningPlantCareRule.Amount.MORE);

        UUID id = given().auth()
                .oauth2(jwtToken)
                .contentType("application/json")
                .body(rule)
                .pathParam("plantId", newPlantId)
                .when()
                .post()
                .then()
                .statusCode(201)
                .extract()
                .jsonPath()
                .getUUID("id");

        given().auth()
                .oauth2(jwtToken)
                .pathParam("plantId", newPlantId)
                .pathParam("ruleId", id)
                .when()
                .get("/{ruleId}")
                .then()
                .statusCode(200);

        rule.setAmount(JsonPruningPlantCareRule.Amount.LESS);
        rule.setInstructions("Updated prune instructions");

        given().auth()
                .oauth2(jwtToken)
                .contentType("application/json")
                .body(rule)
                .pathParam("plantId", newPlantId)
                .pathParam("ruleId", id)
                .when()
                .put("/{ruleId}")
                .then()
                .statusCode(200)
                .body("amount", equalTo("LESS"));

        given().auth()
                .oauth2(jwtToken)
                .pathParam("plantId", newPlantId)
                .pathParam("ruleId", id)
                .when()
                .delete("/{ruleId}")
                .then()
                .statusCode(204);

        given().auth()
                .oauth2(jwtToken)
                .pathParam("plantId", newPlantId)
                .pathParam("ruleId", id)
                .when()
                .get("/{ruleId}")
                .then()
                .statusCode(404);
    }

    @Test
    @Order(14)
    void fullCrudForCustomRule() {
        UUID newPlantId = createNewPlant();
        JsonCustomPlantCareRule rule = new JsonCustomPlantCareRule();
        rule.setPublicName("Custom Care");
        rule.setEnabled(true);
        rule.setCron("0 10 * * *");
        rule.setInstructions("Initial custom");
        rule.setCustomInstructions("Step A → Step B");

        UUID id = given().auth()
                .oauth2(jwtToken)
                .contentType("application/json")
                .body(rule)
                .pathParam("plantId", newPlantId)
                .when()
                .post()
                .then()
                .statusCode(201)
                .extract()
                .jsonPath()
                .getUUID("id");

        given().auth()
                .oauth2(jwtToken)
                .pathParam("plantId", newPlantId)
                .pathParam("ruleId", id)
                .when()
                .get("/{ruleId}")
                .then()
                .statusCode(200);

        rule.setCustomInstructions("Updated Step 1 → 2");
        rule.setInstructions("Custom updated");

        given().auth()
                .oauth2(jwtToken)
                .contentType("application/json")
                .body(rule)
                .pathParam("plantId", newPlantId)
                .pathParam("ruleId", id)
                .when()
                .put("/{ruleId}")
                .then()
                .statusCode(200)
                .body("custom_instructions", equalTo("Updated Step 1 → 2"));

        given().auth()
                .oauth2(jwtToken)
                .pathParam("plantId", newPlantId)
                .pathParam("ruleId", id)
                .when()
                .delete("/{ruleId}")
                .then()
                .statusCode(204);

        given().auth()
                .oauth2(jwtToken)
                .pathParam("plantId", newPlantId)
                .pathParam("ruleId", id)
                .when()
                .get("/{ruleId}")
                .then()
                .statusCode(404);
    }
}
