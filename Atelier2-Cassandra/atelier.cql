-- ============================================================
-- Atelier Cassandra - EIGSI Casablanca - IABD
-- Auteur : LAKHMAMARA Manal
-- Rejouer : Get-Content atelier.cql | docker exec -i cassandra-node cqlsh
-- ============================================================

-- ------------------------------------------------------------
-- PARTIE 1 : Verifications
-- ------------------------------------------------------------
SHOW VERSION;
DESCRIBE KEYSPACES;
SELECT cluster_name FROM system.local;

-- ------------------------------------------------------------
-- PARTIE 2 : Keyspace
-- ------------------------------------------------------------
CREATE KEYSPACE IF NOT EXISTS industrie_iot
WITH replication = {'class': 'SimpleStrategy', 'replication_factor': 1};

DESCRIBE KEYSPACE industrie_iot;
USE industrie_iot;

-- ------------------------------------------------------------
-- PARTIE 4 : Creation des tables
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS capteurs (
  sensor_id text PRIMARY KEY,
  site text,
  machine text,
  type_capteur text,
  date_installation date
);

CREATE TABLE IF NOT EXISTS mesures_par_capteur (
  sensor_id text,
  jour date,
  timestamp_mesure timestamp,
  temperature double,
  vibration double,
  consommation double,
  PRIMARY KEY ((sensor_id, jour), timestamp_mesure)
) WITH CLUSTERING ORDER BY (timestamp_mesure DESC);

CREATE TABLE IF NOT EXISTS alertes_par_site (
  site text,
  jour date,
  timestamp_alerte timestamp,
  sensor_id text,
  type_alerte text,
  valeur double,
  PRIMARY KEY ((site, jour), timestamp_alerte, sensor_id, type_alerte)
) WITH CLUSTERING ORDER BY (timestamp_alerte DESC, sensor_id ASC, type_alerte ASC);

DESCRIBE TABLES;
DESCRIBE TABLE mesures_par_capteur;

-- ------------------------------------------------------------
-- PARTIE 5 : Insertion des donnees
-- ------------------------------------------------------------
INSERT INTO capteurs (sensor_id, site, machine, type_capteur, date_installation) VALUES ('S001', 'Casablanca', 'Moteur-A', 'Multifonction', '2026-01-10');
INSERT INTO capteurs (sensor_id, site, machine, type_capteur, date_installation) VALUES ('S002', 'Casablanca', 'Moteur-B', 'Multifonction', '2026-02-15');
INSERT INTO capteurs (sensor_id, site, machine, type_capteur, date_installation) VALUES ('S003', 'Mohammedia', 'Pompe-A', 'Multifonction', '2026-03-01');
INSERT INTO capteurs (sensor_id, site, machine, type_capteur, date_installation) VALUES ('S004', 'Tanger', 'Moteur-C', 'Multifonction', '2026-04-10');
SELECT * FROM capteurs;

