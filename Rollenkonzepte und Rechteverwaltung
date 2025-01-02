-- Rechte für projectadmin:
GRANT CONNECT ON DATABASE garndatenbank TO garndatenbank_projectadmin;

GRANT TEMP ON DATABASE garndatenbank TO garndatenbank_projectadmin;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO garndatenbank_projectadmin;

ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO garndatenbank_projectadmin;

-- Rechte für enduser1:
GRANT CONNECT ON DATABASE garndatenbank TO garndatenbank_projectadmin;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO garndatenbank_enduser1;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO garndatenbank_enduser1;

