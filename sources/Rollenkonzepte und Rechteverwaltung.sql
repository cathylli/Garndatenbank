-- Als Owner haben wir folgende Rechte an projectadmin geben:
GRANT CONNECT ON DATABASE garndatenbank_final TO garndatenbank_final_projectadmin;

GRANT TEMP ON DATABASE garndatenbank_final TO garndatenbank_final_projectadmin;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO garndatenbank_final_projectadmin;

ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO garndatenbank_final_projectadmin;

GRANT CREATE ON SCHEMA public TO garndatenbank_final_projectadmin;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO garndatenbank_final_projectadmin WITH GRANT OPTION;



-- Als Owner haben wir folgende Rechte an enduser1 gegeben:
GRANT CONNECT ON DATABASE garndatenbank_final TO garndatenbank_final_enduser1;
GRANT USAGE ON SCHEMA public TO garndatenbank_final_enduser1;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO garndatenbank_final_enduser1 WITH GRANT OPTION;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO garndatenbank_final_enduser1 WITH GRANT OPTION;
REVOKE CREATE ON SCHEMA public FROM garndatenbank_final_enduser1;

--Als Owner haben wir folgende Rechte an enduser3 gegeben:
-- Zusätzlicher Benutzer, der bei unserer Datenbank nur Leserechte hat

-- Verbindung zur Datenbank erlauben
GRANT CONNECT ON DATABASE garndatenbank_final TO garndatenbank_final_enduser3;

-- Leserechte (SELECT) auf alle Tabellen im Schema public gewähren
GRANT USAGE ON SCHEMA public TO garndatenbank_final_enduser3; -- Erlaubt Zugriff auf das Schema
GRANT SELECT ON ALL TABLES IN SCHEMA public TO garndatenbank_final_enduser3;
-- 
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO garndatenbank_final_enduser3;



-- Beispiel Befehel als Projektadmin 
-- Als Projectadmin Rechte an enduser2 geben:
GRANT CONNECT ON DATABASE garndatenbank_final TO garndatenbank_final_enduser2;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO garndatenbank_final_enduser2;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO garndatenbank_final_enduser2;



-- Befehle für `projectadmin`
-- Teste, ob `projectadmin` Tabellen erstellen kann
CREATE TABLE TestTabelle (
    TestID SERIAL PRIMARY KEY,
    TestName VARCHAR(100)
);

-- Teste, ob `projectadmin` einen neuen Datensatz einfügen kann
INSERT INTO TestTabelle (TestName)
VALUES ('Test1');
INSERT INTO TestTabelle (TestName) VALUES ('Test2');

-- Teste, ob `projectadmin` einen Datensatz ändern kann
UPDATE TestTabelle SET TestName = 'TestUpdated' WHERE TestID = 1;

-- Teste, ob `projectadmin` einen Datensatz löschen kann
DELETE FROM TestTabelle WHERE TestID = 1;

-- Beispiel für Abfragen ohne Rechte 
CREATE ROLE new_user WITH LOGIN PASSWORD 'password';
DROP DATABASE garndatenbank_final;


-- Beispiel Befehle für enduser1

-- Abrufen von allen Datensätzen aus der Tabelle Hersteller
SELECT * FROM Hersteller;

-- Einfügen eines neuen Herstellers
INSERT INTO Hersteller (Hersteller_ID, Name)
VALUES (51, 'TestHersteller');

-- Aktualisieren des Namens eines bestehenden Herstellers
UPDATE Hersteller
SET Name = 'Geänderter Hersteller'
WHERE Hersteller_ID = 51;

-- Löschen eines Herstellers
DELETE FROM Hersteller
WHERE Hersteller_ID = 51;

-- Versuch, eine Spalte zur Tabelle Hersteller hinzuzufügen (Befehl sollte nicht funktionieren)
ALTER TABLE Hersteller
ADD COLUMN Adresse VARCHAR(255);


/* Befehl für die Aufgabe "Verbinden Sie sich mit Ihrer Datenbank als projectadmin (an der Kommandozeile mit Befehl \c databasename username) und vergeben Sie als projectadmin an enduser2 das Recht, alle Tabellen per SELECT abzufragen.
Zeigen Sie danach beispielhaft, dass enduser2 nun Tabellen abfragen kann. Entziehen Sie enduser1 dieses Recht wieder und zeigen Sie, dass enduser1 die Tabellen nun nicht mehr abfragen kann." */

GRANT CONNECT ON DATABASE garndatenbank_final TO garndatenbank_final_enduser2;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO garndatenbank_final_enduser2;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO garndatenbank_final_enduser2;

SELECT * FROM testtabelle;


-- entziehen des rechtes:
REVOKE SELECT ON ALL TABLES IN SCHEMA public FROM garndatenbank_final_enduser2;

SELECT * FROM testtabelle;


-- Aufgabe 4: Vergeben Sie diesmal sowohl als projectadmin als auch als enduser1 anenduser2 erneutdas Recht, alle Tabellen abzufragen
GRANT SELECT ON ALL TABLES IN SCHEMA public TO garndatenbank_final_enduser2;
SELECT * FROM testtabelle;

REVOKE SELECT ON ALL TABLES IN SCHEMA public FROM garndatenbank_final_enduser2;

-- wechsel des users zu enduser 2 
SELECT * FROM testtabelle;


-- Befehl um Nutzer zu Wechseln 
\c garndatenbank_final garndatenbank_final_projectadmin 4uJNxvYwv
\c garndatenbank_final garndatenbank_final_enduser1 lkE0dhc9I
\c garndatenbank_final garndatenbank_final_enduser2 OqTzTUvKt
\c garndatenbank_final garndatenbank_final_enduser3 TKo0dJXQK


