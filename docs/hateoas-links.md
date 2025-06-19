# HATEOAS-Linkübersicht

Diese Datei dokumentiert alle aktuell verwendeten HATEOAS-Links im Projekt.

---

## Account

Diese Links werden im DTO `JsonAccount` automatisch durch die Methode `addLinks()` erzeugt.  
Sie spiegeln alle verfügbaren Aktionen für ein `Account`-Objekt wider – basierend auf dem Datenmodell (ERM) und vorhandenen REST-Endpunkten.

| Pfad                         | Methode | Beschreibung                   | Links (rel)                                                                            |
| ---------------------------- | ------- | ------------------------------ | -------------------------------------------------------------------------------------- |
| `/accounts/{id}`             | GET     | Einzelner Account              | `self`, `update`, `delete`, `homes`, `add_home`, `create_home`, `join_home`, `profile` |
| `/accounts/{id}/homes`       | GET     | Liste aller Homes des Accounts | —                                                                                      |
| `/accounts/{id}/homes/{hid}` | POST    | Home zu Account hinzufügen     | —                                                                                      |


> Diese Links orientieren sich an der `state_diagram.svg` und den bestehenden REST-Ressourcen im Code