# CookBookie

**CookBookie – Der smarte Weg zu deinen Lieblingsrezepten**

CookBookie ist eine praktische App, mit der du Rezepte entdecken, speichern und direkt in eine Einkaufsliste umwandeln kannst. Sie bietet Filter für Diätpräferenzen und speichert alles sicher in der Cloud.

Ideal für alle, die Zeit sparen und ihre Mahlzeiten und Einkäufe effizient organisieren möchten.

Die App vereint Rezepte und Einkaufslisten an einem Ort, mit praktischen Diätfiltern und sicherer Cloud-Speicherung.


## Design

<p>
<img src="./img/screen1.png" width="200">
<img src="./img/screen2.png" width="200">
<img src="./img/screen3.png" width="200">
<img src="./img/Screen4.png" width="200">
<img src="./img/screen5.png" width="200">
<img src="./img/screen6.png" width="200">
<img src="./img/screen7.png" width="200">
<img src="./img/screen8.png" width="200">
<img src="./img/screen9.png" width="200">
</p>


## Features

- [x] Anzeigen zufälliger Rezepte zur Inspiration
- [x] Suche nach Rezepten
- [x] Filteroptionen basierend auf Diätvorlieben (z. B. vegetarisch, vegan)
- [x] Rezepte favorisieren und in Firebase speichern und löschen
- [x] Konvertieren von Zutaten in eine Einkaufsliste mit Speicherung in Firebase

## Technischer Aufbau

#### Projektaufbau
Das Projekt verwendet eine MVVM-Architektur (Model-View-ViewModel) kombiniert mit einem Repository-Pattern. Die Ordnerstruktur ist so gestaltet, dass Verantwortlichkeiten klar getrennt sind und der Code wartbar bleibt.

#### Datenspeicherung
Firebase Database
Firebase bietet eine zuverlässige Lösung für Datenmanagement und Benutzerfreundlichkeit.

Die App speichert: 
• Favorisierte Rezepte
• Einkaufliste

Vorteile:
• Echtzeit-Synchronisation zwischen Geräten.
• Offline-Verfügbarkeit mit automatischer Synchronisation.
• Skalierbar und einfach zu integrieren.


#### API Calls
Spoonacular-API


#### 3rd-Party Frameworks
Firebase SDK.
SD WebImage SDK.


## Ausblick

- [ ] Erweiterte Filteroptionen
- [ ] Rezepte mit Freunden teilen
- [ ] Bearbeiten und Teilen gespeicherter Einkaufslisten (Hinzufügen/Löschen)
- [ ] Integration der Smart-Supermarkt-Funktion (Selbst-Scan und Zahlung)
- [ ] Supermärkte suchen und favorisieren
- [ ] Übersicht über Ausgaben
- [ ] Budgetverwaltung durch ein Profil
