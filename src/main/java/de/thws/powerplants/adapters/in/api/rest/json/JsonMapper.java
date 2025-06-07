package de.thws.powerplants.adapters.in.api.rest.json;

import jakarta.enterprise.context.ApplicationScoped;

import de.thws.powerplants.core.domain.*;

@ApplicationScoped
public class JsonMapper {

    public JsonMapper() {}

    public Account toAccount(JsonAccount account) {

        Account result = new Account();

        result.setId(account.getId());
        result.setPublicName(account.getPublicName());
        result.setLoginName(account.getLoginName());
        result.setLoginPassword(account.getLoginPassword());
        result.setImageId(account.getImageId());

        return result;
    }

    public JsonAccount toJsonAccount(Account account) {

        JsonAccount result = new JsonAccount();

        result.setId(account.getId());
        result.setPublicName(account.getPublicName());
        result.setLoginName(account.getLoginName());
        result.setLoginPassword(account.getLoginPassword());
        result.setImageId(account.getImageId());

        return result;
    }

    public Home toHome(JsonHome home) {

        Home result = new Home();

        result.setId(home.getId());
        result.setPublicName(home.getPublicName());
        result.setDescription(home.getDescription());

        return result;
    }

    public JsonHome toJsonHome(Home home) {

        JsonHome result = new JsonHome();

        result.setId(home.getId());
        result.setPublicName(home.getPublicName());
        result.setDescription(home.getDescription());

        return result;
    }

    public Group toGroup(JsonGroup group) {

        Group result = new Group();

        result.setId(group.getId());
        result.setPublicName(group.getPublicName());
        result.setDescription(group.getDescription());
        result.setImageId(group.getImageId());

        return result;
    }

    public JsonGroup toJsonGroup(Group group) {

        JsonGroup result = new JsonGroup();

        result.setId(group.getId());
        result.setPublicName(group.getPublicName());
        result.setDescription(group.getDescription());
        result.setImageId(group.getImageId());

        return result;
    }

    public Plant toPlant(JsonPlant plant) {

        Plant result = new Plant();

        result.setId(plant.getId());
        result.setScientificName(plant.getScientificName());
        result.setPublicName(plant.getPublicName());
        result.setDescription(plant.getDescription());
        result.setImageId(plant.getImageId());

        return result;
    }

    public JsonPlant toJsonPlant(Plant plant) {

        JsonPlant result = new JsonPlant();

        result.setId(plant.getId());
        result.setScientificName(plant.getScientificName());
        result.setPublicName(plant.getPublicName());
        result.setDescription(plant.getDescription());
        result.setImageId(plant.getImageId());

        return result;
    }

    public PlantCareRule toPlantCareRule(JsonPlantCareRule json) {
        if (json instanceof JsonWaterPlantCareRule waterJson) {
            WaterPlantCareRule rule = new WaterPlantCareRule();
            rule.setAmount(waterJson.getAmount());
            fillCommonFields(rule, json);
            return rule;
        }
        if (json instanceof JsonSunlightPlantCareRule sunJson) {
            SunlightPlantCareRule rule = new SunlightPlantCareRule();
            rule.setDuration(sunJson.getDuration());
            fillCommonFields(rule, json);
            return rule;
        }
        if (json instanceof JsonPruningPlantCareRule pruneJson) {
            PruningPlantCareRule rule = new PruningPlantCareRule();
            rule.setAmount(
                    PruningPlantCareRule.Amount.valueOf(pruneJson.getAmount().name()));
            fillCommonFields(rule, pruneJson);
            return rule;
        }

        if (json instanceof JsonCustomPlantCareRule customJson) {
            CustomPlantCareRule rule = new CustomPlantCareRule();
            rule.setCustomInstructions(customJson.getCustomInstructions());
            fillCommonFields(rule, json);
            return rule;
        }

        throw new IllegalArgumentException("Unsupported JSON rule type: " + json.getClass());
    }

    public JsonPlantCareRule toJsonPlantCareRule(PlantCareRule rule) {
        if (rule instanceof WaterPlantCareRule water) {
            JsonWaterPlantCareRule json = new JsonWaterPlantCareRule();
            json.setAmount(water.getAmount());
            fillCommonFields(json, rule);
            return json;
        }
        if (rule instanceof SunlightPlantCareRule sun) {
            JsonSunlightPlantCareRule json = new JsonSunlightPlantCareRule();
            json.setDuration(sun.getDuration());
            fillCommonFields(json, rule);
            return json;
        }
        if (rule instanceof PruningPlantCareRule prune) {
            JsonPruningPlantCareRule json = new JsonPruningPlantCareRule();
            json.setAmount(
                    JsonPruningPlantCareRule.Amount.valueOf(prune.getAmount().name()));
            fillCommonFields(json, prune);
            return json;
        }

        if (rule instanceof CustomPlantCareRule custom) {
            JsonCustomPlantCareRule json = new JsonCustomPlantCareRule();
            json.setCustomInstructions(custom.getCustomInstructions());
            fillCommonFields(json, rule);
            return json;
        }

        throw new IllegalArgumentException("Unsupported domain rule type: " + rule.getClass());
    }

    private void fillCommonFields(PlantCareRule domain, JsonPlantCareRule json) {
        domain.setId(json.getId());
        domain.setPublicName(json.getPublicName());
        domain.setEnabled(json.isEnabled());
        domain.setCron(json.getCron());
        domain.setInstructions(json.getInstructions());
    }

    private void fillCommonFields(JsonPlantCareRule json, PlantCareRule domain) {
        json.setId(domain.getId());
        json.setPublicName(domain.getPublicName());
        json.setEnabled(domain.isEnabled());
        json.setCron(domain.getCron());
        json.setInstructions(domain.getInstructions());
    }


    public PlantCareDone toPlantCareDone(JsonPlantCareDone json) {
        if (json == null) return null;
        PlantCareDone domain = new PlantCareDone();
        domain.setId(json.getId());
        domain.setCompletedAt(json.getCompletedAt());
        domain.setDetails(json.getDetails());
        return domain;
    }

    public JsonPlantCareDone toJsonPlantCareDone(PlantCareDone domain) {
        if (domain == null) return null;
        JsonPlantCareDone json = new JsonPlantCareDone();
        json.setId(domain.getId());
        json.setCompletedAt(domain.getCompletedAt());
        json.setDetails(domain.getDetails());
        return json;
    }
}
