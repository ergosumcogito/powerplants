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










> Diese Links orientieren sich an der `state_diagram.svg` und den bestehenden REST-Ressourcen im Code