INSERT INTO mesures_par_capteur (sensor_id, jour, timestamp_mesure, temperature, vibration, consommation) VALUES ('S001', '2026-11-10', '2026-11-10 08:00:00+0000', 45.2, 1.2, 12.5);
INSERT INTO mesures_par_capteur (sensor_id, jour, timestamp_mesure, temperature, vibration, consommation) VALUES ('S001', '2026-11-10', '2026-11-10 09:00:00+0000', 48.5, 1.5, 13.2);
INSERT INTO mesures_par_capteur (sensor_id, jour, timestamp_mesure, temperature, vibration, consommation) VALUES ('S001', '2026-11-10', '2026-11-10 10:00:00+0000', 52.1, 2.1, 14.0);
INSERT INTO mesures_par_capteur (sensor_id, jour, timestamp_mesure, temperature, vibration, consommation) VALUES ('S001', '2026-11-10', '2026-11-10 11:00:00+0000', 78.5, 4.2, 18.7);
INSERT INTO mesures_par_capteur (sensor_id, jour, timestamp_mesure, temperature, vibration, consommation) VALUES ('S001', '2026-11-10', '2026-11-10 12:00:00+0000', 82.1, 5.1, 19.5);
INSERT INTO mesures_par_capteur (sensor_id, jour, timestamp_mesure, temperature, vibration, consommation) VALUES ('S002', '2026-11-10', '2026-11-10 08:00:00+0000', 40.0, 1.0, 10.0);
INSERT INTO mesures_par_capteur (sensor_id, jour, timestamp_mesure, temperature, vibration, consommation) VALUES ('S002', '2026-11-10', '2026-11-10 09:00:00+0000', 43.0, 1.3, 11.2);
INSERT INTO mesures_par_capteur (sensor_id, jour, timestamp_mesure, temperature, vibration, consommation) VALUES ('S003', '2026-11-10', '2026-11-10 08:00:00+0000', 37.5, 0.8, 9.5);
INSERT INTO mesures_par_capteur (sensor_id, jour, timestamp_mesure, temperature, vibration, consommation) VALUES ('S003', '2026-11-10', '2026-11-10 09:00:00+0000', 39.0, 1.1, 10.1);
INSERT INTO mesures_par_capteur (sensor_id, jour, timestamp_mesure, temperature, vibration, consommation) VALUES ('S004', '2026-11-10', '2026-11-10 08:00:00+0000', 55.2, 2.2, 14.5);

INSERT INTO alertes_par_site (site, jour, timestamp_alerte, sensor_id, type_alerte, valeur) VALUES ('Casablanca', '2026-11-10', '2026-11-10 11:00:00+0000', 'S001', 'Temperature', 78.5);
INSERT INTO alertes_par_site (site, jour, timestamp_alerte, sensor_id, type_alerte, valeur) VALUES ('Casablanca', '2026-11-10', '2026-11-10 11:00:00+0000', 'S001', 'Vibration', 4.2);
INSERT INTO alertes_par_site (site, jour, timestamp_alerte, sensor_id, type_alerte, valeur) VALUES ('Casablanca', '2026-11-10', '2026-11-10 12:00:00+0000', 'S001', 'Temperature', 82.1);
INSERT INTO alertes_par_site (site, jour, timestamp_alerte, sensor_id, type_alerte, valeur) VALUES ('Casablanca', '2026-11-10', '2026-11-10 12:00:00+0000', 'S001', 'Vibration', 5.1);

-- Travail demande Partie 5 : capteur S005 (Mohammedia)
INSERT INTO capteurs (sensor_id, site, machine, type_capteur, date_installation) VALUES ('S005', 'Mohammedia', 'Compresseur-A', 'Multifonction', '2026-05-20');
INSERT INTO mesures_par_capteur (sensor_id, jour, timestamp_mesure, temperature, vibration, consommation) VALUES ('S005', '2026-11-10', '2026-11-10 08:00:00+0000', 41.0, 1.4, 11.0);
INSERT INTO mesures_par_capteur (sensor_id, jour, timestamp_mesure, temperature, vibration, consommation) VALUES ('S005', '2026-11-10', '2026-11-10 09:00:00+0000', 60.5, 2.8, 15.2);
INSERT INTO mesures_par_capteur (sensor_id, jour, timestamp_mesure, temperature, vibration, consommation) VALUES ('S005', '2026-11-10', '2026-11-10 10:00:00+0000', 76.3, 3.5, 17.8);
INSERT INTO alertes_par_site (site, jour, timestamp_alerte, sensor_id, type_alerte, valeur) VALUES ('Mohammedia', '2026-11-10', '2026-11-10 10:00:00+0000', 'S005', 'Temperature', 76.3);
SELECT COUNT(*) FROM capteurs;

