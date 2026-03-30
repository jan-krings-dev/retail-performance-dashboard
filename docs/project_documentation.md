# Projektdokumentation – Retail Performance Dashboard

## Inhaltsverzeichnis

1. Business Context  
2. Zielsetzung und Projektfokus  
3. Was das Projekt zeigt  
4. Datenbasis  
5. Datenaufbereitung und Reporting-Architektur  
6. KPI-Logik und Modellierungsansatz  
7. Dashboard-Struktur  
8. Analytische Möglichkeiten  
9. Zentrale Analyseergebnisse (kompakt)  
10. Operativer Mehrwert  
11. Validierung und Datenqualität  
12. Limitationen  
13. Erweiterungen  
14. Fazit  

---

## 1. Business Context

Dieses Projekt bildet einen praxisnahen BI-Workflow für operative Retail-Analysen ab.

Ein internationaler Retailer betreibt stationäre Stores in mehreren Ländern sowie einen ergänzenden Online-Kanal.  
Mit wachsender Marktpräsenz entstehen typische Herausforderungen im Reporting:

- starke Unterschiede in der Performance zwischen Ländern und einzelnen Stores  
- große Varianz in der Flächeneffizienz  
- uneinheitliche Entwicklung im Sortiment  
- fehlende Vergleichbarkeit von Kennzahlen über Märkte hinweg  

In der Praxis führt das dazu, dass:

- ineffiziente Stores nicht eindeutig identifiziert werden können  
- strukturelle Unterschiede (z. B. Marktgröße) mit operativen Problemen verwechselt werden  
- Entscheidungen auf Basis isolierter Kennzahlen statt konsistenter Analysen getroffen werden  

**Zentrale Herausforderung:**  
Es fehlt eine konsistente Daten- und Reportingbasis, um relevante Abweichungen systematisch zu erkennen, einzuordnen und zu priorisieren.

---

## 2. Zielsetzung und Projektfokus

Ziel des Projekts ist der Aufbau einer konsistenten Reporting- und Analysebasis, die:

- operative Daten aus verschiedenen Quellen integriert  
- Kennzahlen strukturiert und nachvollziehbar abbildet  
- Vergleiche zwischen Ländern, Stores und Sortiment ermöglicht  
- relevante Abweichungen von rein strukturellen Unterschieden trennt  

Im Fokus steht die Frage:

**Wie lassen sich operative Retail-Daten so aufbereiten, dass daraus belastbare Analysen und fundierte Entscheidungen entstehen?**

---

## 3. Was das Projekt zeigt

Im Projekt wird gezeigt, wie:

- eine strukturierte Datenpipeline (Raw → Clean → Reporting) aufgebaut wird  
- eine SQL-basierte Reporting-Schicht entwickelt wird  
- konsistente und fachlich sinnvolle KPIs definiert werden  
- Benchmark- und Gap-Logiken zur Performance-Bewertung eingesetzt werden  
- ein Dashboard für operative Analysen konzipiert wird  

Der Schwerpunkt liegt bewusst auf **Datenaufbereitung, KPI-Logik und Analysefähigkeit**, nicht auf reiner Visualisierung.

---

## 4. Datenbasis

Verwendet wurden mehrere CSV-Dateien mit Retail-Daten zu:

- Kunden  
- Produkten  
- Verkäufen  
- Stores  

Die Daten bilden einen vereinfachten, aber realistischen operativen Datensatz ab.

Die Verarbeitung erfolgt in mehreren Stufen:

- Import in Raw-Tabellen  
- Bereinigung und Strukturierung in Clean-Tabellen  
- Aufbau einer Reporting-Schicht  

---

## 5. Datenaufbereitung und Reporting-Architektur

### 5.1 Datenaufbereitung (SQL)

Für jede Datenquelle wurde ein separates SQL-Skript erstellt:

- `customers_load.sql`  
- `products_load.sql`  
- `sales_load.sql`  
- `stores_load.sql`  

Diese übernehmen:

- Aufbau von Raw-Tabellen  
- Erstellung bereinigter Zieltabellen  
- Typisierung und Bereinigung  
- Validierungen (Duplikate, Schlüssel, Plausibilität)  

---

### 5.2 Reporting-Schicht

Die Reporting-Logik ist über mehrere Views organisiert:

- `v_sales_base`  
- `v_sales_enriched`  
- `v_product_performance`  
- `v_store_performance`  
- `v_sales_trend_monthly`  

Ziel dieser Struktur:

- Trennung von Datenbasis, KPI-Logik und Reporting  
- Wiederverwendbarkeit der Logik  
- klare analytische Ebenen  

---

## 6. KPI-Logik und Modellierungsansatz

Die KPI-Logik ist zweistufig aufgebaut:

### SQL-Ebene
- stabile Grundkennzahlen (Revenue, Cost, Profit, Units)  
- vorberechnete Aggregationen  
- saubere Datenbasis  

### Power BI
- kontextabhängige Kennzahlen  
- Benchmarks und Median-Vergleiche  
- Gap-Logik (z. B. Revenue/m² Gap, Margin Gap)  

---

### Zentrale KPIs

