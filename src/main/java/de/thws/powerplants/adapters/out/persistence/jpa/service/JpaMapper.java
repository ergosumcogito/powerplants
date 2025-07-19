package de.thws.powerplants.adapters.out.persistence.jpa.service;

import jakarta.enterprise.context.ApplicationScoped;

import de.thws.powerplants.adapters.out.persistence.jpa.entities.*;
import de.thws.powerplants.adapters.out.persistence.jpa.entities.JpaAccount;
import de.thws.powerplants.adapters.out.persistence.jpa.entities.JpaGroup;
import de.thws.powerplants.adapters.out.persistence.jpa.entities.JpaHome;
import de.thws.powerplants.adapters.out.persistence.jpa.entities.JpaPlant;
import de.thws.powerplants.core.domain.*;
import de.thws.powerplants.core.domain.Account;
import de.thws.powerplants.core.domain.Group;
import de.thws.powerplants.core.domain.Home;
import de.thws.powerplants.core.domain.Plant;

@ApplicationScoped
public class JpaMapper {

    public JpaMapper() {}

    public Account toAccount(JpaAccount account) {

        Account result = new Account();

        result.setId(account.getId());
        result.setPublicName(account.getPublicName());
        result.setLoginName(account.getLoginName());
        result.setLoginPassword(account.getLoginPassword());
        result.setImageId(account.getImageId());

        return result;
    }

    public JpaAccount toJpaAccount(Account account) {

        JpaAccount result = new JpaAccount();

        result.setId(account.getId());
        result.setPublicName(account.getPublicName());
        result.setLoginName(account.getLoginName());
        result.setLoginPassword(account.getLoginPassword());
        result.setImageId(account.getImageId());

        return result;
    }

    public Home toHome(JpaHome home) {

        Home result = new Home();

        result.setId(home.getId());
        result.setPublicName(home.getPublicName());
        result.setDescription(home.getDescription());

        return result;
    }

    public JpaHome toJpaHome(Home home) {

        JpaHome result = new JpaHome();

        result.setId(home.getId());
        result.setPublicName(home.getPublicName());
        result.setDescription(home.getDescription());

        return result;
    }

    public Group toGroup(JpaGroup group) {

        Group result = new Group();

        result.setId(group.getId());
        result.setPublicName(group.getPublicName());
        result.setDescription(group.getDescription());
        result.setImageId(group.getImageId());

        return result;
    }

    public JpaGroup toJpaGroup(Group group) {

        JpaGroup result = new JpaGroup();

        result.setId(group.getId());
        result.setPublicName(group.getPublicName());
        result.setDescription(group.getDescription());
        result.setImageId(group.getImageId());

        return result;
    }

    public Plant toPlant(JpaPlant plant) {

        Plant result = new Plant();

        result.setId(plant.getId());
        result.setScientificName(plant.getScientificName());
        result.setPublicName(plant.getPublicName());
        result.setDescription(plant.getDescription());
        result.setImageId(plant.getImageId());

        return result;
    }

    public JpaPlant toJpaPlant(Plant plant) {

        JpaPlant result = new JpaPlant();

        result.setId(plant.getId());
        result.setScientificName(plant.getScientificName());
        result.setPublicName(plant.getPublicName());
        result.setDescription(plant.getDescription());
        result.setImageId(plant.getImageId());

        return result;
    }

    public PlantCareRule toPlantCareRule(JpaPlantCareRule jpa) {
        if (jpa instanceof JpaWaterPlantCareRule waterJPA) {
            WaterPlantCareRule rule = new WaterPlantCareRule();
            rule.setAmount(waterJPA.getAmount());
            fillCommonFields(rule, jpa);
            return rule;
        }
        if (jpa instanceof JpaSunlightPlantCareRule sunJPA) {
            SunlightPlantCareRule rule = new SunlightPlantCareRule();
            rule.setDuration(sunJPA.getDuration());
            fillCommonFields(rule, jpa);
            return rule;
        }
        if (jpa instanceof JpaPruningPlantCareRule pruneJPA) {
            PruningPlantCareRule rule = new PruningPlantCareRule();
            rule.setAmount(pruneJPA.getAmount());
            fillCommonFields(rule, jpa);
            return rule;
        }
        if (jpa instanceof JpaCustomJpaPlantCareRule customJPA) {
            CustomPlantCareRule rule = new CustomPlantCareRule();
            rule.setCustomInstructions(customJPA.getCustomInstructions());
            fillCommonFields(rule, jpa);
            return rule;
        }

        throw new IllegalArgumentException("Unsupported rule type: " + jpa.getClass());
    }

    public JpaPlantCareRule toJpaPlantCareRule(PlantCareRule rule) {
        if (rule instanceof WaterPlantCareRule water) {
            JpaWaterPlantCareRule jpa = new JpaWaterPlantCareRule();
            jpa.setAmount(water.getAmount());
            fillCommonFields(jpa, rule);
            return jpa;
        }
        if (rule instanceof SunlightPlantCareRule sun) {
            JpaSunlightPlantCareRule jpa = new JpaSunlightPlantCareRule();
            jpa.setDuration(sun.getDuration());
            fillCommonFields(jpa, rule);
            return jpa;
        }
        if (rule instanceof PruningPlantCareRule prune) {
            JpaPruningPlantCareRule jpa = new JpaPruningPlantCareRule();
            jpa.setAmount(prune.getAmount());
            fillCommonFields(jpa, rule);
            return jpa;
        }
        if (rule instanceof CustomPlantCareRule custom) {
            JpaCustomJpaPlantCareRule jpa = new JpaCustomJpaPlantCareRule();
            jpa.setCustomInstructions(custom.getCustomInstructions());
            fillCommonFields(jpa, rule);
            return jpa;
        }

        throw new IllegalArgumentException("Unsupported rule type: " + rule.getClass());
    }

    private void fillCommonFields(PlantCareRule domain, JpaPlantCareRule jpa) {
        domain.setId(jpa.getId());
        domain.setPublicName(jpa.getName());
        domain.setEnabled(jpa.isEnabled());
        domain.setCron(jpa.getCron());
        domain.setInstructions(jpa.getInstructions());
    }

    private void fillCommonFields(JpaPlantCareRule jpa, PlantCareRule domain) {
        jpa.setId(domain.getId());
        jpa.setName(domain.getPublicName());
        jpa.setEnabled(domain.isEnabled());
        jpa.setCron(domain.getCron());
        jpa.setInstructions(domain.getInstructions());
        domain.setPlant(toPlant(jpa.getPlant()));

    }

    public PlantCareDone toPlantCareDone(JpaPlantCareDone jpa) {
        if (jpa == null) return null;

        PlantCareDone domain = new PlantCareDone();
        domain.setId(jpa.getId());
        domain.setCompletedAt(jpa.getCompletedAt());
        domain.setDetails(jpa.getDetails());

        return domain;
    }
}
