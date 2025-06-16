# HATEOAS-Linkübersicht

Diese Datei dokumentiert alle aktuell verwendeten HATEOAS-Links im Projekt.

---

## Account

Diese Links werden im DTO `JsonAccount` automatisch durch die Methode `addLinks()` erzeugt.  
Sie spiegeln alle verfügbaren Aktionen für ein `Account`-Objekt wider – basierend auf dem Datenmodell (ERM) und vorhandenen REST-Endpunkten.

| Rel       | Methode | Pfad                                      | Beschreibung                              |
|-----------|---------|-------------------------------------------|-------------------------------------------|
| self      | GET     | `/accounts/{id}`                          | Link auf diesen Account                    |
| update    | PUT     | `/accounts/{id}`                          | Account aktualisieren                      |
| delete    | DELETE  | `/accounts/{id}`                          | Account löschen                            |
| homes     | GET     | `/accounts/{id}/homes`                    | Liste der verknüpften Homes                |
| add_home  | POST    | `/accounts/{id}/homes/{homeId}`           | Fügt ein Home zum Account hinzu            |

> Diese Links orientieren sich an der `ERM.svg` und den bestehenden REST-Ressourcen im Code (`AccountResource`, `RestAccountService`).
