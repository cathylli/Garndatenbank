-- Rechte für projectadmin:
GRANT CONNECT ON DATABASE garndatenbank TO garndatenbank_projectadmin;

GRANT TEMP ON DATABASE garndatenbank TO garndatenbank_projectadmin;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO garndatenbank_projectadmin;

ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO garndatenbank_projectadmin;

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
