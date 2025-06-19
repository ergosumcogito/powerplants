# HATEOAS-Linkübersicht

Diese Datei dokumentiert alle aktuell verwendeten HATEOAS-Links im Projekt.

---

## Account

Diese Links werden im DTO `JsonAccount` automatisch durch die Methode `addLinks()` erzeugt.  
Sie spiegeln alle verfügbaren Aktionen für ein `Account`-Objekt wider – basierend auf dem Datenmodell (ERM) und vorhandenen REST-Endpunkten.

| Pfad                         | Methode | Beschreibung                   | Links (rel)                                                                            |
| ---------------------------- | ------- | ------------------------------ | -------------------------------------------------------------------------------------- |
| `/accounts/{id}`             | GET     | Einzelner Account              | `self`, `update`, `delete`, `homes`, `add_home`, `create_home`, `join_home`, `profile`, `avatar` |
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

| Name       | Pfad                                      | Methode |
| ---------- | ----------------------------------------- | ------- |
| self       | `/homes/{homeId}/groups/{groupId}`        | GET     |
| update     | `/homes/{homeId}/groups/{groupId}`        | PUT     |
| delete     | `/homes/{homeId}/groups/{groupId}`        | DELETE  |
| plants     | `/homes/{homeId}/groups/{groupId}/plants` | GET     |
| add\_plant | `/homes/{homeId}/groups/{groupId}/plants` | POST    |
| edit       | `/homes/{homeId}/groups/{groupId}/edit`   | GET     |
| image      | `/images/{imageId}`                       | GET     |


## Plant
Diese Links werden im DTO `JsonPlant` automatisch durch die Methode `addLinks(UUID groupId)` erzeugt.
Sie spiegeln alle verfügbaren Aktionen für ein `Plant`-Objekt wider – basierend auf dem `state_diagram.svg`.

| Pfad                                 | Methode | Beschreibung                                | Links (rel)                                                     |
| ------------------------------------ | ------- | ------------------------------------------- | --------------------------------------------------------------- |
| `/groups/{groupId}/plants/{plantId}` | GET     | Einzelne Pflanze                            | `self`, `update`, `delete`, `care_rules`, `care_dones`, `image` |
| `/groups/{groupId}/plants/{plantId}` | PUT     | Pflanze aktualisieren                       |                                                                 |
| `/groups/{groupId}/plants/{plantId}` | DELETE  | Pflanze löschen                             |                                                                 |
| `/plants/{plantId}/rules`            | GET     | Alle Pflege-Regeln für eine Pflanze         |                                                                 |
| `/plants/{plantId}/care_dones`       | GET     | Alle erledigten Pflegeeinträge zur Pflanze  |                                                                 |
| `/images/{imageId}`                  | GET     | Bild zur Pflanze anzeigen (falls vorhanden) |                                                                 |


## PlantCareRule
Diese Links werden im DTO JsonPlantCareRule durch die Methode addLinks(plantId) erzeugt.
Sie spiegeln alle verfügbaren Aktionen für ein PlantCareRule`-Objekt wider – basierend auf dem `state_diagram.svg.

| Pfad                                                    | Methode | Beschreibung                                     | Links (rel)                                                       |
| ------------------------------------------------------- | ------- | ------------------------------------------------ | ----------------------------------------------------------------- |
| /plants/{plantId}/rules/{ruleId}                      | GET     | Einzelne Regel anzeigen                          | self, update, delete, disable, create_done, get_dones |
| /plants/{plantId}/rules/{ruleId}                      | PUT     | Regel aktualisieren                              | —                                                                 |
| /plants/{plantId}/rules/{ruleId}                      | DELETE  | Regel löschen                                    | —                                                                 |
| /plants/{plantId}/rules                               | POST    | Neue Regel anlegen                               | create                                                          |
| /plants/{plantId}/rules/{ruleId}/disabled/{accountId} | POST    | Regel für bestimmten Account deaktivieren        | disable                                                         |
| /rules/{ruleId}/dones/{doneId}                        | GET     | Einzelnes erledigtes Pflegeritual anzeigen       | —                                                                 |
| /rules/{ruleId}/dones                                 | GET     | Alle erledigten Pflegerituale der Regel anzeigen | get_dones                                                       |
| /rules/{ruleId}/dones/{accountId}                     | POST    | Pflegeritual als erledigt markieren              | create_done                                                     |


## PlantCareDone
Diese Links werden im DTO JsonPlantCareDone durch die Methode addLinks(ruleId) erzeugt.
Sie spiegeln alle verfügbaren Aktionen für ein PlantCareDone`-Objekt wider – basierend auf dem `state_diagram.svg.

| Pfad                             | Methode | Beschreibung                        | Links (rel)                |
| -------------------------------- | ------- | ----------------------------------- | -------------------------- |
| /rules/{ruleId}/dones/{doneId} | GET     | Einzelne durchgeführte Pflegeaktion | self, update, delete |
| /rules/{ruleId}/dones          | POST    | Neue Pflegeaktion erstellen         | create                   |
| /rules/{ruleId}/dones/{doneId} | PUT     | Pflegeaktion aktualisieren          | —                          |
| /rules/{ruleId}/dones/{doneId} | DELETE  | Pflegeaktion löschen                | —                          |






> Diese Links orientieren sich an der `state_diagram.svg` und den bestehenden REST-Ressourcen im Code