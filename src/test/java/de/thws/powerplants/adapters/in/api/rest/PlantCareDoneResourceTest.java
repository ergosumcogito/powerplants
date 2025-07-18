package de.thws.powerplants.adapters.in.api.rest;

import static io.restassured.RestAssured.given;
import static org.hamcrest.Matchers.*;
import static org.junit.jupiter.api.Assertions.assertNotNull;

import java.time.LocalDateTime;
import java.util.UUID;

import jakarta.inject.Inject;
import jakarta.transaction.Transactional;

import de.thws.powerplants.adapters.in.api.rest.auth.JwtUtils;
import de.thws.powerplants.adapters.in.api.rest.json.JsonPlantCareDone;
import de.thws.powerplants.adapters.out.persistence.jpa.entities.*;
import de.thws.powerplants.adapters.out.persistence.jpa.repositories.*;
import de.thws.powerplants.test.S3MockTestResource;
import io.quarkus.test.common.QuarkusTestResource;
import io.quarkus.test.common.http.TestHTTPEndpoint;
import io.quarkus.test.junit.QuarkusTest;
import org.junit.jupiter.api.*;

@TestMethodOrder(MethodOrderer.OrderAnnotation.class)
@TestInstance(TestInstance.Lifecycle.PER_CLASS)
@QuarkusTest
@QuarkusTestResource(S3MockTestResource.class)
@TestHTTPEndpoint(PlantCareDoneResource.class)
public class PlantCareDoneResourceTest {

    @Inject
    private JpaAccountRepository accountRepository;

    @Inject
    private JpaHomeRepository homeRepository;

    @Inject
    private JpaGroupRepository groupRepository;

    @Inject
    private JpaPlantRepository plantRepository;

    @Inject
    private JpaPlantCareRuleRepository ruleRepository;

    private String jwtToken;

    private UUID accountId;
    private UUID ruleId;
    private UUID plantId;
    private UUID doneId;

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
        home.setPublicName("Done Home");
        homeRepository.persist(home);

        JpaGroup group = new JpaGroup();
        group.setPublicName("Done Group");
        group.setHome(home);
        groupRepository.persist(group);

        JpaPlant plant = new JpaPlant();
        plant.setPublicName("Done Plant");
        plant.setScientificName("Caredonus Testus");
        plant.setGroup(group);
        plantRepository.persist(plant);
        plantId = plant.getId();

        JpaAccount account = new JpaAccount();
        account.setPublicName("Done Account");
        account.setLoginName("doneuser");
        account.setLoginPassword("1234");
        accountRepository.persist(account);
        accountId = account.getId();

        JpaWaterPlantCareRule rule = new JpaWaterPlantCareRule();
        rule.setName("Water Rule");
        rule.setInstructions("Water well");
        rule.setAmount(300L);
        rule.setEnabled(true);
        rule.setCron("0 9 * * *");
        rule.setPlant(plant);
        ruleRepository.persist(rule);
        ruleId = rule.getId();
    }

    @Test
    @Order(1)
    void createDone() {
        JsonPlantCareDone done = new JsonPlantCareDone();
        done.setCompletedAt(LocalDateTime.now());
        done.setDetails("Watered the plant thoroughly");

        doneId = given().auth()
                .oauth2(jwtToken)
                .contentType("application/json")
                .body(done)
                .pathParam("ruleId", ruleId)
                .pathParam("accountId", accountId)
                .when()
                .post("/{accountId}")
                .then()
                .statusCode(201)
                .body("details", equalTo("Watered the plant thoroughly"))
                .extract()
                .jsonPath()
                .getUUID("id");

        assertNotNull(doneId);
    }

    @Test
    @Order(2)
    void getAllDones() {
        given().auth()
                .oauth2(jwtToken)
                .pathParam("ruleId", ruleId)
                .when()
                .get()
                .then()
                .statusCode(200)
                .body("$", not(empty()));
    }

    @Test
    @Order(3)
    void getDoneById() {
        given().auth()
                .oauth2(jwtToken)
                .pathParam("ruleId", ruleId)
                .pathParam("doneId", doneId)
                .when()
                .get("/{doneId}")
                .then()
                .statusCode(200)
                .body("id", equalTo(doneId.toString()))
                .body("details", equalTo("Watered the plant thoroughly"));
    }

    @Test
    @Order(4)
    void updateDoneById() {
        JsonPlantCareDone updated = new JsonPlantCareDone();
        updated.setCompletedAt(LocalDateTime.now());
        updated.setDetails("Updated water routine");

        given().auth()
                .oauth2(jwtToken)
                .contentType("application/json")
                .body(updated)
                .pathParam("ruleId", ruleId)
                .pathParam("doneId", doneId)
                .when()
                .put("/{doneId}")
                .then()
                .statusCode(200)
                .body("details", equalTo("Updated water routine"));
    }

    @Test
    @Order(5)
    void deleteDone() {
        given().auth()
                .oauth2(jwtToken)
                .pathParam("ruleId", ruleId)
                .pathParam("doneId", doneId)
                .when()
                .delete("/{doneId}")
                .then()
                .statusCode(204);
    }

    @Test
    @Order(6)
    void getDeletedDone_shouldReturn404() {
        given().auth()
                .oauth2(jwtToken)
                .pathParam("ruleId", ruleId)
                .pathParam("doneId", doneId)
                .when()
                .get("/{doneId}")
                .then()
                .statusCode(404);
    }
}
