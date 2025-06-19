# HATEOAS-Linkübersicht

Diese Datei dokumentiert alle aktuell verwendeten HATEOAS-Links im Projekt.

---

## Account
Diese Links werden im DTO `JsonAccount` automatisch durch die Methode `addLinks()` erzeugt.  
Sie spiegeln alle verfügbaren Aktionen für ein `Account`-Objekt wider – basierend auf dem `state_diagram.svg`.

| Pfad                         | Methode | Beschreibung                   | Links (rel)                                                                            |
| ---------------------------- | ------- | ------------------------------ | -------------------------------------------------------------------------------------- |
| `/accounts/{id}`             | GET     | Einzelner Account              | `self`, `update`, `delete`, `homes`, `add_home`, `create_home`, `join_home`, `profile` |
| `/accounts/{id}/homes`       | GET     | Liste aller Homes des Accounts | —                                                                                      |
| `/accounts/{id}/homes/{hid}` | POST    | Home zu Account hinzufügen     | —                                                                                      |



## Home
Diese Links werden im DTO `JsonHome` durch die Methode `addLinks()` erzeugt.  
Sie spiegeln alle verfügbaren Aktionen für ein `Home`-Objekt wider – basierend auf dem `state_diagram.svg`.

| Pfad                   | Methode | Beschreibung                   | Links (rel)                                  |
|------------------------|---------|--------------------------------|----------------------------------------------|
| `/homes/{id}`          | GET     | Einzelnes Home                 | `self`, `update`, `delete`, `members`, `groups`, `dashboard`, `join` |
| `/homes/{id}`          | PUT     | Home aktualisieren             | —                                            |
| `/homes/{id}`          | DELETE  | Home löschen                   | —                                            |
| `/homes`               | POST    | Home erstellen                 | `create`                                     |
| `/homes/join`          | POST    | Home beitreten                 | `join`                                       |


## Group
Diese Links werden im DTO `JsonGroup` durch die Methode `addLinks(UUID homeId)` erzeugt.  
Sie spiegeln alle verfügbaren Aktionen für ein `Group`-Objekt wider – basierend auf dem `state_diagram.svg`.

| Pfad                                      | Methode | Beschreibung             | Links (rel)                                               |
| ----------------------------------------- | ------- | ------------------------ | --------------------------------------------------------- |
| `/homes/{homeId}/groups/{groupId}`        | GET     | Einzelne Gruppe          | `self`, `update`, `delete`, `plants`, `add_plant`, `edit` |
| `/homes/{homeId}/groups/{groupId}`        | PUT     | Gruppe aktualisieren     | —                                                         |
| `/homes/{homeId}/groups/{groupId}`        | DELETE  | Gruppe löschen           | —                                                         |
| `/homes/{homeId}/groups/{groupId}/plants` | GET     | Alle Pflanzen der Gruppe | —                                                         |
| `/homes/{homeId}/groups/{groupId}/plants` | POST    | Neue Pflanze hinzufügen  | —                                                         |


## Plant
Diese Links werden im DTO `JsonPlant` automatisch durch die Methode `addLinks(UUID groupId)` erzeugt.
Sie spiegeln alle verfügbaren Aktionen für ein `Plant`-Objekt wider – basierend auf dem `state_diagram.svg`.

| Pfad                                 | Methode | Beschreibung                 | Links (rel)                                            |
| ------------------------------------ | ------- | ---------------------------- | ------------------------------------------------------ |
| `/groups/{groupId}/plants/{plantId}` | GET     | Einzelne Pflanze             | `self`, `update`, `delete`, `care_rules`, `care_dones` |
| `/groups/{groupId}/plants/{plantId}` | PUT     | Pflanze aktualisieren        | —                                                      |
| `/groups/{groupId}/plants/{plantId}` | DELETE  | Pflanze löschen              | —                                                      |
| `/groups/{groupId}/plants`           | POST    | Pflanze erstellen            | `create` (implizit durch POST)                         |
| `/plants/{plantId}/rules`            | GET     | Pflege-Regeln der Pflanze    | `care_rules`                                           |
| `/plants/{plantId}/care_dones`       | GET     | Historie ausgeführter Pflege | `care_dones`                                           |


## PlantCareRule
Diese Links werden im DTO `JsonPlantCareRule` durch die Methode `addLinks(plantId)` erzeugt.
Sie spiegeln alle verfügbaren Aktionen für ein `PlantCareRule`-Objekt wider – basierend auf dem `state_diagram.svg`.

| Pfad                                                    | Methode | Beschreibung                                     | Links (rel)                                                       |
| ------------------------------------------------------- | ------- | ------------------------------------------------ | ----------------------------------------------------------------- |
| `/plants/{plantId}/rules/{ruleId}`                      | GET     | Einzelne Regel anzeigen                          | `self`, `update`, `delete`, `disable`, `create_done`, `get_dones` |
| `/plants/{plantId}/rules/{ruleId}`                      | PUT     | Regel aktualisieren                              | —                                                                 |
| `/plants/{plantId}/rules/{ruleId}`                      | DELETE  | Regel löschen                                    | —                                                                 |
| `/plants/{plantId}/rules`                               | POST    | Neue Regel anlegen                               | `create`                                                          |
| `/plants/{plantId}/rules/{ruleId}/disabled/{accountId}` | POST    | Regel für bestimmten Account deaktivieren        | `disable`                                                         |
| `/rules/{ruleId}/dones/{doneId}`                        | GET     | Einzelnes erledigtes Pflegeritual anzeigen       | —                                                                 |
| `/rules/{ruleId}/dones`                                 | GET     | Alle erledigten Pflegerituale der Regel anzeigen | `get_dones`                                                       |
| `/rules/{ruleId}/dones/{accountId}`                     | POST    | Pflegeritual als erledigt markieren              | `create_done`                                                     |








> Diese Links orientieren sich an der `state_diagram.svg` und den bestehenden REST-Ressourcen im Code