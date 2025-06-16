# HATEOAS-Linkübersicht

Diese Datei dokumentiert alle aktuell verwendeten HATEOAS-Links im Projekt.

---

## Account

| Rel    | Methode | Pfad                 | Beschreibung                    |
|--------|---------|----------------------|---------------------------------|
| self   | GET     | `/accounts/{id}`     | Link auf diesen Account         |
| update | PUT     | `/accounts/{id}`     | Account aktualisieren           |
| delete | DELETE  | `/accounts/{id}`     | Account löschen                 |

> Diese Links werden automatisch in `JsonAccount.addLinks()` generiert.
