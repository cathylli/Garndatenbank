## Inhalt
<ul>
  <li><a href="#1-design-und-konzeptioneller-entwurf">1 Design und konzeptioneller Entwurf</a></li>
  <ul>
    <li><a href="#11-ziele">1.1 Ziele</a></li>
    <li><a href="#12-anforderungen">1.2 Anforderungen</a></li>
  </ul>
  <li><a href="#2-implementierung">2 Implementierung</a></li>
  <ul>
    <li><a href="#21-technologische-grundlagen">2.1 Technologische Grundlagen</a></li>
    <li><a href="#22-frameworks">2.2 Frameworks</a></li>
  </ul>
  <li><a href="#3-datenbanknutzung">3 Datenbanknutzung</a></li>
  <li><a href="#4-erweiterbarkeit-und-erkenntnisse">4 Erweiterbarkeit und Erkenntnisse</a></li>
  <li><a href="#quellen">Quellen</a></li>
</ul>

<div style="border-radius: 10px; padding: 1em; background: lightgray; width: 100%; border: 1px solid gray;">
    <div><strong>Beispiel eines Inhaltsverzeichnisses</strong></div>
    <div style="text-indent: 0px;">1 Überschirft 1</div>
    <div style="text-indent: 0px;">2 Überschrift 2</div>
    <div style="text-indent: 20px;">2.1 Überschrift Gliederung 1.1</div>
    <div style="text-indent: 20px;">2.2 Überschrift Gliederung 1.1</div>
    <div style="text-indent: 40px;">2.2.1 Überschrift Gliederung 1.1.1</div>
    <div style="text-indent: 40px;">2.2.2 Überschrift Gliederung 1.1.1</div>
    <div style="text-indent: 40px;">2.2.3 Überschrift Gliederung 1.1.1</div>
    <div style="text-indent: 20px;">2.3 Überschrift Gliederung 1.1</div>
    <div style="text-indent: 20px;">2.4 Überschrift Gliederung 1.1</div>
    <div style="text-indent: 0px;">3 Überschrift 3</div>
    <div style="text-indent: 0px;">4 Überschrift 4</div>
</div>


