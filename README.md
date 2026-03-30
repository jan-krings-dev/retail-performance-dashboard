# Retail Performance Dashboard

**BI-Reporting · Operative Datenanalyse · KPI-basierte Auswertung**

End-to-End aufgebautes BI-Reporting-Projekt mit PostgreSQL, SQL und Power BI.

---

## Kurzfassung

- Aufbau einer konsistenten Reporting-Lösung für Retail-Daten (Stores, Produkte, Sales)  
- Fokus auf KPI-Logik, Benchmarking und Vergleichbarkeit über Märkte hinweg  
- Ziel: ineffiziente Stores identifizieren und Performance-Unterschiede korrekt einordnen  
- Ergebnis: Dashboard zur strukturierten Analyse und Priorisierung operativer Maßnahmen  

---

## Business Context

Ein internationaler Retailer betreibt stationäre Stores in mehreren Ländern sowie einen wachsenden Online-Kanal.

Mit zunehmender Expansion entstehen typische Herausforderungen im Reporting:

- stark variierende Performance zwischen Ländern und einzelnen Stores  
- große Unterschiede in der Flächeneffizienz  
- uneinheitliche Entwicklung im Sortiment  
- fehlende Vergleichbarkeit von Kennzahlen über Märkte hinweg  

In der Praxis führt das dazu, dass:

- ineffiziente Stores nicht eindeutig identifiziert werden können  
- strukturelle Unterschiede (z. B. Marktgröße) mit operativen Problemen verwechselt werden  
- Entscheidungen auf Basis isolierter Kennzahlen statt konsistenter Analysen getroffen werden  

**Zentrale Herausforderung:**  
Es fehlt eine konsistente Daten- und Reportingbasis, um  
**relevante Abweichungen von rein strukturellen Unterschieden zu trennen und gezielt zu handeln.**

---

## Ziel des Projekts

Ziel ist der Aufbau einer Reporting-Lösung, die:

- Daten aus verschiedenen Quellen in eine konsistente Struktur überführt  
- Kennzahlen vergleichbar und nachvollziehbar macht  
- Performance über Länder, Stores und Sortiment hinweg analysierbar macht  
- Entscheidungsgrundlagen statt isolierter Reports liefert  

---

## Business Impact

Das Dashboard ermöglicht:

- **Identifikation ineffizienter Stores** (z. B. geringe Flächenauslastung bei großer Fläche)  
- **Trennung von strukturellen und operativen Effekten** (z. B. Markt vs. Standort)  
- **vergleichbare Bewertung von Performance über unterschiedliche Märkte hinweg**  
- **Fokussierung auf wenige, wirkungsstarke Problemfelder statt breit gestreuter Maßnahmen**

Typische Nutzung:

- Analyse von Stores mit niedriger Flächeneffizienz  
- Bewertung, ob Performance-Probleme durch Nachfrage oder Struktur entstehen  
- Identifikation von Sortimentsbereichen mit relativer Unterperformance  
- Unterstützung von operativen Reviews und Managemententscheidungen  

---

## Analytische Möglichkeiten

Mit dem Dashboard lassen sich unter anderem:

- Umsatz-, Profit- und Volumenentwicklungen über die Zeit analysieren  
- Länder und Stores nach absoluter Performance und Effizienz vergleichen  
- ineffiziente Stores systematisch identifizieren  
- Kategorien und Subcategories nach Umsatz und relativer Profitabilität bewerten  
- Benchmark-basierte Abweichungen analysieren  
- relevante von rein strukturellen Unterschieden trennen  

---

## Umgesetzte Logik

### Datenaufbereitung
- Import mehrerer CSV-Quellen in PostgreSQL  
- Aufbau von Raw- und Clean-Tabellen  
- Typisierung, Bereinigung und Validierung  

### Reporting-Schicht
- Entwicklung wiederverwendbarer SQL-Views für:
  - Sales-Basisdaten  
  - Produktperformance  
  - Store-Performance  
  - Zeitreihenanalysen  

### KPI-Logik
- Definition zentraler Kennzahlen:
  - Revenue  
  - Profit  
  - Units Sold  
  - Orders  
  - Profit Margin  
  - Revenue per m²  

### Vergleichs- und Analyse-Logik
- Benchmark-basierte Bewertung der Store-Effizienz  
- relative Margin-Gaps zur Einordnung von Sortimentsperformance  
- Underperformance-Logik für Stores und Kategorien  
- Trennung von absoluter und relativer Performance  

---

## Dashboard-Struktur

- Executive Overview  
- Product Performance  
- Store Performance  
- Sales Trend  
- Underperformance Analysis  

---

## Dashboard (Auszug)

### Executive Overview
![Executive Overview](docs/screenshots/executive_overview.png)

### Store Performance
![Store Performance](docs/screenshots/store_performance.PNG)

### Underperformance Analysis
![Underperformance Analysis](docs/screenshots/underperformance_analysis.PNG)

---

## Projektstruktur

```text
CSV-Rohdaten
  -> Import in PostgreSQL
  -> Raw Tables
  -> Clean Tables
  -> SQL-Views / Reporting Layer
  -> Power BI Dashboard
```

---

## Ergebnis

Das Projekt zeigt den Aufbau eines vollständigen operativen Reporting-Workflows
- von Rohdaten zu einer belastbaren Datenbasis
- von Basiskennzahlen zu konsistenten KPI-Definitionen
- von isolierten Kennzahlen zu vergleichbaren Analysen
- von Daten zu konkreten Entscheidungsgrundlagen

---

## Details

👉 [Projekt-Dokumentation](doc/project_documentation.md)

---

## Kontakt

jan krings  
jankrings.data@gmail.com  
linkedin.com/in/jan-krings-3bb081323  
github.com/jan-krings-dev




Struktur:
Business Problem
Vorgehen
Ergebnis
Impact

„What would a manager do with this?“
konkrete Use Cases
klarer Einstieg („In 30 Sekunden verstehen“ ist gut → weiter ausbauen)