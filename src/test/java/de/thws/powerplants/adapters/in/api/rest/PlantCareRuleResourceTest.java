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
    JpaAccountRepository accountRepository;

    @Inject
    JpaHomeRepository homeRepository;

    @Inject
    JpaGroupRepository groupRepository;

    @Inject
    JpaPlantRepository plantRepository;

    private String jwtToken;
    private UUID plantId;
    private UUID createdRuleId;
    private UUID existingAccountId;

    @BeforeAll
    @Transactional
    void initTestData() {
        UUID tempId = UUID.randomUUID();

        JpaAccount account = new JpaAccount();
        account.setLoginName("login-" + tempId);
        account.setLoginPassword("pass-" + tempId);
        account.setPublicName("TestUser-" + tempId);
        accountRepository.persist(account);

        jwtToken = JwtUtils.generateToken(account.getId());

        JpaHome home = new JpaHome();
        home.setPublicName("Test Home");
        homeRepository.persist(home);
        account.getHomes().add(home);
        accountRepository.persist(account);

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

        JpaAccount secondAccount = new JpaAccount();
        secondAccount.setLoginName("testuser");
        secondAccount.setLoginPassword("test123");
        secondAccount.setPublicName("Second User");
        accountRepository.persist(secondAccount);

        existingAccountId = secondAccount.getId();
    }

    JsonWaterPlantCareRule newWaterRule() {
        JsonWaterPlantCareRule rule = new JsonWaterPlantCareRule();
        rule.setPublicName("Watering Rule");
        rule.setEnabled(true);
        rule.setAmount(200L);
        rule.setCron("0 0 * * *");
        rule.setInstructions("Water the plant daily");
        return rule;
    }

    UUID createNewPlantForRule() {
        JpaHome home = new JpaHome();
        home.setPublicName("Dynamic Home");
        homeRepository.persist(home);

        JpaGroup group = new JpaGroup();
        group.setPublicName("Dynamic Group");
        group.setHome(home);
        groupRepository.persist(group);

        JpaPlant plant = new JpaPlant();
        plant.setPublicName("Dynamic Plant");
        plant.setScientificName("Plantus Dynamicus");
        plant.setGroup(group);
        plantRepository.persist(plant);

        return plant.getId();
    }

    @Test
    @Order(1)
    void createWaterRule() {
        JsonPlantCareRule rule = newWaterRule();

        createdRuleId = given().auth()
                .oauth2(jwtToken)
                .contentType("application/json")
                .body(rule)
                .pathParam("plantId", plantId)
                .when()
                .post()
                .then()
                .statusCode(201)
                .body("public_name", equalTo("Watering Rule"))
                .extract()
                .jsonPath()
                .getUUID("id");

        assertNotNull(createdRuleId);
    }

    @Test
    @Order(2)
    void fetchAllRules() {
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
    void fetchSingleRuleById() {
        given().auth()
                .oauth2(jwtToken)
                .pathParam("plantId", plantId)
                .pathParam("ruleId", createdRuleId)
                .when()
                .get("/{ruleId}")
                .then()
                .statusCode(200)
                .body("id", equalTo(createdRuleId.toString()));
    }

    @Test
    @Order(4)
    void updateWaterRule() {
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
                .body("amount", equalTo(150));
    }

    @Test
    @Order(5)
    void disableRuleForSpecificAccount() {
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
    void deleteCreatedRule() {
        given().auth()
                .oauth2(jwtToken)
                .pathParam("plantId", plantId)
                .pathParam("ruleId", createdRuleId)
                .when()
                .delete("/{ruleId}")
                .then()
                .statusCode(204);
    }

    @Test
    @Order(7)
    void fetchDeletedRuleShouldReturn404() {
        given().auth()
                .oauth2(jwtToken)
                .pathParam("plantId", plantId)
                .pathParam("ruleId", createdRuleId)
                .when()
                .get("/{ruleId}")
                .then()
                .statusCode(404);
    }
}
