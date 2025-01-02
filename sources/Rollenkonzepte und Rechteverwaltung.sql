-- Rechte für projectadmin:
GRANT CONNECT ON DATABASE garndatenbank TO garndatenbank_projectadmin;

GRANT TEMP ON DATABASE garndatenbank TO garndatenbank_projectadmin;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO garndatenbank_projectadmin;

ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO garndatenbank_projectadmin;

 GRANT SELECT ON ALL TABLES IN SCHEMA public TO garndatenbank_projectadmin WITH GRANT OPTION;
 -- unsicher GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO garndatenbank_projectadmin WITH GRANT OPTION;



-- Rechte für enduser1:
GRANT CONNECT ON DATABASE garndatenbank TO garndatenbank_projectadmin;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO garndatenbank_enduser1;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO garndatenbank_enduser1;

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
DROP DATABASE garndatenbank;

-- Beispiel für enduser1
-- Teste, ob `enduser1` einen Datensatz einfügen kann (sollte nicht funktionieren)
INSERT INTO TestTabelle (TestName) VALUES ('Test3');

-- Teste, ob `enduser1` einen Datensatz ändern kann (sollte nicht funktionieren)
UPDATE TestTabelle SET TestName = 'TestUpdatedByEndUser' WHERE TestID = 2; 

-- Teste, ob `enduser1` einen Datensatz löschen kann (sollte nicht funktionieren)
DELETE FROM TestTabelle WHERE TestID = 2; 

/* Befehl für die Aufgabe "Verbinden Sie sich mit Ihrer Datenbank als projectadmin (an der Kommandozeile mit Befehl \c databasename username) und vergeben Sie als projectadmin an enduser2 das Recht, alle Tabellen per SELECT abzufragen.
Zeigen Sie danach beispielhaft, dass enduser2 nun Tabellen abfragen kann. Entziehen Sie enduser1 dieses Recht wieder und zeigen Sie, dass enduser1 die Tabellen nun nicht mehr abfragen kann." */

GRANT CONNECT ON DATABASE garndatenbank TO garndatenbank_enduser2;
GRANT SELECT ON ALL TABLES IO garndatenbank_enduser2;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO garndatenbank_enduser2;

SELECT * FROM testtabelle;


-- entziehen des rechtes:
REVOKE SELECT ON ALL TABLES IN SCHEMA public FROM garndatenbank_enduser2;
SELECT * FROM testtabelle;

\c garndatenbank garndatenbank_owner vxlqsGUoD
\c garndatenbank garndatenbank_projectadmin GgDErCNs8
\c garndatenbank garndatenbank_enduser1 z75Im71iD
\c garndatenbank garndatenbank_enduser2 9dmYAdv5r