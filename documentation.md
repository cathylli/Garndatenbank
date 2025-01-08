# Inhalt
- [1 Design und konzeptioneller Entwurf](#1-design-und-konzeptioneller-entwurf)
  - [1.1 Anwendungsbereich](#11-anwendungsbereich)
  - [1.2 Motivation](#12-motivation)
  - [1.3 Anforderungserhebung](#13-anforderungserhebung)
  - [1.4 ER-Diagramm und Kurzerläuterung](#14-er-diagramm-und-kurzerläuterung)
- [2 Implementierung](#2-implementierung)
  - [2.1 Normalisierung](#21-normalisierung)
  - [2.2 Relationsschema](#22-relationsschema)
  - [2.3 SQL-Dump File](#23-sql-dump-file)
    - [2.3.1 Constraints](#231-constraints)
    - [2.3.2 Erhebung der Datensätze](#232-erhebung-der-datensätze)
- [3 Datenbanknutzung](#3-datenbanknutzung)
  - [3.1 Rollenkonzepte und Rechte](#31-rollenkonzepte-und-rechte)
  - [3.2 Beispielabfragen und Views](#32-beispielabfragen-und-views)
- [4 Erweiterbarkeit und Erkenntnisse](#4-erweiterbarkeit-und-erkenntnisse)
- [Quellen](#quellen)


# 1 Design und konzeptioneller Entwurf
<small>Autor: Ngoc Anh Anna Tran</small>
  
Einleitung: 

Unsere Garndatenbank ist im Rahmen des Moduls Datenbanken im Wintersemester 2024/25 entstanden. Sie dient dazu, eine Plattform oder ein System zu unterstützen, das Benutzern ermöglicht, Garne zu katalogisieren, beispielsweise nach Herstellern, Materialzusammensetzung und empfohlenen Nadelstärken. Außerdem können Anleitungen organisiert, Benutzer verwaltet und Projekte verfolgt werden.

Die Dokumentation ist in vier Punkte unterteilt:

Design und konzeptioneller Entwurf:
Dieser Abschnitt umfasst den Anwendungsbereich (1.1), die Motivation hinter dem Projekt (1.2), die Anforderungserhebung (1.3) sowie die Entwicklung unseres ER-Diagramms mit einer kurzen Erläuterung (1.4).

Implementierung:
Hier geht es um die Daten-Normalisierung (2.1), das Relationsschema (2.2) und das SQL-Dump-File (2.3). Unterpunkt 2.3.1 behandelt Constraints, während 2.3.2 die Erhebung der Datensätze thematisiert.

Datenbanknutzung:
In diesem Teil werden die Rollenkonzepte und die Rechteverwaltung (3.1) sowie Beispielabfragen und Views (3.2) vorgestellt.

Erweiterbarkeit und Erkenntnisse:
Abschließend werden die Erweiterbarkeit der Datenbank und die gewonnenen Erkenntnisse beleuchtet. Die Dokumentation schließt mit einem Quellenverzeichnis.

## 1.1 Anwendungsbereich 
<small>Autor: Ngoc Anh Anna Tran</small>

Einsatzgebiet der Garndatenbank:

Die Datenbank kann verschiedene Einsatzmöglichkeiten bieten. Sie könnte als Online-Datenbank für Hobbynutzer dienen, die ihre Projekte und Materialien digital organisieren möchten.
Gleichzeitig könnte sie auch als ein Backend für eine App, die Garnempfehlungen und Anleitungen basierend auf Benutzerpräferenzen anbietet, funktionieren. Sie eignet sich zudem als Plattform, die Garnliebhabern ermöglicht, ihre Herzensprojekte zu teilen oder für Benutzer, die nach Inspiration suchen.

Mithilfe der Garndatenbank findet man passende Anleitungen in Abhängigkeit gewünschter Filterkriterien. Darüber hinaus können Garne und Anleitungen mit hochgeladenen Projekten anderer Benutzer in Verbindung gebracht werden. So können Strick- und Häkelbegeisterte sich Inspiration und Referenzen einholen. Sie speichert also Garne, Anleitungen und Projekte von Benutzern.

## 1.2 Motivation
<small>Autor: Ngoc Anh Anna Tran</small>

Das Ziel unserer Datenbank ist der Fokus auf eine detaillierte und strukturierte Verwaltung von Daten rund um Handarbeitsprojekte.
Als Gruppe haben wir uns darauf geeinigt, für dieses Projekt etwas Kreatives zu erschaffen. Um die Datenbank so realistisch wie möglich zu gestalten, haben wir darauf geachtet, reale Bezeichnungen zu verwenden, wie beispielsweise die außergewöhnlichen Herstellerfarbbezeichnungen. Uns war es wichtig, die Datenbank umfassend zu gestalten, sodass alle relevanten Funktionen für den Benutzer enthalten sind.

## 1.3 Anforderungserhebung
<small>Autor: Mariia Lamberg</small>

Die Formulierung von Anforderungen ist ein entscheidender Schritt bei der Erstellung der Datenbank. Durch eine Anforderungserhebung erhält man mehr Klarheit über die Ziele der Datenbank und gewinnt ein besseres Verständnis dafür, welche Elemente im ER-Diagramm enthalten sein sollen und was optimiert werden kann. Hier sind die grundlegenden Anforderungen an unsere Datenbank: 

- Jede Anleitung hat einen bestimmten Schwierigkeitsgrad, Titel, eine Größenrange, Bewertungen, Garnempfehlungen, zu verbrauchende Garnmenge (Abhängig von der Größe), Designer, PDF-Anleitung, Kategorie (Pullover, Strickjacke, Mütze, Accessoire, usw.), Handwerkstechnik (stricken, häkeln), Beispielbilder
- Jedes von Benutzern hochgeladene Projekt verweist auf eine Anleitung und das verwendete Garn
- Jedes Projekt hat eine Beschreibung, einen Titel, Fotos, Status (abgeschlossen oder noch in Bearbeitung)
- Nicht jede Nadelstärke kann für jede Anleitung genutzt werden.
- Jedes Projekt benötigt eine bestimmte Garnmenge.
- Für jede Anleitung wird eine bestimmte Nadelstärke benötigt.
- Jedes Projekt kann mit verschiedenen Farben durchgeführt werden.
- Jede Anleitung kann auf verschiedenen Quellen zu finden sein.
- Jeder Nutzer muss sich registrieren und bekommt eine Nutzer-ID.
- Jeder Nutzer muss persönliche Daten wie: Name, Alter, Geschlecht, E-Mail, Passwort angeben.
- Jede Anleitung wurde von einem Autor/Designer geschrieben
- Benutzer laden eigene Projekte hoch
- Benutzer kaufen Anleitungen
- Anleitungen können mehrere Garne empfehlen
- Ein Garn hat einen Hersteller, einen Namen, Preis, Lauflänge pro 50g, empfohlene Nadelstärke, Materialzusammensetzung und kann verschiedene Farben haben

Während des Entwicklungsprozesses des ER-Diagramms und Analyse der gesammelten Anforderungen wurden nicht alle Attribute und Beziehungen übernommen, einige davon wurden als überflüssig oder nicht relevant eingestuft und daher weggelassen.  

Für die Anleitungen wurden die grundlegende Attribute übernommen. Auf die Größenrange, zu verbrauchte Garnmenge, Bewertungen, PDF-Anleitungen, Beispielbilder und Quellen wurde jedoch verzichtet.  Es wurde außerdem entschieden, dass keine Informationen zu Alter und Geschlecht der Benutzer erforderlich sind und daher nicht “erfasst” werden müssen. Bei den Projekten wurde auf die Einbindung von Fotos verzichtet. Ebenso wurde die Möglichkeit, Anleitungen direkt zu kaufen, nicht umgesetzt. 

## 1.4 ER-Diagramm und Kurzerläuterung
<small>Autor: Mariia Lamberg</small>


Das ist eine finale Version des ER-Diagramm für das Projekt, die nach allen nötigen Anpassungen erstellt wurde. Das Ziel des Modells ist es, die Struktur der Datenbank zu erklären und die Verknüpfungen zwischen den Entitäten anschaulich darzustellen. 

![ER-Modell final](sources/ER-Modell_final.png)

Hier sind die zentralen Entitäten beschrieben und die problematischen Stellen erläutert. 

Entität *Anleitungen*

Eines der wichtigsten Ziele unserer Datenbank ist, die passenden Anleitungen nach unterschiedlichen Kriterien/Filtern zu finden. Die Entität *Anleitung* speichert Informationen wie *Titel*, *Technik*, *Kategorie* und *Schwierigkeitsgrad*. Anleitungen können mehrere Garne empfehlen, wobei die Beziehung *Garn verwendet in Anleitung* die Verknüpfung zwischen den zentralen Entitäten *Anleitung* und *Garn* bildet. *Anleitungs ID* dient als Primärschlüssel.

Entität *Garn*

Jedes Garn wird durch die *Garn ID* eindeutig identifiziert und unterscheidet sich im *Namen*, *Preis*, *Lauflänge* und der *Materialzusammensetzung*. Darüber hinaus wird auch die Information über den *Hersteller* gespeichert. 

Entitäten *Farbgebung* und *Farbzeichnung*

Eine Herausforderung bestand darin, dass jeder Hersteller eigene Farbbezeichnungen verwendet. Die Entität *Farbgebung* ermöglicht es, das Problem zu lösen. Die Herstellerfarbbezeichnungen wurden durch die Farben aus der Tabelle *Farbgebung* kategorisiert. Die Nutzer der Datenbank können die Garne direkt anhand der standardisierten Farben (rot, grün usw.) suchen. 

Entitäten *Projekte* und *Benutzer*

Jeder Benutzer registriert sich mit seinem *Namen*, *Benutzernamen*, *E-mail Adresse* und *Passwort*. Jeder Benutzer kann dann die Projekte erstellen. Jedes  *Projekt* basiert auf einer *Anleitung* und beinhaltet Informationen über das verwendete *Garn*. Es sollte an dieser Stelle noch angemerkt werden, dass die Projekte mit Garnen gefertigt werden können, die nicht direkt aus den Empfehlungen der Anleitungen stammen.

# 2 Implementierung

## 2.1 Normalisierung
<small>Autor: Lisa Ayimah</small>

Die Normalisierung ist ein Konzept des Datenbankentwurfs, das darauf abzielt, Redundanzen zu vermeiden und die Datenkonsistenz zu gewährleisten. Sie ist ein strukturierter Prozess, bei dem Tabellen und ihre Attribute in eine Form gebracht werden, die den Prinzipien des Datenbankdesigns und der Effizienz entspricht.

In unserer Datenbank wurde die Normalisierung durchgeführt, um die dritte Normalform (3NF) zu erreichen.
1.	Normalform
-	Alle Attribute müssen atomar (keine Mehrfachwerte) und eine nicht weiter zerlegbare Dateneinheit sein

Tabelle Projekt:
![1. NF Projekt](sources/1._NF_Projekt.png)
--> Jedes Attribut ist atomar, jedoch sind unzählige Redundanzen vorhanden.


2.	Normalform 
-	Die erste Normalform ist erfüllt
-	Jedes Nicht-Schlüsselattribut ist von jedem Schlüsselkandidaten vollständig funktional abhängig

Tabelle Projekt:
![2. NF Projekt](sources/2._NF_Projekt.png)

Tabelle Farbbezeichnung:
![2. NF Farbbezeichnung](sources/2.NF_Farbbezeichnung.png)

Tabelle Projekt_Garnmenge:
![2. NF Projekt_Garnmenge](sources/2._NF_Projekt_Garnmenge.png)
--> Jetzt wird auch die 2. Normalform erfüllt, jedoch ist der Benutzername transitiv abhängig von der Projekt_Nr.. Somit muss Benutzer in einer zusätzlichen Tabelle ausgelagert werden.


3.	Normalform
-	Die zweite Normalform ist erfüllt
-	Jedes Nicht-Schlüssel-Attribut ist von keinem Primärschlüssel transitiv abhängig ist. 

Tabelle Projekt:
![3. NF Projekt](sources/3._NF_Projekt.png)

Tabelle Farbbezeichnung:
![3. NF Farbbezeichnung](sources/3._NF_Farbbezeichnung.png)

Tabelle Benutzer:
![3. NF Benutzer](sources/3._NF_Benutzer.png)

Tabelle Projekt_Garnmenge:
![3. NF Projekt_Garnmenge](sources/3._NF_Projekt_Garnmenge.png)


## 2.2 Relationsschema & Datenbankschema
<small>Autor: Lisa Ayimah</small>

Nach dem Abschluss der Normalisierung, haben wir uns dem Relationsschema und anschließend dem Datenbankschema gewidmet. 

Das Relationsschema zeigt die Struktur der Tabellen und ihre Beziehungen zueinander. Es bildet die Grundlage für die physische Datenbankstruktur und beschreibt, wie Entitäten, Attribute und Beziehungen aus dem ER-Modell in Tabellen umgesetzt werden. Ziel dabei ist es, die logische Struktur der Daten effizient und konsistent zu gestalten und auf die spätere Implementierung vorzubereiten.

Garn-Datenbank Relationsschema:
![Relationsschema](sources/Relationsschema.png)


Das ursprüngliche Relationsschema bildet die Entitäten, Attribute und Beziehungen der Garn-Datenbank in logischer Form ab. Mit dem Datenbankschema wurde dieses Relationsschema in konkrete Tabellen umgesetzt, wobei auch technische Details wie Datentypen, Primärschlüssel, Fremdschlüssel und Constraints definiert wurden. Dies sorgt für die Implementierbarkeit und die Einhaltung der Datenbankanfor-derungen. 
Zusätzlich wurden Tabellen neu hinzugefügt und einige angepasst, um die Datenstruktur zu optimieren.

Neu hinzugefügte Tabellen:
![Neue Tabellen](sources/Neue_Tabellen.png)


Veränderte Tabellen:
![Garn_id](sources/Garn_id.png)

- Hersteller wird Garn hinzugefügt, welches als Fremdschlüssel auf die Tabelle Hersteller verweist 
- direkte Verknüpfung jedes Garns mit einem spezifischen Hersteller

![Garn & Hersteller](sources/Garn_+_Hersteller.png)

![Farbgebung](sources/Farbgebung.png)
- Farbgebung bleibt erhalten, Farbe wurde zu Farbnamen umbenannt
- Nun in verbindung mit Herstellerfarbbezeichung, um allgemeine Farbnamen aus mit herstellerspezifischen Farbbezeichnungen zu kombinieren 

![Farbgebung & HFB](sources/Farbgebung_+_HFB.png)

![Nadelstärken](sources/Nadelstärken.png)
- Wird jetzt sowohl für Garne (Garn_Nadelstärken) als auch für Anleitungen (Anleitung_Nadelstärken) verwendet
![Nadelstärken & Anleitung](sources/Nadelstärken_+_Anleitung.png)

![Projekt_Garn](sources/Projekt_Garn.png)
- Garn_id wurde entfernt
- Optimiert durch die Verknüpfung mit Herstellerfarbbezeichnung, um Farbinformationen auf Projektebene einzubeziehen
![Projekt_Garn & HFB](sources/Projekt_Garn_+_HFB.png)



**Contraints und Beziehungen**

<b>Fremdschlüssel:</b>
Definiert für fast alle Tabellen, um die Datenintegrität sicherzustellen.
- Bsp.: Hersteller und Material sind durch Fremdschlüssel in den Tabellen Garn und Materialzusammensetzung eingebunden

<b>Contraints</b>
- CHECK-Constraints:
  - sorgen für valide Wertebereiche</bold>
  - Beispiele:
    - Technik (Anleitung): Nur die Werte stricken oder häkeln sind erlaubt.
    - Schwierigkeitsgrad (Anleitung): Nur Werte von 1 bis 5 sind zulässig.
    - Vollendet (Projekt): Nur True oder FALSE zulässig
    - Nadelstärke (Garn_Nadelstärken): Darf nur einen positiven Wert haben

<b>ON DELETE / ON UPDATE:</b>
Für die Konsistenz der Datenbank wurden spezifische Aktionen definiert:

  - ON DELETE CASCADE:
    - Beim Löschen eines Eintrags in Garn werden alle zugehörigen Einträge in der Tabelle Materialzusammensetzung ebenfalls gelöscht.
    - Beim Löschen eines Eintrags in Projekt, werden alle zugehörigen Einträge in Projekt:_Garn und Projekt_Anleitung gelöscht.

  - ON DELETE SET NULL:
    - Bei der Löschung eines  Eintrags in Anleitung wird der zugehörige Eintrag in der Tabelle Projekt auf NULL gesetzt.
    - Bei der Löschung eines Eintrags in Kategorie wird der zugehörige Eintrag in der Tabelle Anleitung auf NULL gesetzt.

  - ON UPDATE CASCADE:
    - Wenn der Primärschlüssel (Hersteller_ID) in der Tabelle Hersteller geändert wird, passen sich die entsprechenden Fremdschlüssel in der Tabelle Garn automatisch an.
    - Wenn ein Primärschlüssel (Farbgebungs_ID) in der Tabelle Farbgebung geändert wird, passen sich die entsprechenden Fremdschlüssel in der Tabelle Herstellerfarbbezeichnung automatisch an.



## 2.3 SQL-Dump File
<small>Autor: Catharina Hoppensack</small>

Wichtig für die Migration oder Sicherung einer Datenbank ist das Erstellen eines sogenannten Dump-Files. Es enthält SQL-Statements, die die Datenbank in der Form zum Zeitpunkt der Erstellung des Dump-Files festhält. Mit Ausführen der Statements, lässt sie sich so immer wieder neu erstellen (Postgresql  n.d.).
Für die Garndatenbank wurden keine Tools, wie pg_dump oder Ähnliches zur Erstellung der Dump-File verwendet, welche auf Basis einer existierenden Datenbank alle SQL-Statements zum Rekreieren dieser generiert. Lediglich die Datensätze, demzufolge die INSERT-Befehle, wurden mit Hilfe von ChatGPT erstellt.
Zu Beginn werden DROP-Befehle zum Löschen möglicher bereits vorhandener Tabellen ausgeführt. Diese stellen sicher, dass beim Erstellen von Tabellen keine Fehlermeldungen auftauchen, falls diese bereits existieren.

![Drop-Table-Befehle](sources/Drop-Table-Befehle.png)


Ist nun die Datenbank mit Sicherheit bereinigt, können die Tabellen erstellt werden. Damit die Dump-File ohne Komplikationen durchlaufen werden kann, spielt die Reihenfolge der CREATE-Befehle eine entscheidende Rolle. So können Tabellen, die andere Tabellen referenzieren, erst dann erstellt werden, wenn die referenzierten Tabellen existieren.

![Create-Table-Befehle-1](sources/Create-Table-1.png)
  
![Create-Table-Befehle-2](sources/Create-Table-2.png)
  
![Create-Table-Befehle-3](sources/Create-Table-3.png)

### 2.3.1 Constraints

SQL-Constraints dienen dazu, fehlerhafte Eingaben zu vermeiden, indem Regeln zur Überprüfung der Eingabe in den CREATE-Befehlen eingeführt werden (Fachoberschule IT n.d.). In der Tabelle _Anleitung_ wird beispielsweise mit dem Check-Contraint sichergestellt, dass in der Spalte _Technik_ keine weiteren Eingaben als ‚stricken‘ und ‚haekeln‘ erlaubt sind. Dadurch werden ebenso Rechtschreib- und Tippfehler vermieden.

![Constraint Check Technik IN](sources/Constraint-CHECK1.png)

Darüber hinaus wird in dieser Tabelle der Spalte _Schwierigkeitsgrad_ überprüft, dass nur Integer-Werte zwischen 1 und 5 gespeichert werden können.

![Constraint Check BETWEEN](sources/Constraint-CHECK2.png)

In der Tabelle _Benutzer_ sollen Benutzername und E-Mail einzigartig und eindeutig sein, also kein zweites Mal vorkommen dürfen. Dies wird durch den Zusatz UNIQUE sichergestellt. Ebenso dürfen die Felder nicht leer bleiben, was mit NOT NULL gekennzeichnet ist.

![Constraint UNIQUE](sources/Constraint-UNIQUE-NOTNULL.png)

Gibt es Fremdschlüssel in Tabellen, muss das Verhalten bei Löschung dessen in der Referenztabelle geregelt sein. Wird beispielsweise ein Benutzer in der Datenbank gelöscht, auf den in der Projekt-Tabelle referenziert wird, wird durch ON DELETE CASCADE sichergestellt, dass alle Datensätze mit dem Fremdschlüssel für diesen Benutzer auch in der Projekt-Tabelle gelöscht werden.

![Constraint ON DELETE CASCADE](sources/Constraint-ON_DELETE_CASCADE.png)

Weitere Constraints dieses Typs befinden sich in den Tabellen _Herstellerfarbbezeichnung_ (Garn), _Materialzusammensetzung_ (Garn), _Garn_Nadelstärke_ (Garn), _Anleitung_Garnempfehlung_ (Anleitung, Garn) und _Projekt_Garn_ (Projekt).  
Dies gilt nicht in der Projekt-Relation für das Löschen von Anleitungen. Existiert eine Anleitung nicht mehr, wird mit dem Constraint ON DELETE SET NULL in der Spalte für Anleitung der Projekt-Tabelle der Wert auf NULL gesetzt.

![Constraint ON DELETE SET NULL](sources/Constraint-ON_DELETE_SET_NULL.png)

Ein weiterer Constraint dieses Typs befindet sich in der Tabelle _Projekt_Garn_ (Farbbezeichnung). Wird ein Garn bzw. eine Herstellerfarbbezeichnung gelöscht, soll nicht das gesamte Projekt gelöscht werden.

### 2.3.2 Erhebung der Datensätze

Im nächsten Schritt werden die INSERT-Befehle zum Befüllen der Tabellen generiert. Die Datensätze sollten fiktiv, aber realistisch sein. Zur Erstellung dieser wurde ChatGPT als Hilfsmittel herangezogen. Zu diesem Zeitpunkt waren die Primärschlüssel noch als SERIAL definiert, also automatisch hochzählend. Daher generierte ChatGPT die Datensätze in den Beispielabbildungen ohne die Primärschlüssel  anzugeben. Dies wurde im späteren Verlauf angepasst, da andernfalls eine fehlerfreie Funktionsweise der Dump-Files nicht gewährleistet ist. Die Primärschlüssel werden als SERIAL teilweise mit großen Zahlensprüngen und zufällig zugewiesen, sodass beim Referenzieren in anderen Tabellen als Fremdschlüssel die Wahrscheinlichkeit groß ist, dass diese gar nicht existieren. Bei realen Datensätzen hätte dies Inkonsistenzen und fehlerhafte Relationen zur Folge.
  
Bei der Generierung der Datensätze wurden ChatGPT die CREATE-Befehle mitgegeben, damit es die Struktur der Datenbank versteht. Ferner wurde für jede einzelne Tabelle ein Prompt formuliert, welcher Anweisungen zum Umfang und eventuellen Spezifikationen der Datensätze beinhaltete. So wurde beispielsweise angegeben, dass 100 Datensätze für die Hersteller-Tabelle generiert werden sollten.
  
_Generiere mir 100 realistische Datensätze für Hersteller._

![Hersteller1](sources/Hersteller1.png)

Um die Datensätze weiter einzugrenzen, sollte es sich auf deutsche Hersteller beschränken.
  
_Wenn möglich, hätte ich gerne nur real existierende Hersteller aus Deutschland._

![Hersteller Deutschland](sources/Hersteller-DE.png)

Falls ChatGPT nicht den Erwartungen entsprochen hat, wurde dies im nächsten Prompt korrigiert. Ein Beispiel hierfür ist die Generierung der Datensätze für die Farbgebung.
  
_Generiere mir Datensätze für die Farbgebungstabelle. Es sollten alle Farbgebungen abgedeckt werden._

![Farbgebung 1](sources/Farbgebung1.png)

_Bitte streiche die Spezifikationen mit hell und dunkel._

![Farbgebung aktualisiert](sources/Farbgebung2.png)

Bei der Erstellung der Herstellerfarbbezeichnungen sollte darauf geachtet werden, dass diese zu den Farbgebungen passen. Die Herstellerfarbbezeichnung „Olivengrønn“ darf beispielsweise nicht mit der Farbgebung „rot“ in Relation stehen. Dies war zu Beginn ein großes Problem. So wurde versucht, Fehler zu vermeiden, indem die CREATE- und INSERT-Befehle für die Farbgebungstabelle im Prompt für die Generierung der Herstellerfarbbezeichnungen mit angegeben wurden.
  
![Farbgebungen falsch](sources/HF-falsch.png)

In diesem Beispiel ist die Farbgebungs-ID 7 „lila“. Die Herstellerfarbbezeichnung „Olivegrün“ ergibt in dieser Relation keinen Sinn. Im nächsten Prompt wurde auf das Problem hingewiesen. ChatGPT hat daher Herstellerfarbbezeichnungen gewählt, die identisch mit den Farbgebungsnamen waren.

![Herstellerfarbbezeichnung identisch wie Farbgebung](sources/HF-identisch.png)

Durch Angabe von Beispielen war es dann möglich, einigermaßen realistische und kreative Herstellerfarbbezeichnungen zu generieren.
  
_Ich möchte nicht, dass du dieselbe Farbbezeichnung wie in der Farbgebung-Tabelle benutzt. Du sollst dir Herstellerfarbbezeichnungen ausdenken, die realistisch sein könnten. Wenn eine Farbbezeichnung "düsterer Wald" sei, wäre die Farbgebung "grün", also mit der ID 4. Ein anderes Beispiel wäre "Schokolade" als Herstellerfarbbezeichnung. Die passende Farbgebung dazu wäre "braun" mit der ID 5._

![Herstellerfarbbezeichnung richtig](sources/HF-richtig.png)

Im letzten Schritt wurde mit ChatGPT für jede Tabelle einzeln die Primärschlüssel in den INSERT-Befehlen ergänzt.
  
# 3 Datenbanknutzung

## 3.1 Rollenkonzepte und Rechte
<small>Autor: Ngoc Anh Anna Tran</small>

Für die Datenbank haben wir vier verschiedene Benutzerrollen mit spezifischen Berechtigungen erstellt. Die Benutzer wurden über die HTW-Datenbank OCEAN angelegt und mit unterschiedlichen Rechten ausgestattet.

Um auf die Datenbank zu kommen, muss man folgenden Connection String auf PostgreSQL eingeben:  
>psql -U garndatenbank_final_enduser1 -h psql.f4.htw-berlin.de -p 5432 -d garndatenbank_final
Danach muss folgendes Passwort eingegeben werden:
>lkE0dhc9I

![User der Datenbank](sources/User.png)  


Projektadmin hat folgende Rechte:

- Berechtigung zum Erstellen von relationalen Tabellen und Views,
- Berechtigung, sich mit der Datenbank zu verbinden,
- Berechtigung, Tabellenstrukturen zu ändern,
- Berechtigung zum Abrufen, Einfügen, Ändern und Löschen von Daten in allen Tabellen

Enduser1 hat folgende Rechte:
  
- Berechtigung zum Abrufen, Einfügen, Ändern und Löschen von Daten in allen Tabellen,
- Berechtigung, alle Rechte weiterzugeben.
  
Enduser2 hat zunächst keine Rechte, bekommt dann vom projectadmin das Recht, alle Tabellen abzufragen.
  
Zusätzlich haben wir eine weitere Benutzerrolle erstellt. Unser Enduser3 hat nur ein Leserecht auf unsere Datenbank.
 
Die Abfragen und Befehle, Tests der Rechte sowie die Ergebnisse der verschiedenen User sind im Ordner "sources" unter "Rollenkonzepte und Rechteverwaltung" dokumentiert. Mit den Abfragen können die Rechte für die 4 Benutzer getestet werden.
  
Nach erstmaliger Verbindung zum Server kann mit den folgenden Befehlen und Passwörtern der User gewechselt werden:

- \c garndatenbank_final garndatenbank_final_projectadmin - Passwort: 4uJNxvYwv
- \c garndatenbank_final garndatenbank_final_enduser1 - Passwort: lkE0dhc9I
- \c garndatenbank_final garndatenbank_final_enduser2 - Passwort: OqTzTUvKt
- \c garndatenbank_final garndatenbank_final_enduser3 - Passwort: TKo0dJXQK
  
|User|Kommandozeile|Passwort|
--------|--------|--------|
|Projektadmin|\c garndatenbank_final garndatenbank_final_projectadmin|4uJNxvYwv|
|Enduser 1|\c garndatenbank_final garndatenbank_final_enduser1|lkE0dhc9I|
|Enduser 2|\c garndatenbank_final garndatenbank_final_enduser2|OqTzTUvKt|
|Enduser 3|\c garndatenbank_final garndatenbank_final_enduser3|TKo0dJXQK|
  
## 3.2 Beispielabfragen und Views
<small>Autoren: Ngoc Anh Anna Tran, Lisa Ayimah, Catharina Hoppensack</small>
  
**View 1**
>CREATE VIEW BenutzerOhneProjekt AS  
>SELECT Benutzer_id, Benutzer.Vorname, Benutzer.Nachname, Benutzer.e_mail, Benutzer.benutzername  
>FROM Benutzer  
>LEFT JOIN Projekt ON Benutzer.Benutzer_id = Projekt.Benutzer WHERE Projekt.Projekt_id IS NULL; 

>>**Beispielabfrage:**  
>>SELECT * FROM BenutzerOhneProjekt  
>>WHERE Vorname LIKE 'J%';

  
**View 2**  
>CREATE VIEW GarneFürAnleitung AS 
>SELECT Anleitung.Titel AS Anleitung, Hersteller.Name AS Garnhersteller, Garn.Name AS Garnname 
>FROM Anleitung_Garnempfehlung 
>JOIN Garn ON Garn.Garn_id = Anleitung_Garnempfehlung.Garn 
>JOIN Anleitung ON Anleitung_Garnempfehlung.Anleitung = Anleitung.Anleitung_id 
>JOIN Hersteller ON Hersteller.Hersteller_id = Garn.Hersteller;
  
>>**Beispielabfragen:**  
>>SELECT Garnname, Garnhersteller  
>>FROM GarneFürAnleitung  
>>WHERE Anleitung = 'Häkel-Socken für Kinder';
  
>>SELECT * FROM GarneFürAnleitung  
>>WHERE Anleitung ILIKE '%schal%';
  
  
**View 3**
>CREATE VIEW GarnUebersicht AS  
>SELECT g.garn_id, g.name AS Garnname, h.name AS Herstellername, g.preis, g.lauflänge   
>FROM Garn g  
>JOIN Hersteller h ON g.Hersteller = h.Hersteller_id  
>ORDER BY h.Name, g.Name;

>>**Beispielabfrage:**  
>>SELECT * FROM GarnUebersicht  
>>WHERE Herstellername = 'Prym';
  
**View 4**
  
>CREATE VIEW Projektuebersicht AS  
>SELECT p.Projekt_id, b.Vorname, b.Nachname, b.Benutzername, p.Titel AS >Projekt_Titel, p.vollendet, g.Name AS Garnname, hfb.Farbbezeichnung, h.Name AS >Hersteller, pg.Menge AS Verwendete_Menge, a.Anleitung_ID, a.Titel AS Anleitung
>FROM Projekt p  
>JOIN Projekt_Garn pg ON p.Projekt_id = pg.Projekt  
>JOIN Herstellerfarbbezeichnung hfb ON pg.Farbbezeichnung = hfb.Farb_id  
>JOIN Garn g ON hfb.Garn = g.Garn_id  
>JOIN Hersteller h ON g.Hersteller = h.Hersteller_ID  
>JOIN Benutzer b ON b.Benutzer_id = p.Benutzer
>JOIN Anleitung a ON a.Anleitung_ID = p.Anleitung
>ORDER BY p.Titel, h.Name, g.Name;
  
>>**Beispielabfragen:**  
>>SELECT Projekt_Titel, Garnname, Farbbezeichnung  
>>FROM Projektuebersicht WHERE Garnname = 'Soft Bamboo';
  
>>SELECT * FROM Projektuebersicht  
>>WHERE vollendet = true;
  
>>SELECT * FROM Projektuebersicht  
>>WHERE vollendet = false;
  
# 4 Erweiterbarkeit und Erkenntnisse
<small>Autor: Catharina Hoppensack</small>

Für die Möglichkeit des sicheren Logins, ist die Erweiterung eines gehashten Passwortes in der Benutzer-Tabelle erforderlich. In der Realisierung eines echten Webinterfaces für Benutzer, müsste dies ergänzt werden.  
Um Missbrauch der Eingabefelder zu vermeiden, wäre ein Constraint, der die zulässige Zeichenanzahl für Benutzernamen usw. regelt ebenfalls sinnvoll. 
   
Damit die Datenbank ihrem Zweck der Inspiration und des Austausches gerecht wird, muss sie mit der Möglichkeit zur Speicherung von Bilddateien ergänzt werden. So können Benutzer beispielsweise ihre Projekte fotografisch dokumentieren. Ebenso könnte es die Möglichkeit geben, für jedes Garn und dessen spezifischer Farben Abbildungen zu speichern oder zu referenzieren.
  
Eine weitere sinnvolle Erweiterung wäre die Möglichkeit, Anleitungen käuflich zu erwerben und als PDF-Dokumente mit den entsprechenden Inhalten zu speichern.
  
Das User Interface könnte bei der Erstellung eines Projektes folgendermaßen aussehen:

![Frontend Mockup](sources/Frontend_Mockup_Garndatenbank.png)
  
Der Benutzer wird aufgefordert den Titel, die verwendete Anleitung und das verwendete Garn in entsprechender Menge anzugeben. In der Datenbank wird in der Tabelle _Projekt_Garn_ nur die Herstellerfarbbezeichnung gespeichert, um Redundanzen zu vermeiden und da diese in Abhängigkeit zur Garn-ID steht. Nach Auswahl des Garnnamens werden somit für die Auswahl der Farbe nur die Herstellerfarbbezeichnungen angezeigt, die es für dieses Garn gibt.
  
>SELECT h.Farbbezeichnung FROM Garnuebersicht g  
>JOIN Herstellerfarbbezeichnung h on g.garn_id = h.garn  
>WHERE g.garnname = 'Kamelhaar Luxe';  

# Quellen
Fachoberschule IT (n.d.), “SQL Constraints”, https://www.fosit.de/sql-constraints (letzter Zugriff am 30.12.24).
  
Postgresql (n.d), „25.1. SQL DUMP“, https://www.postgresql.org/docs/current/backup-dump.html (letzter Zugriff am 30.12.24).
  