-- ------------------------------------------------------------
-- PARTIE 6 : Interrogation
-- ------------------------------------------------------------
SELECT * FROM capteurs WHERE sensor_id = 'S001';
SELECT * FROM mesures_par_capteur WHERE sensor_id = 'S001' AND jour = '2026-11-10';
SELECT * FROM mesures_par_capteur WHERE sensor_id = 'S001' AND jour = '2026-11-10' LIMIT 3;
SELECT * FROM mesures_par_capteur WHERE sensor_id = 'S001' AND jour = '2026-11-10' AND timestamp_mesure >= '2026-11-10 09:00:00+0000' AND timestamp_mesure <= '2026-11-10 11:00:00+0000';
SELECT * FROM alertes_par_site WHERE site = 'Casablanca' AND jour = '2026-11-10';
SELECT COUNT(*) FROM mesures_par_capteur WHERE sensor_id = 'S001' AND jour = '2026-11-10';
-- Requete refusee (attendu : erreur ALLOW FILTERING)
-- SELECT * FROM mesures_par_capteur WHERE temperature > 70;

-- Travail demande Partie 6
SELECT * FROM capteurs WHERE sensor_id = 'S003';
SELECT * FROM mesures_par_capteur WHERE sensor_id = 'S002' AND jour = '2026-11-10';
SELECT * FROM mesures_par_capteur WHERE sensor_id = 'S001' AND jour = '2026-11-10' LIMIT 2;
SELECT * FROM mesures_par_capteur WHERE sensor_id = 'S001' AND jour = '2026-11-10' AND timestamp_mesure >= '2026-11-10 10:00:00+0000' AND timestamp_mesure <= '2026-11-10 12:00:00+0000';
SELECT COUNT(*) FROM mesures_par_capteur WHERE sensor_id = 'S003' AND jour = '2026-11-10';

-- ------------------------------------------------------------
-- PARTIE 7 : Mise a jour et suppression
-- ------------------------------------------------------------
UPDATE capteurs SET machine = 'Moteur-A2' WHERE sensor_id = 'S001';
SELECT * FROM capteurs WHERE sensor_id = 'S001';

UPDATE mesures_par_capteur SET temperature = 79.0 WHERE sensor_id = 'S001' AND jour = '2026-11-10' AND timestamp_mesure = '2026-11-10 11:00:00+0000';

-- UPSERT
INSERT INTO capteurs (sensor_id, site, machine) VALUES ('S001', 'Casablanca', 'Moteur-X');
SELECT * FROM capteurs WHERE sensor_id = 'S001';

DELETE FROM mesures_par_capteur WHERE sensor_id = 'S002' AND jour = '2026-11-10' AND timestamp_mesure = '2026-11-10 09:00:00+0000';
SELECT * FROM mesures_par_capteur WHERE sensor_id = 'S002' AND jour = '2026-11-10';

-- Travail demande Partie 7
UPDATE capteurs SET machine = 'Pompe-A2' WHERE sensor_id = 'S003';
UPDATE mesures_par_capteur SET temperature = 53.0 WHERE sensor_id = 'S001' AND jour = '2026-11-10' AND timestamp_mesure = '2026-11-10 10:00:00+0000';
DELETE FROM mesures_par_capteur WHERE sensor_id = 'S004' AND jour = '2026-11-10' AND timestamp_mesure = '2026-11-10 08:00:00+0000';

-- ------------------------------------------------------------
-- PARTIE 8 : TTL
-- ------------------------------------------------------------
INSERT INTO mesures_par_capteur (sensor_id, jour, timestamp_mesure, temperature, vibration, consommation) VALUES ('S004', '2026-11-11', '2026-11-11 10:00:00+0000', 50.0, 1.2, 13.0) USING TTL 120;
SELECT * FROM mesures_par_capteur WHERE sensor_id = 'S004' AND jour = '2026-11-11';
SELECT TTL(temperature) FROM mesures_par_capteur WHERE sensor_id = 'S004' AND jour = '2026-11-11' AND timestamp_mesure = '2026-11-11 10:00:00+0000';

