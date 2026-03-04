-- === 1. TABELLA DOCENTI ===
CREATE TABLE Docenti (
    id_docente INTEGER PRIMARY KEY AUTOINCREMENT,
    nome TEXT NOT NULL,
    cognome TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    password TEXT NOT NULL,
    dipartimento TEXT NOT NULL DEFAULT 'Ingegneria Industriale' -- [cite: 7]
);

-- === 2. TABELLA STUDENTI ===
CREATE TABLE Studenti (
    id_studente INTEGER PRIMARY KEY AUTOINCREMENT,
    nome TEXT NOT NULL,
    cognome TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    password TEXT NOT NULL,
    dipartimento TEXT NOT NULL DEFAULT 'Ingegneria Industriale', -- [cite: 7]
    matricola TEXT UNIQUE NOT NULL
);

-- === 3. TABELLA INSEGNAMENTI ===
CREATE TABLE Insegnamenti (
    id_insegnamento INTEGER PRIMARY KEY AUTOINCREMENT,
    nome_corso TEXT NOT NULL,
    ssd TEXT, -- [cite: 21]
    cfu INTEGER NOT NULL, -- [cite: 21]
    anno INTEGER, -- [cite: 17, 24, 29]
    semestre INTEGER -- [cite: 18, 22, 25, 27, 30, 32]
);

-- === 4. TABELLA CATTEDRE (Associazione 1 Prof -> 1 Corso) ===
CREATE TABLE Cattedre (
    id_docente INTEGER,
    id_insegnamento INTEGER,
    FOREIGN KEY(id_docente) REFERENCES Docenti(id_docente),
    FOREIGN KEY(id_insegnamento) REFERENCES Insegnamenti(id_insegnamento)
);

-- === 5. TABELLA CARRIERA (Voti Studenti) ===
CREATE TABLE Carriera (
    id_studente INTEGER,
    id_insegnamento INTEGER,
    voto INTEGER CHECK(voto >= 18 AND voto <= 31),
    data_registrazione DATE,
    FOREIGN KEY(id_studente) REFERENCES Studenti(id_studente),
    FOREIGN KEY(id_insegnamento) REFERENCES Insegnamenti(id_insegnamento)
);

-- 5. Tabella Materiali Didattici e Avvisi
CREATE TABLE Materiali_Avvisi (
    id_contenuto INTEGER PRIMARY KEY AUTOINCREMENT,
    id_insegnamento INTEGER,
    tipo TEXT CHECK(tipo IN ('materiale', 'avviso', 'data_esame')),
    titolo TEXT,
    descrizione TEXT,
    data_pubblicazione TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY(id_insegnamento) REFERENCES Insegnamenti(id_insegnamento)
);
