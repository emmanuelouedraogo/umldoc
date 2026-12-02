CREATE TABLE produit (
    reference VARCHAR(50) PRIMARY KEY,
    libelle VARCHAR(255) NOT NULL,
    prix DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL DEFAULT 0
);

CREATE TABLE client (
    numero VARCHAR(50) PRIMARY KEY,
    nom VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    adresse VARCHAR(255)
);

CREATE TABLE commande (
    numero VARCHAR(50) PRIMARY KEY,
    date_commande TIMESTAMP NOT NULL,
    statut VARCHAR(20) NOT NULL DEFAULT 'EN_ATTENTE',
    client_id VARCHAR(50) NOT NULL REFERENCES client(numero),
    CHECK (statut IN ('EN_ATTENTE', 'PAYEE', 'EXPEDIEE', 'LIVREE', 'ANNULEE'))
);

CREATE TABLE ligne_commande (
    id SERIAL PRIMARY KEY,
    commande_id VARCHAR(50) NOT NULL REFERENCES commande(numero) ON DELETE CASCADE,
    produit_ref VARCHAR(50) NOT NULL REFERENCES produit(reference),
    quantite INT NOT NULL CHECK (quantite > 0),
    prix_unitaire DECIMAL(10,2) NOT NULL
);