## Inhalt  
[1 Design und konzeptioneller Entwurf](#1-design-und-konzeptioneller-entwurf)  
  [1.1 Anwendungsbereich](#1.1-anwendungsbereich)
[2 Implementierung](#2-implementierung)  
[3 Datenbanknutzung](#3-datenbanknutzung)  
[4 Erweiterbarkeit und Erkenntnisse](#4-erweiterbarkeit-und-erkenntnisse)  
[Quellen](#quellen)

# 1 Design und konzeptioneller Entwurf

## 1.1 Anwendungsbereich

## 1.2 Motivation

## 1.3 Anforderungserhebung

## 1.4 ER-Diagramm und Kurzerläuterung

# 2 Implementierung

## 2.1 Normalisierung

## 2.2 Relationsschema

## 2.3 SQL-Dump File

Wichtig für die Migration oder Sicherung einer Datenbank ist das Erstellen eines sogenannten Dump-Files. Es enthält SQL-Statements, die die Datenbank in der Form zum Zeitpunkt der Erstellung des Dump-Files festhält. Mit Ausführen der Statements, lässt sie sich so immer wieder neu erstellen (postgresql  n.d.).
Für die Garndatenbank wurden keine Tools, wie pg_dump oder Ähnliches zur Erstellung der Dump-File verwendet. Lediglich die Generierung der Datensätze, demzufolge der INSERT-Befehle, wurden mit Hilfe von ChatGPT erstellt.
Zu Beginn werden DROP-Befehle zum Löschen möglicher bereits vorhandener Tabellen ausgeführt. Diese stellen sicher, dass beim Erstellen von Tabellen keine Fehlermeldungen auftauchen, falls diese bereits existieren.

![Drop-Table-Befehle](sources/Drop-Table-Befehle.png)


Ist nun die Datenbank mit Sicherheit bereinigt, können die Tabellen erstellt werden. Damit die Dump-File ohne Komplikationen durchlaufen werden kann, spielt die Reihenfolge der CREATE-Befehle eine entscheidende Rolle. So können Tabellen, die andere Tabellen referenzieren, erst dann erstellt werden, wenn die referenzierten Tabellen existieren.

![Create-Table-Befehle-1](sources/Create-Table-1.png)
![Create-Table-Befehle-2](sources/Create-Table-2.png)
![Create-Table-Befehle-3](sources/Create-Table-3.png)

### 2.3.1 Constraints

SQL-Constraints dienen dazu, fehlerhafte Eingaben zu vermeiden, indem Regeln zur Überprüfung der Eingabe in den CREATE-Befehlen eingeführt werden (Fachoberschule IT n.d.). In der Tabelle Anleitung wird beispielsweise mit dem Check-Contraint sichergestellt, dass in der Spalte Technik keine weiteren Eingaben als ‚stricken‘ und ‚haekeln‘ erlaubt sind. Dadurch werden ebenso Rechtschreib- und Tippfehler vermieden.

![Constraint Check Technik IN](sources/Constraint-CHECK1.png)

Darüber hinaus wird in dieser Tabelle der Spalte Schwierigkeitsgrad überprüft, dass nur Integer-Werte zwischen 1 und 5 gespeichert werden können.

![Constraint Check BETWEEN](sources/Constraint-CHECK2.png)

In der Tabelle Benutzer sollen Benutzername und E-Mail einzigartig und eindeutig sein, also kein zweites Mal vorkommen dürfen. Dies wird durch den Zusatz UNIQUE sichergestellt. Ebenso dürfen die Felder nicht leer bleiben, was mit NOT NULL gekennzeichnet ist.

![Constraint UNIQUE](sources/Constraint-UNIQUE-NOTNULL.png)

Gibt es Fremdschlüssel in Tabellen, muss das Verhalten bei Löschung dessen in der Referenztabelle geregelt sein. Wird beispielsweise ein Benutzer in der Datenbank gelöscht, auf den in der Projekt-Tabelle referenziert wird, wird durch ON DELETE CASCADE sichergestellt, dass dieser Datensatz auch in der Projekt-Tabelle gelöscht wird.

![Constraint ON DELETE CASCADE](sources/Constraint-ON_DELETE_CASCADE.png)

Weitere Constraints dieses Typs befinden sich in den Tabellen Herstellerfarbbezeichnung (Garn), Materialzusammensetzung (Garn), Garn_Nadelstärke (Garn), Anleitung_Garnempfehlung (Anleitung, Garn) und Projekt_Garn (Projekt).  
Dies gilt nicht in der Projekt-Relation für das Löschen von Anleitungen. Existiert die Anleitung nicht mehr, wird die Spalte für Anleitung auf NULL gesetzt.

![Constraint ON DELETE SET NULL](sources/Constraint-ON_DELETE_SET_NULL.png)

Ein weiterer Constraint dieses Typs befindet sich in der Tabelle Projekt_Garn (Farbbezeichnung). Wird ein Garn bzw. eine Herstellerfarbbezeichnung gelöscht, soll nicht das gesamte Projekt gelöscht werden.

### 2.3.2 Erhebung der Datensätze

Im nächsten Schritt werden die INSERT-Befehle zum Befüllen der Tabellen generiert. Die Datensätze sollten fiktiv, aber realistisch sein. Zur Erhebung dieser, wurde ChatGPT als Hilfsmittel herangezogen. Da zu diesem Zeitpunkt die Primärschlüssel noch als SERIAL, also automatisch hochzählend definiert wurden, generiert ChatGPT die Datensätze in den Beispielabbildungen, ohne diese anzugeben. Dies wurde im späteren Verlauf angepasst, da sonst eine fehlerfreie Funktionsweise der Dump-Files nicht gewährleistet ist. Die Primärschlüssel werden als SERIAL teilweise mit großen Sprüngen zwischen den Zahlen und zufällig zugewiesen, sodass beim Referenzieren in anderen Tabellen als Fremdschlüssel die Wahrscheinlichkeit groß ist, dass diese gar nicht existieren. Bei realen Datensätzen hätte dies darüber hinaus Inkonsistenzen und fehlerhafte Relationen zur Folge.
  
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

In diesem Beispiel ist die Farbgebungs-ID 7 „lila“. Die Herstellerfarbbezeichnung „Olivegrün“ ergibt in dieser Relation keinen Sinn. Im nächsten Prompt wurde darauf hingewiesen. ChatGPT hat daher Herstellerfarbbezeichnungen gewählt, die identisch mit den Farbgebungsnamen waren.

![Herstellerfarbbezeichnung identisch wie Farbgebung](sources/HF-identisch.png)

Durch Angabe von Beispielen war es dann möglich, einigermaßen realistische und kreative Herstellerfarbbezeichnungen zu generieren.
  
_Ich möchte nicht, dass du dieselbe Farbbezeichnung wie in der Farbgebung-Tabelle benutzt. Du sollst dir Herstellerfarbbezeichnungen ausdenken, die realistisch sein könnten. Wenn eine Farbbezeichnung "düsterer Wald" sei, wäre die Farbgebung "grün", also mit der ID 4. Ein anderes Beispiel wäre "Schokolade" als Herstellerfarbbezeichnung. Die passende Farbgebung dazu wäre "braun" mit der ID 5._

![Herstellerfarbbezeichnung richtig](sources/HF-richtig.png)

Im letzten Schritt wurde mit ChatGPT für jede Tabelle einzeln die Primärschlüssel in den INSERT-Befehlen ergänzt.
  
# 3 Datenbanknutzung

## 3.1 Rollenkonzepte und Rechte

## 3.2 Beispielabfragen und Views

# 4 Erweiterbarkeit und Erkenntnisse

# Quellen