-- Travail demande Partie 8 (S005, TTL 60 s)
INSERT INTO mesures_par_capteur (sensor_id, jour, timestamp_mesure, temperature, vibration, consommation) VALUES ('S005', '2026-11-11', '2026-11-11 10:00:00+0000', 44.0, 1.1, 12.0) USING TTL 60;
SELECT TTL(temperature) FROM mesures_par_capteur WHERE sensor_id = 'S005' AND jour = '2026-11-11' AND timestamp_mesure = '2026-11-11 10:00:00+0000';
SELECT * FROM mesures_par_capteur WHERE sensor_id = 'S005' AND jour = '2026-11-11';

-- ------------------------------------------------------------
-- PARTIE 9 : Indexation et denormalisation
-- ------------------------------------------------------------
CREATE INDEX IF NOT EXISTS idx_capteurs_site ON capteurs(site);
SELECT * FROM capteurs WHERE site = 'Casablanca';

CREATE TABLE IF NOT EXISTS capteurs_par_site (
  site text,
  sensor_id text,
  machine text,
  type_capteur text,
  PRIMARY KEY (site, sensor_id)
);

INSERT INTO capteurs_par_site (site, sensor_id, machine, type_capteur) VALUES ('Casablanca', 'S001', 'Moteur-X', 'Multifonction');
INSERT INTO capteurs_par_site (site, sensor_id, machine, type_capteur) VALUES ('Casablanca', 'S002', 'Moteur-B', 'Multifonction');
INSERT INTO capteurs_par_site (site, sensor_id, machine, type_capteur) VALUES ('Mohammedia', 'S003', 'Pompe-A', 'Multifonction');
INSERT INTO capteurs_par_site (site, sensor_id, machine, type_capteur) VALUES ('Tanger', 'S004', 'Moteur-C', 'Multifonction');
SELECT * FROM capteurs_par_site WHERE site = 'Casablanca';

-- Illustration de l'incoherence (S003 modifie dans une seule table)
SELECT machine FROM capteurs WHERE sensor_id = 'S003';
SELECT machine FROM capteurs_par_site WHERE site = 'Mohammedia' AND sensor_id = 'S003';

-- Correction par BATCH
BEGIN BATCH
  UPDATE capteurs SET machine = 'Pompe-A2' WHERE sensor_id = 'S003';
  UPDATE capteurs_par_site SET machine = 'Pompe-A2' WHERE site = 'Mohammedia' AND sensor_id = 'S003';
APPLY BATCH;

-- ------------------------------------------------------------
-- PARTIE 11 : Coherence
-- ------------------------------------------------------------
CONSISTENCY ONE;
SELECT * FROM capteurs WHERE sensor_id = 'S001';
CONSISTENCY QUORUM;
SELECT * FROM capteurs WHERE sensor_id = 'S001';
CONSISTENCY ONE;

-- ------------------------------------------------------------
-- PARTIE 12 : Mise en situation - mesures critiques
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS mesures_critiques_par_site (
  site text,
  jour date,
  timestamp_mesure timestamp,
  sensor_id text,
  type_anomalie text,
  temperature double,
  vibration double,
  PRIMARY KEY ((site, jour), timestamp_mesure, sensor_id, type_anomalie)
) WITH CLUSTERING ORDER BY (timestamp_mesure DESC, sensor_id ASC, type_anomalie ASC);

DESCRIBE TABLE mesures_critiques_par_site;

