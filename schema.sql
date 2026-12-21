-- Schéma reconstitué à partir des requêtes du code : à comparer avec la base réelle.
CREATE TABLE utilisateurs (
    iduser  SERIAL PRIMARY KEY,
    nomuser VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE produit (
    id          INTEGER PRIMARY KEY,
    nompdt      VARCHAR(100) NOT NULL,
    description TEXT
);

CREATE TABLE notes (
    iduser    INTEGER REFERENCES utilisateurs (iduser),
    idproduit INTEGER REFERENCES produit (id),
    note      INTEGER NOT NULL CHECK (note BETWEEN 1 AND 5),
    datenote  DATE DEFAULT CURRENT_DATE,
    PRIMARY KEY (iduser, idproduit)
);
