DROP TABLE IF EXISTS Projekt_Garn;
DROP TABLE IF EXISTS Projekt;
DROP TABLE IF EXISTS Benutzer;
DROP TABLE IF EXISTS Anleitung_Garnempfehlung;
DROP TABLE IF EXISTS Anleitung_Nadelstärken;
DROP TABLE IF EXISTS Anleitung;
DROP TABLE IF EXISTS Garn_Nadelstärken;
DROP TABLE IF EXISTS Materialzusammensetzung;
DROP TABLE IF EXISTS Herstellerfarbbezeichnung;
DROP TABLE IF EXISTS Garn;
DROP TABLE IF EXISTS Material;
DROP TABLE IF EXISTS Farbgebung;
DROP TABLE IF EXISTS Kategorie;
DROP TABLE IF EXISTS Hersteller;

CREATE TABLE Hersteller
  (Hersteller_ID INTEGER PRIMARY KEY,
   Name VARCHAR);
  
CREATE TABLE Kategorie
  (Kategorie_id INTEGER PRIMARY KEY,
   Name VARCHAR);
  
CREATE TABLE Farbgebung
  (Farbgebungs_id INTEGER PRIMARY KEY,
   Farbname VARCHAR);
  
CREATE TABLE Material
  (material_id INTEGER PRIMARY KEY,
   Materialname VARCHAR);
  
CREATE TABLE Garn
  (Garn_id INTEGER PRIMARY KEY,
   Hersteller INTEGER REFERENCES Hersteller(Hersteller_ID),
   Name VARCHAR,
   Preis DECIMAL,
   Lauflänge INTEGER);
  
CREATE TABLE Herstellerfarbbezeichnung
  (Farb_id INTEGER PRIMARY KEY,
   Garn INTEGER REFERENCES Garn(Garn_id) ON DELETE CASCADE,
   Farbgebung INTEGER REFERENCES Farbgebung(farbgebungs_id),
   Farbbezeichnung VARCHAR);
  
CREATE TABLE Materialzusammensetzung
  (Garn INTEGER REFERENCES Garn(Garn_id) ON DELETE CASCADE,
   Material INTEGER REFERENCES Material(Material_id),
   Prozentanteil INTEGER,
   PRIMARY KEY (Garn, Material));
  
CREATE TABLE Garn_Nadelstärken
  (Garn INTEGER REFERENCES Garn(Garn_id) ON DELETE CASCADE,
   Nadelstärke DECIMAL,
   PRIMARY KEY (Garn, Nadelstärke));
  
CREATE TABLE Anleitung
  (Anleitung_id INTEGER PRIMARY KEY,
   Titel VARCHAR,
   Kategorie INTEGER REFERENCES Kategorie(Kategorie_id),
   Technik VARCHAR CHECK (Technik IN ('stricken', 'haekeln')),
   Schwierigkeitsgrad INTEGER CHECK (Schwierigkeitsgrad BETWEEN 1 AND 5));

CREATE TABLE Anleitung_Nadelstärken
  (Anleitung INTEGER REFERENCES Anleitung(Anleitung_id),
   Nadelstärke DECIMAL,
   PRIMARY KEY (Anleitung, Nadelstärke));
   
CREATE TABLE Anleitung_Garnempfehlung
  (Anleitung INTEGER REFERENCES Anleitung(Anleitung_id) ON DELETE CASCADE,
   Garn INTEGER REFERENCES Garn(Garn_id) ON DELETE CASCADE,
   PRIMARY KEY (Anleitung, Garn));
  
CREATE TABLE Benutzer
  (Benutzer_id INTEGER PRIMARY KEY,
   Vorname VARCHAR,
   Nachname VARCHAR,
   Benutzername VARCHAR NOT NULL UNIQUE,
   E_Mail VARCHAR NOT NULL UNIQUE); 
   
CREATE TABLE Projekt
  (Projekt_id INTEGER PRIMARY KEY,
   Benutzer INTEGER REFERENCES Benutzer(Benutzer_id) ON DELETE CASCADE,
   Anleitung INTEGER REFERENCES Anleitung(Anleitung_id) ON DELETE SET NULL,
   vollendet BOOLEAN NOT NULL,
   Titel VARCHAR);
  
CREATE TABLE Projekt_Garn
  (Projekt INTEGER REFERENCES Projekt(Projekt_id) ON DELETE CASCADE,
   Farbbezeichnung INTEGER REFERENCES Herstellerfarbbezeichnung(farb_id) ON DELETE SET NULL,
   Menge INTEGER,
   PRIMARY KEY (Projekt, Farbbezeichnung)
   );