- Revenue  
- Profit  
- Units Sold  
- Orders  
- Profit Margin  
- Revenue per m²  
- Median Revenue per m²  

### Analyse-KPIs

- Revenue per m² Gap  
- Profit Margin Gap %  
- Underperforming Subcategories  
- Revenue Share from Underperformance  

**Wichtig:**  
Alle Bewertungen erfolgen **relativ (Benchmark-basiert)** und ermöglichen damit eine vergleichbare Analyse über unterschiedliche Kontexte hinweg.

---

## 7. Dashboard-Struktur

Das Dashboard ist in fünf Analysebereiche unterteilt:

- Executive Overview  
- Product Performance  
- Store Performance  
- Sales Trend  
- Underperformance Analysis  

Jede Seite adressiert eine spezifische Fragestellung und ermöglicht gezielte Analysen.

---

## 8. Analytische Möglichkeiten

Das Dashboard ermöglicht unter anderem:

- Vergleich von Umsatz, Profit und Volumen über die Zeit  
- Analyse von Ländern und Stores nach Effizienz (Revenue/m²)  
- gezielte Identifikation von ineffizienten Stores  
- Bewertung von Sortimenten nach Umsatz und relativer Profitabilität  
- Benchmark-basierte Performance-Analyse  
- Trennung von relevanten Abweichungen und rein strukturellen Effekten  

---

## 9. Zentrale Analyseergebnisse (kompakt)

### Gesamtbild
- Performance wird primär durch **Volumen und Effizienz** bestimmt  
- Margen sind weitgehend stabil (~58–60%), wodurch Unterschiede hauptsächlich auf Nachfrage und Auslastung zurückzuführen sind  

---

### Sales Trends
- Wachstum ist überwiegend volumengetrieben  
- Profit entwickelt sich proportional zum Umsatz  
- deutliche Saisonalität sichtbar  
- keine strukturelle Effizienzsteigerung erkennbar  

---

### Länder
- USA zeigt hohe absolute Performance, die primär volumengetrieben ist  
- Canada weist die höchste Flächeneffizienz auf und ist damit produktiver als größere Märkte  
- Australia zeigt geringere und volatilere Performance, was auf schwächere Nachfrage und geringere Skalierung hindeutet  

---

### Stores
- starke Unterschiede in Revenue/m²  
- Margen konstant → Unterschiede entstehen primär durch Nachfrage  

**Beispiel:** Northern Territory  
→ sehr geringe Auslastung bei stabiler Marge  
→ klares Nachfrage- bzw. Standortproblem  

---

### Ineffizienztreiber
- große Fläche bei geringer Nachfrage  
- fehlende Skalierung großer Stores  
- lokale Unterschiede dominieren gegenüber Länderunterschieden  

---

### Sortiment
- große Kategorien treiben Umsatz primär über Volumen  
- kleinere Kategorien weisen teilweise höhere Margen auf  

→ struktureller Trade-off zwischen Volumen und Marge  

---

## 10. Operativer Mehrwert

Das Dashboard wird konkret genutzt, um:

- ineffiziente Stores systematisch zu identifizieren  
- Performance-Unterschiede zwischen Märkten korrekt einzuordnen  
- strukturelle und operative Probleme zu trennen  
- Maßnahmen gezielt auf Stores, Märkte oder Sortimentsbereiche mit tatsächlichem Handlungsbedarf zu fokussieren  

Typische Anwendung:

- Analyse von Stores mit niedriger Flächenauslastung  
- Bewertung von Standort- und Nachfrageeffekten  
- Priorisierung von Optimierungsmaßnahmen  

---

## 11. Validierung und Datenqualität

- Vergleich von Raw- und Clean-Daten  
- Duplikatkontrollen  
- Validierung von Schlüsseln  
- Plausibilitätsprüfungen  

Ziel dieser Prüfungen ist es, eine konsistente und belastbare Grundlage für KPI-Berechnung und Reporting sicherzustellen.

---

## 12. Limitationen

- vereinfachte Datenstruktur  
- keine vollständige Datumsdimension  
- Online nicht sinnvoll mit m² vergleichbar  
- Benchmark-Logik kontextabhängig  
- Daten sind synthetisch erzeugt, bilden jedoch typische operative Retail-Strukturen realitätsnah ab  

---

## 13. Erweiterungen

- Aufbau einer Datumsdimension  
- Drillthrough-Analysen für Stores und Kategorien  
- Erweiterung um Kundenanalysen  
- Integration von Maßnahmen-Tracking  

---

## 14. Fazit

Das Projekt zeigt den Aufbau einer vollständigen Reporting-Lösung für operative Daten:

- von Rohdaten zu einer strukturierten Datenbasis  
- von Basiskennzahlen zu konsistenter KPI-Logik  
- von isolierten Kennzahlen zu vergleichbaren Analysen  

**Zentrale Erkenntnis:**

Operative Performance wird primär durch Nachfrage und Flächeneffizienz bestimmt – nicht durch Margenunterschiede.

Das Projekt zeigt damit, wie operative Daten systematisch in strukturierte Analysen und belastbare Entscheidungsgrundlagen überführt werden können.