INSERT INTO mesures_critiques_par_site (site, jour, timestamp_mesure, sensor_id, type_anomalie, temperature, vibration) VALUES ('Casablanca', '2026-11-10', '2026-11-10 11:00:00+0000', 'S001', 'Temperature', 79.0, 4.2);
INSERT INTO mesures_critiques_par_site (site, jour, timestamp_mesure, sensor_id, type_anomalie, temperature, vibration) VALUES ('Casablanca', '2026-11-10', '2026-11-10 11:00:00+0000', 'S001', 'Vibration', 79.0, 4.2);
INSERT INTO mesures_critiques_par_site (site, jour, timestamp_mesure, sensor_id, type_anomalie, temperature, vibration) VALUES ('Casablanca', '2026-11-10', '2026-11-10 12:00:00+0000', 'S001', 'Temperature', 82.1, 5.1);
INSERT INTO mesures_critiques_par_site (site, jour, timestamp_mesure, sensor_id, type_anomalie, temperature, vibration) VALUES ('Casablanca', '2026-11-10', '2026-11-10 12:00:00+0000', 'S001', 'Vibration', 82.1, 5.1);
INSERT INTO mesures_critiques_par_site (site, jour, timestamp_mesure, sensor_id, type_anomalie, temperature, vibration) VALUES ('Mohammedia', '2026-11-10', '2026-11-10 10:00:00+0000', 'S005', 'Temperature', 76.3, 3.5);
INSERT INTO mesures_critiques_par_site (site, jour, timestamp_mesure, sensor_id, type_anomalie, temperature, vibration) VALUES ('Tanger', '2026-11-10', '2026-11-10 09:00:00+0000', 'S004', 'Temperature', 80.2, 4.5);
INSERT INTO mesures_critiques_par_site (site, jour, timestamp_mesure, sensor_id, type_anomalie, temperature, vibration) VALUES ('Tanger', '2026-11-10', '2026-11-10 09:00:00+0000', 'S004', 'Vibration', 80.2, 4.5);

-- Mission 3 : requetes
SELECT * FROM mesures_critiques_par_site WHERE site = 'Casablanca' AND jour = '2026-11-10';
SELECT * FROM mesures_critiques_par_site WHERE site = 'Casablanca' AND jour = '2026-11-10' LIMIT 3;
SELECT * FROM mesures_critiques_par_site WHERE site = 'Casablanca' AND jour = '2026-11-10' AND timestamp_mesure >= '2026-11-10 11:00:00+0000' AND timestamp_mesure <= '2026-11-10 12:00:00+0000';
DELETE FROM mesures_critiques_par_site WHERE site = 'Tanger' AND jour = '2026-11-10' AND timestamp_mesure = '2026-11-10 09:00:00+0000' AND sensor_id = 'S004' AND type_anomalie = 'Vibration';
SELECT COUNT(*) FROM mesures_critiques_par_site WHERE site = 'Casablanca' AND jour = '2026-11-10';

-- Mission 4 : retention 30 jours = 30*24*3600 = 2592000 s
INSERT INTO mesures_critiques_par_site (site, jour, timestamp_mesure, sensor_id, type_anomalie, temperature, vibration) VALUES ('Casablanca', '2026-11-11', '2026-11-11 08:00:00+0000', 'S002', 'Temperature', 77.0, 2.0) USING TTL 2592000;
SELECT TTL(temperature) FROM mesures_critiques_par_site WHERE site = 'Casablanca' AND jour = '2026-11-11' AND timestamp_mesure = '2026-11-11 08:00:00+0000' AND sensor_id = 'S002' AND type_anomalie = 'Temperature';

-- Verification de la persistance apres redemarrage
SELECT * FROM mesures_critiques_par_site WHERE site = 'Casablanca' AND jour = '2026-11-10';
SELECT * FROM mesures_critiques_par_site WHERE site = 'Mohammedia' AND jour = '2026-11-10';

-- ------------------------------------------------------------
-- ADMINISTRATION (a lancer dans PowerShell, hors cqlsh)
-- ------------------------------------------------------------
-- docker exec cassandra-node nodetool status
-- docker exec cassandra-node nodetool info
-- docker exec cassandra-node nodetool tablestats industrie_iot.mesures_par_capteur
-- docker exec cassandra-node nodetool flush industrie_iot mesures_par_capteur
-- docker exec cassandra-node nodetool snapshot -t tp_iabd industrie_iot
-- docker exec cassandra-node nodetool listsnapshots
-- docker restart cassandra-node
-- docker exec cassandra-node nodetool tablestats industrie_iot.mesures_critiques_par_site
-- docker exec cassandra-node nodetool flush industrie_iot mesures_critiques_par_site
-- docker exec cassandra-node nodetool snapshot -t tp_critiques industrie_iot
