INSERT OR IGNORE INTO Insegnamenti (id_insegnamento, nome_corso, ssd, cfu, anno, semestre) VALUES
(1, 'Analisi Matematica I', 'MAT/05', 9, 1, 1),
(2, 'Geometria e Algebra', 'MAT/03', 6, 1, 1),
(3, 'Elementi di Informatica', 'ING-INF/05', 6, 1, 1),
(4, 'Lingua Inglese', 'E', 3, 1, 1),
(5, 'Analisi Matematica II', 'MAT/05', 9, 1, 2),
(6, 'Chimica', 'CHIM/07', 9, 1, 2),
(7, 'Disegno Tecnico Industriale', 'ING-IND/15', 6, 1, 2),
(8, 'Fisica Generale I', 'FIS/01', 6, 1, 2),
(9, 'Fisica Generale II', 'FIS/01', 6, 2, 1),
(10, 'Fisica Tecnica', 'ING-IND/10', 9, 2, 1),
(11, 'Impianti per l''Industria di Processo', 'ING-IND/25', 9, 2, 1),
(12, 'Principi di Economia', 'ING-IND/35', 9, 2, 2),
(13, 'Elettrotecnica', 'ING-IND/31', 6, 2, 2),
(14, 'Meccanica Applicata alle Macchine', 'ING-IND/13', 9, 2, 2),
(15, 'Ricerca Operativa', 'MAT/09', 9, 2, 2),
(16, 'Gestione Aziendale', 'ING-IND/35', 9, 3, 1),
(17, 'Logistica Industriale', 'ING-IND/17', 9, 3, 1),
(18, 'Probabilità e Statistica', 'SECS-S/02', 9, 3, 1),
(19, 'Tecnologia Meccanica', 'ING-IND/16', 9, 3, 1),
(20, 'Organizzazione Aziendale', 'ING-IND/35', 9, 3, 2);

INSERT OR IGNORE INTO Docenti (nome, cognome, email, password, dipartimento) VALUES
('Alessandro', 'Verdi', 'alessandro.verdi@unina.it', 'prof01', 'Matematica e Applicazioni'),
('Bianca', 'Luce', 'bianca.luce@unina.it', 'prof02', 'Matematica e Applicazioni'),
('Claudio', 'Russo', 'claudio.russo@unina.it', 'prof03', 'Ingegneria Elettrica e Inf.'),
('Daniela', 'Santi', 'daniela.santi@unina.it', 'prof04', 'Studi Umanistici'),
('Enzo', 'Ferrari', 'enzo.ferrari@unina.it', 'prof05', 'Matematica e Applicazioni'),
('Fabio', 'Volpe', 'fabio.volpe@unina.it', 'prof06', 'Scienze Chimiche'),
('Giulia', 'Gallo', 'giulia.gallo@unina.it', 'prof07', 'Ingegneria Industriale'),
('Hektor', 'Moretti', 'hektor.moretti@unina.it', 'prof08', 'Fisica'),
('Irene', 'Adler', 'irene.adler@unina.it', 'prof09', 'Fisica'),
('Luigi', 'Boffa', 'luigi.boffa@unina.it', 'prof10', 'Ingegneria Industriale'),
('Marco', 'Polo', 'marco.polo@unina.it', 'prof11', 'Ingegneria Industriale'),
('Nicola', 'Tesla', 'nicola.tesla@unina.it', 'prof12', 'Ingegneria Industriale'),
('Orazio', 'Pini', 'orazio.pini@unina.it', 'prof13', 'Ingegneria Industriale'),
('Paola', 'Rizzo', 'paola.rizzo@unina.it', 'prof14', 'Ingegneria Industriale'),
('Quinto', 'Curzio', 'quinto.curzio@unina.it', 'prof15', 'Matematica e Applicazioni'),
('Rosa', 'Luxemburg', 'rosa.luxemburg@unina.it', 'prof16', 'Ingegneria Industriale'),
('Stefano', 'Dante', 'stefano.dante@unina.it', 'prof17', 'Ingegneria Industriale'),
('Teresa', 'Calcutta', 'teresa.calcutta@unina.it', 'prof18', 'Scienze Economiche'),
('Umberto', 'Eco', 'umberto.eco@unina.it', 'prof19', 'Ingegneria Industriale'),
('Vittorio', 'Sereni', 'vittorio.sereni@unina.it', 'prof20', 'Ingegneria Industriale');

-- Associazione Automatica Docente ID 1 -> Corso ID 1, ecc.
INSERT INTO Cattedre (id_docente, id_insegnamento) 
SELECT id_docente, id_docente FROM Docenti WHERE id_docente <= 20;

INSERT OR IGNORE INTO Studenti (nome, cognome, email, password, matricola, dipartimento) VALUES
('Mario', 'Rossi', 'mario.rossi@studenti.it', 'stud01', 'M53001', 'Ingegneria Industriale'),
('Luca', 'Bianchi', 'luca.bianchi@studenti.it', 'stud02', 'M53002', 'Ingegneria Industriale'),
('Sara', 'Verdi', 'sara.verdi@studenti.it', 'stud03', 'M53003', 'Ingegneria Industriale'),
('Elena', 'Neri', 'elena.neri@studenti.it', 'stud04', 'M53004', 'Ingegneria Industriale'),
('Paolo', 'Bruni', 'paolo.bruni@studenti.it', 'stud05', 'M53005', 'Ingegneria Industriale');

-- Simulazione di alcuni voti per la Dashboard
INSERT INTO Carriera (id_studente, id_insegnamento, voto, data_registrazione) VALUES
(1, 1, 28, '2026-02-10'), (1, 2, 30, '2026-02-15'), -- Studente 1: Analisi I (28), Geometria (30)
(2, 1, 24, '2026-02-10'), (2, 3, 27, '2026-02-20'), -- Studente 2: Analisi I (24), Informatica (27)
(3, 1, 31, '2026-02-10'); -- Studente 3: Analisi I (30L)

