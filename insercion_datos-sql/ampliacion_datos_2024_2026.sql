USE db_competencias_deportivas_javierguarnizo;

-- ============================================================================
-- 0. LIMPIEZA TOTAL (Reinicia AUTO_INCREMENT en 1 para evitar saltos de IDs)
-- ============================================================================
SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE pago;
TRUNCATE TABLE premiacion;
TRUNCATE TABLE sancion;
TRUNCATE TABLE participacion;
TRUNCATE TABLE encuentro;
TRUNCATE TABLE fase_torneo;
TRUNCATE TABLE deportista_categoria;
TRUNCATE TABLE equipo;
TRUNCATE TABLE grupo;
TRUNCATE TABLE nomina_deportista;
TRUNCATE TABLE registro_delegacion;
TRUNCATE TABLE deportista;
TRUNCATE TABLE personal_arbitraje;
TRUNCATE TABLE escenario;
TRUNCATE TABLE prueba;
TRUNCATE TABLE disciplina_categoria;
TRUNCATE TABLE categoria;
TRUNCATE TABLE disciplina;
TRUNCATE TABLE competencia;
TRUNCATE TABLE delegacion;
TRUNCATE TABLE carrera;
TRUNCATE TABLE facultad;
SET FOREIGN_KEY_CHECKS = 1;

-- ============================================================================
-- 1. FACULTADES (15: 5 base 2024 + 5 nuevas 2025 + 5 nuevas 2026)
-- ============================================================================
INSERT INTO facultad (nombre_facultad, siglas) VALUES
-- 2024 (IDs 1-5)
('Facultad de la Energía, las Industrias y los Recursos Naturales no Renovables', 'FEIRNNR'),
('Facultad Jurídica, Social y Administrativa', 'FJSA'),
('Facultad de la Salud Humana', 'FSH'),
('Facultad Agropecuaria y de Recursos Naturales Renovables', 'FARNR'),
('Facultad de la Educación, el Arte y la Comunicación', 'FEAC'),
-- 2025 (IDs 6-10)
('Facultad de Arquitectura y Urbanismo', 'FAU'),
('Facultad de Ciencias Económicas y Empresariales', 'FCEE'),
('Facultad de Ingeniería Ambiental y Geología', 'FIAG'),
('Facultad de Ciencias del Mar y Acuicultura', 'FCMA'),
('Facultad de Turismo y Gastronomía', 'FTG'),
-- 2026 (IDs 11-15)
('Facultad de Inteligencia Artificial y Robótica', 'FAIR'),
('Facultad de Biotecnología y Genética', 'FBG'),
('Facultad de Artes Escénicas y Diseño', 'FAED'),
('Facultad de Ciencias del Deporte y Fisioterapia', 'FCDF'),
('Facultad de Relaciones Internacionales y Comercio', 'FRIC');

-- ============================================================================
-- 2. CARRERAS (15 - una por facultad)
-- ============================================================================
INSERT INTO carrera (nombre_carrera, id_facultad) VALUES
('Ingeniería en Computación', 1),
('Derecho', 2),
('Medicina', 3),
('Medicina Veterinaria', 4),
('Pedagogía de la Actividad Física y Deporte', 5),
('Arquitectura y Urbanismo Sostenible', 6),
('Economía y Finanzas', 7),
('Ingeniería Ambiental', 8),
('Biología Marina', 9),
('Gastronomía Internacional', 10),
('Ingeniería en Robótica', 11),
('Biotecnología Industrial', 12),
('Diseño Gráfico Digital', 13),
('Fisioterapia Deportiva', 14),
('Comercio Exterior', 15);

-- ============================================================================
-- 3. DELEGACIONES (15 - una por facultad)
-- ============================================================================
INSERT INTO delegacion (nombre_delegacion, id_facultad) VALUES
('Delegación Energía e Industrias', 1),
('Delegación Jurídica y Social', 2),
('Delegación Salud Humana', 3),
('Delegación Agropecuaria', 4),
('Delegación Educación y Arte', 5),
('Delegación Arquitectura y Urbanismo', 6),
('Delegación Ciencias Económicas', 7),
('Delegación Ambiental y Geología', 8),
('Delegación Ciencias del Mar', 9),
('Delegación Turismo y Gastronomía', 10),
('Delegación IA y Robótica', 11),
('Delegación Biotecnología', 12),
('Delegación Artes y Diseño', 13),
('Delegación Deporte y Fisioterapia', 14),
('Delegación Relaciones Internacionales', 15);

-- ============================================================================
-- 4. COMPETENCIAS (3 ediciones: 2024, 2025, 2026)
-- ============================================================================
INSERT INTO competencia (nombre_competencia, fecha_inicio, fecha_fin, fecha_inicio_inscripcion, fecha_fin_inscripcion) VALUES
('Juegos Deportivos Estudiantiles Intercarreras UNL 2024', '2024-11-04', '2024-11-18', '2024-10-14', '2024-10-30'),
('Juegos Deportivos Estudiantiles Intercarreras UNL 2025', '2025-11-03', '2025-11-17', '2025-10-13', '2025-10-29'),
('Juegos Deportivos Estudiantiles Intercarreras UNL 2026', '2026-11-02', '2026-11-16', '2026-10-12', '2026-10-30');

-- ============================================================================
-- 5. DISCIPLINAS (7)
-- ============================================================================
INSERT INTO disciplina (nombre_disciplina, costo_inscripcion, min_jugadores, max_jugadores) VALUES
('Fútbol 9', 2.00, 9, 15),       -- 1
('Baloncesto', 2.00, 5, 12),     -- 2
('Ecuavóley', 2.00, 3, 6),       -- 3
('Atletismo', 2.00, 1, 1),       -- 4
('Ajedrez', 2.00, 1, 1),         -- 5
('Voleibol Sala', 2.50, 6, 12),  -- 6
('Fútbol Sala', 2.50, 5, 12);    -- 7

-- ============================================================================
-- 6. CATEGORÍAS (3)
-- ============================================================================
INSERT INTO categoria (nombre_categoria, genero) VALUES
('Única Varones', 'Varones'),  -- 1
('Única Damas', 'Damas'),      -- 2
('Abierta Mixto', 'Mixto');    -- 3

-- ============================================================================
-- 7. DISCIPLINA_CATEGORIA (9)
-- ============================================================================
INSERT INTO disciplina_categoria (id_disciplina, id_categoria) VALUES
(1, 1), -- 1: Fútbol 9 Varones
(2, 2), -- 2: Baloncesto Damas
(3, 3), -- 3: Ecuavóley Mixto
(4, 1), -- 4: Atletismo Varones
(4, 2), -- 5: Atletismo Damas
(5, 3), -- 6: Ajedrez Mixto
(6, 2), -- 7: Voleibol Sala Damas
(7, 1), -- 8: Fútbol Sala Varones
(7, 2); -- 9: Fútbol Sala Damas

-- ============================================================================
-- 8. PRUEBAS (5 - deportes individuales)
-- ============================================================================
INSERT INTO prueba (nombre_prueba, id_disciplina_categoria) VALUES
('100 metros planos Varones', 4),  -- 1
('400 metros planos Varones', 4),  -- 2
('200 metros planos Damas', 5),    -- 3
('Salto de longitud Damas', 5),    -- 4
('Ajedrez Clásico', 6);            -- 5

-- ============================================================================
-- 9. ESCENARIOS (7)
-- ============================================================================
INSERT INTO escenario (nombre_escenario, ubicacion, capacidad) VALUES
('Estadio Universitario UNL', 'Campus La Argelia - Zona Deportiva', 1500),       -- 1
('Coliseo de Baloncesto UNL', 'Campus La Argelia - Bloque Central', 800),        -- 2
('Canchas de Ecuavóley FEIRNNR', 'Campus La Argelia - Sector Norte', 300),       -- 3
('Pista Atlética Universitaria', 'Campus La Argelia - Estadio', 1200),           -- 4
('Salón Social Bienestar Universitario', 'Campus La Argelia - Edif. Admin', 150),-- 5
('Coliseo Cubierto de Voleibol UNL', 'Campus La Argelia - Sector Sur', 600),     -- 6
('Cancha Sintética Futsal UNL', 'Campus La Argelia - Complejo Deportivo', 500);  -- 7

-- ============================================================================
-- 10. PERSONAL DE ARBITRAJE (7)
-- ============================================================================
INSERT INTO personal_arbitraje (nombres, apellidos, tipo_juez) VALUES
('Carlos Eduardo', 'Mendoza Silva', 'Arbitro_Externo'),      -- 1
('María Fernanda', 'Loaiza Torres', 'Juez_PAFD'),            -- 2
('Luis Alberto', 'Cueva Paredes', 'Vinculacion_Docente'),    -- 3
('Andrea Sofía', 'Jaramillo Vega', 'Vinculacion_Estudiante'),-- 4
('Diego Patricio', 'Ortega Guamán', 'Arbitro_Externo'),      -- 5
('Roberto Carlos', 'Paredes León', 'Juez_PAFD'),             -- 6
('Lucía Fernanda', 'Torres Vera', 'Arbitro_Externo');        -- 7

-- ============================================================================
-- 11. DEPORTISTAS (30 - 2 por cada una de las 15 delegaciones)
-- ============================================================================
INSERT INTO deportista (cedula, numero_carnet, primer_nombre, segundo_nombre, primer_apellido, segundo_apellido, genero, id_delegacion) VALUES
('1104510001', 'UNL-2024-001', 'Mateo', 'Andrés', 'Rojas', 'Pineda', 'Masculino', 1),
('1104510002', 'UNL-2024-002', 'Camila', 'Valentina', 'Sánchez', 'Morocho', 'Femenino', 1),
('1104510003', 'UNL-2024-003', 'Sebastián', 'Josué', 'Ludeña', 'Castro', 'Masculino', 2),
('1104510004', 'UNL-2024-004', 'Valeria', 'Nicolle', 'Aguirre', 'Salinas', 'Femenino', 2),
('1104510005', 'UNL-2024-005', 'Gabriel', 'Esteban', 'Tandazo', 'Vargas', 'Masculino', 3),
('1104510006', 'UNL-2024-006', 'Daniela', 'Alejandra', 'Bravo', 'Núñez', 'Femenino', 3),
('1104510007', 'UNL-2024-007', 'Cristian', 'Fabián', 'Quezada', 'León', 'Masculino', 4),
('1104510008', 'UNL-2024-008', 'Génesis', 'Paola', 'Armijos', 'Reyes', 'Femenino', 4),
('1104510009', 'UNL-2024-009', 'Kevin', 'Alexander', 'Carrión', 'Molina', 'Masculino', 5),
('1104510010', 'UNL-2024-010', 'Sofía', 'Maribel', 'Benítez', 'Flores', 'Femenino', 5),
('1105620011', 'UNL-2025-011', 'Santiago', 'David', 'Palacios', 'Reyes', 'Masculino', 6),
('1105620012', 'UNL-2025-012', 'Valentina', 'Sofía', 'Lozano', 'Cueva', 'Femenino', 6),
('1105620013', 'UNL-2025-013', 'Martín', 'Eduardo', 'Cordero', 'Silva', 'Masculino', 7),
('1105620014', 'UNL-2025-014', 'Isabella', 'María', 'Naranjo', 'Paredes', 'Femenino', 7),
('1105620015', 'UNL-2025-015', 'Adrián', 'Nicolás', 'Quinche', 'Vargas', 'Masculino', 8),
('1105620016', 'UNL-2025-016', 'Gabriela', 'Estefanía', 'Morocho', 'Luna', 'Femenino', 8),
('1105620017', 'UNL-2025-017', 'Emilio', 'José', 'Alvarado', 'Pineda', 'Masculino', 9),
('1105620018', 'UNL-2025-018', 'Juliana', 'Paola', 'Serrano', 'Mora', 'Femenino', 9),
('1105620019', 'UNL-2025-019', 'Braulio', 'Andrés', 'Espinoza', 'León', 'Masculino', 10),
('1105620020', 'UNL-2025-020', 'Antonella', 'Belén', 'Guerrero', 'Castro', 'Femenino', 10),
('1106730021', 'UNL-2026-021', 'Nicolás', 'Alejandro', 'Ortega', 'Maza', 'Masculino', 11),
('1106730022', 'UNL-2026-022', 'Renata', 'Camila', 'Benítez', 'Vidal', 'Femenino', 11),
('1106730023', 'UNL-2026-023', 'Leonardo', 'Fabián', 'Granda', 'Chamba', 'Masculino', 12),
('1106730024', 'UNL-2026-024', 'Samantha', 'Nicole', 'Aguirre', 'Tandazo', 'Femenino', 12),
('1106730025', 'UNL-2026-025', 'Damián', 'Josué', 'Ludeña', 'Ordoñez', 'Masculino', 13),
('1106730026', 'UNL-2026-026', 'Ariana', 'Valentina', 'Carrión', 'Yaguana', 'Femenino', 13),
('1106730027', 'UNL-2026-027', 'Matías', 'Esteban', 'Quezada', 'Macas', 'Masculino', 14),
('1106730028', 'UNL-2026-028', 'Doménica', 'Lucía', 'Armijos', 'Pardo', 'Femenino', 14),
('1106730029', 'UNL-2026-029', 'Joaquín', 'Rafael', 'Bravo', 'Velez', 'Masculino', 15),
('1106730030', 'UNL-2026-030', 'Emilia', 'Cristina', 'Rojas', 'Flores', 'Femenino', 15);

-- ============================================================================
-- 12. REGISTRO_DELEGACION (30: 5 en 2024 + 10 en 2025 + 15 en 2026)
-- ============================================================================
INSERT INTO registro_delegacion (fecha_registro, id_delegacion, id_competencia, id_delegado) VALUES
-- 2024: 5 facultades (IDs 1-5)
('2024-10-20 09:00:00', 1, 1, 1),  ('2024-10-20 09:30:00', 2, 1, 3),
('2024-10-20 10:00:00', 3, 1, 5),  ('2024-10-20 10:30:00', 4, 1, 7),
('2024-10-20 11:00:00', 5, 1, 9),
-- 2025: 10 facultades (IDs 6-15)
('2025-10-18 09:00:00', 1, 2, 1),  ('2025-10-18 09:20:00', 2, 2, 3),
('2025-10-18 09:40:00', 3, 2, 5),  ('2025-10-18 10:00:00', 4, 2, 7),
('2025-10-18 10:20:00', 5, 2, 9),  ('2025-10-19 09:00:00', 6, 2, 11),
('2025-10-19 09:20:00', 7, 2, 13), ('2025-10-19 09:40:00', 8, 2, 15),
('2025-10-19 10:00:00', 9, 2, 17), ('2025-10-19 10:20:00', 10, 2, 19),
-- 2026: 15 facultades (IDs 16-30)
('2026-10-16 09:00:00', 1, 3, 1),  ('2026-10-16 09:15:00', 2, 3, 3),
('2026-10-16 09:30:00', 3, 3, 5),  ('2026-10-16 09:45:00', 4, 3, 7),
('2026-10-16 10:00:00', 5, 3, 9),  ('2026-10-17 09:00:00', 6, 3, 11),
('2026-10-17 09:15:00', 7, 3, 13), ('2026-10-17 09:30:00', 8, 3, 15),
('2026-10-17 09:45:00', 9, 3, 17), ('2026-10-17 10:00:00', 10, 3, 19),
('2026-10-18 09:00:00', 11, 3, 21),('2026-10-18 09:15:00', 12, 3, 23),
('2026-10-18 09:30:00', 13, 3, 25),('2026-10-18 09:45:00', 14, 3, 27),
('2026-10-18 10:00:00', 15, 3, 29);

-- ============================================================================
-- 13. NOMINA_DEPORTISTA (60: 10 en 2024 + 20 en 2025 + 30 en 2026)
-- ============================================================================
INSERT INTO nomina_deportista (habilitado_juego, id_deportista, id_registro_delegacion)
SELECT TRUE, d.id_deportista, rd.id_registro_delegacion
FROM registro_delegacion rd
JOIN deportista d ON d.id_delegacion = rd.id_delegacion
ORDER BY rd.id_registro_delegacion, d.id_deportista;

-- ============================================================================
-- 14. GRUPOS (9 - todos <= 30 caracteres)
-- ============================================================================
INSERT INTO grupo (nombre_grupo, estado) VALUES
('Grupo A - Fútbol 2024', 'Conformado'),     -- 1
('Grupo Único - Basket 2024', 'Conformado'), -- 2
('Grupo A - Ecuavóley 2024', 'Conformado'),  -- 3
('Grupo A - Fútbol 2025', 'Conformado'),     -- 4
('Grupo A - Vóley 2025', 'Conformado'),      -- 5
('Grupo B - Vóley 2025', 'Conformado'),      -- 6
('Grupo A - Futsal 2026', 'Conformado'),     -- 7
('Grupo B - Futsal 2026', 'Conformado'),     -- 8
('Grupo Único - Vóley 2026', 'Conformado');  -- 9

-- ============================================================================
-- 15. EQUIPOS (18: 6 en 2024, 6 en 2025, 6 en 2026)
-- ============================================================================
INSERT INTO equipo (nombre_equipo, id_registro_delegacion, id_disciplina_categoria, id_delegado, id_grupo) VALUES
-- 2024 (IDs 1-6)
('Ingeniería FC', 1, 1, 1, 1),
('Leyes United', 2, 1, 3, 1),
('Salud Basket Damas', 3, 2, 6, 2),
('Educación Basket Damas', 5, 2, 10, 2),
('Agro Ecuavóley', 4, 3, 7, 3),
('Energía Ecuavóley', 1, 3, 1, 3),
-- 2025 (IDs 7-12)
('Ambiental FC', 13, 1, 15, 4),
('Marino FC', 14, 1, 17, 4),
('Arquitectura Vóley', 11, 7, 12, 5),
('Economía Vóley', 12, 7, 14, 5),
('Energía Vóley', 6, 7, 2, 6),
('Turismo Vóley', 15, 7, 20, 6),
-- 2026 (IDs 13-18)
('Robótica Futsal', 26, 8, 21, 7),
('Biotec Futsal', 27, 8, 23, 7),
('Fisioterapia Futsal', 29, 8, 27, 8),
('Energía Futsal', 16, 8, 1, 8),
('Artes Vóley Damas', 28, 7, 26, 9),
('Comercio Vóley Damas', 30, 7, 30, 9);

-- ============================================================================
-- 16. DEPORTISTA_CATEGORIA (18 inscripciones: 6 por edición)
-- ============================================================================
INSERT INTO deportista_categoria (fecha_inscripcion, dorsal, es_capitan, id_nomina_deportista, id_disciplina_categoria, id_prueba, id_equipo) VALUES
-- 2024 (IDs 1-6)
('2024-10-25 09:00:00', 10, TRUE, 1, 1, NULL, 1),
('2024-10-25 09:10:00', 7, TRUE, 3, 1, NULL, 2),
('2024-10-25 09:20:00', 12, TRUE, 6, 2, NULL, 3),
('2024-10-25 09:30:00', 8, TRUE, 10, 2, NULL, 4),
('2024-10-26 09:00:00', 101, FALSE, 5, 4, 1, NULL),
('2024-10-26 09:10:00', 102, FALSE, 9, 4, 1, NULL),
-- 2025 (IDs 7-12)
('2025-10-24 09:00:00', 9, TRUE, 25, 1, NULL, 7),
('2025-10-24 09:10:00', 11, TRUE, 27, 1, NULL, 8),
('2025-10-24 09:20:00', 4, TRUE, 22, 7, NULL, 9),
('2025-10-24 09:30:00', 6, TRUE, 24, 7, NULL, 10),
('2025-10-25 09:00:00', 201, FALSE, 26, 5, 3, NULL),
('2025-10-25 09:10:00', 202, FALSE, 28, 5, 3, NULL),
-- 2026 (IDs 13-18)
('2026-10-22 09:00:00', 10, TRUE, 51, 8, NULL, 13),
('2026-10-22 09:10:00', 7, TRUE, 53, 8, NULL, 14),
('2026-10-22 09:20:00', 8, TRUE, 57, 8, NULL, 15),
('2026-10-22 09:30:00', 5, TRUE, 56, 7, NULL, 17),
('2026-10-22 09:40:00', 12, TRUE, 60, 7, NULL, 18),
('2026-10-23 09:00:00', 301, FALSE, 52, 5, 4, NULL);

-- ============================================================================
-- 17. FASE_TORNEO (9: 3 por edición)
-- ============================================================================
INSERT INTO fase_torneo (nombre_fase, sistema_juego, fecha_inicio, fecha_fin) VALUES
('Fase de Grupos 2024', 'Todos_Contra_Todos', '2024-11-04', '2024-11-11'),        -- 1
('Finales Colectivos 2024', 'Eliminacion_Simple', '2024-11-15', '2024-11-18'),    -- 2
('Finales Individuales 2024', 'Eliminacion_Simple', '2024-11-15', '2024-11-16'),  -- 3
('Fase de Grupos 2025', 'Todos_Contra_Todos', '2025-11-03', '2025-11-10'),        -- 4
('Finales Colectivos 2025', 'Eliminacion_Simple', '2025-11-15', '2025-11-17'),    -- 5
('Finales Individuales 2025', 'Eliminacion_Simple', '2025-11-14', '2025-11-16'),  -- 6
('Fase de Grupos 2026', 'Todos_Contra_Todos', '2026-11-02', '2026-11-09'),        -- 7
('Finales Colectivos 2026', 'Eliminacion_Simple', '2026-11-14', '2026-11-16'),    -- 8
('Finales Individuales 2026', 'Eliminacion_Simple', '2026-11-14', '2026-11-15');  -- 9

-- ============================================================================
-- 18. ENCUENTROS (12: 4 por edición, sin choque de escenario ni juez)
-- ============================================================================
INSERT INTO encuentro (fecha_encuentro, hora_programada, numero_ronda_serie, estado, id_disciplina_categoria, id_prueba, id_fase, id_escenario, id_juez) VALUES
-- 2024 (IDs 1-4)
('2024-11-16', '15:00:00', 1, 'Finalizado', 1, NULL, 2, 1, 1),
('2024-11-16', '17:00:00', 1, 'Finalizado', 2, NULL, 2, 2, 2),
('2024-11-15', '16:00:00', 1, 'Finalizado', 3, NULL, 2, 3, 3),
('2024-11-15', '09:30:00', 1, 'Finalizado', 4, 1, 3, 4, 4),
-- 2025 (IDs 5-8)
('2025-11-16', '10:00:00', 1, 'Finalizado', 1, NULL, 5, 1, 1),
('2025-11-07', '15:00:00', 1, 'Finalizado', 7, NULL, 4, 6, 6),
('2025-11-16', '16:00:00', 1, 'Finalizado', 7, NULL, 5, 6, 6),
('2025-11-15', '09:00:00', 1, 'Finalizado', 5, 3, 6, 4, 3),
-- 2026 (IDs 9-12)
('2026-11-06', '15:00:00', 1, 'Finalizado', 8, NULL, 7, 7, 7),
('2026-11-15', '17:00:00', 1, 'Finalizado', 8, NULL, 8, 7, 7),
('2026-11-15', '15:00:00', 1, 'Finalizado', 7, NULL, 8, 6, 6),
('2026-11-14', '10:00:00', 1, 'Finalizado', 5, 4, 9, 4, 4);

-- ============================================================================
-- 19. PARTICIPACIONES (24: 2 competidores por encuentro)
-- ============================================================================
INSERT INTO participacion (bando, marcador_puntos, marcador_tiempo, puesto_final, es_ganador, observaciones, id_encuentro, id_equipo, id_deportista) VALUES
-- 2024
('Local', 3, NULL, 1, TRUE, 'Campeón Fútbol 9 2024', 1, 1, NULL),
('Visitante', 1, NULL, 2, FALSE, 'Subcampeón Fútbol 9 2024', 1, 2, NULL),
('Local', 48, NULL, 1, TRUE, 'Campeón Baloncesto Damas 2024', 2, 3, NULL),
('Visitante', 42, NULL, 2, FALSE, NULL, 2, 4, NULL),
('Local', 2, NULL, 1, TRUE, 'Campeón Ecuavóley 2024', 3, 5, NULL),
('Visitante', 0, NULL, 2, FALSE, NULL, 3, 6, NULL),
('Carril 3', NULL, '11.42s', 1, TRUE, 'Oro 100m planos', 4, NULL, 5),
('Carril 5', NULL, '11.89s', 2, FALSE, 'Plata 100m planos', 4, NULL, 9),
-- 2025
('Local', 4, NULL, 1, TRUE, 'Campeón Fútbol 9 2025', 5, 7, NULL),
('Visitante', 2, NULL, 2, FALSE, NULL, 5, 8, NULL),
('Local', 2, NULL, 1, TRUE, 'Triunfo en grupos', 6, 9, NULL),
('Visitante', 1, NULL, 2, FALSE, NULL, 6, 10, NULL),
('Local', 3, NULL, 1, TRUE, 'Campeón Vóley Damas 2025', 7, 11, NULL),
('Visitante', 1, NULL, 2, FALSE, NULL, 7, 12, NULL),
('Carril 2', NULL, '26.15s', 1, TRUE, 'Oro 200m Damas', 8, NULL, 16),
('Carril 4', NULL, '26.80s', 2, FALSE, 'Plata 200m Damas', 8, NULL, 18),
-- 2026
('Local', 5, NULL, 1, TRUE, 'Triunfo en grupos', 9, 13, NULL),
('Visitante', 2, NULL, 2, FALSE, NULL, 9, 14, NULL),
('Local', 4, NULL, 1, TRUE, 'Campeón Futsal 2026', 10, 15, NULL),
('Visitante', 3, NULL, 2, FALSE, NULL, 10, 16, NULL),
('Local', 3, NULL, 1, TRUE, 'Campeón Vóley Damas 2026', 11, 17, NULL),
('Visitante', 2, NULL, 2, FALSE, NULL, 11, 18, NULL),
('Foso A', NULL, '5.45m', 1, TRUE, 'Oro Salto Longitud Damas', 12, NULL, 22),
('Foso A', NULL, '5.12m', 2, FALSE, 'Plata Salto Longitud Damas', 12, NULL, 28);

-- ============================================================================
-- 20. SANCIONES (9: 3 por edición, con multas pagadas e impagas)
-- ============================================================================
INSERT INTO sancion (tipo_sancion, partidos_suspension, multa_economica, multa_pagada, id_encuentro, id_deportista, id_juez) VALUES
('Tarjeta_Amarilla', 0, 1.00, TRUE, 1, 1, 1),   -- 1
('Tarjeta_Roja', 1, 2.00, TRUE, 1, 3, 1),       -- 2
('Sancion_Barra', 0, 5.00, FALSE, 2, 6, 2),     -- 3 (Impaga)
('Tarjeta_Amarilla', 0, 1.00, TRUE, 5, 15, 1),  -- 4
('Tarjeta_Roja', 1, 2.00, TRUE, 5, 17, 1),      -- 5
('Tarjeta_Amarilla', 0, 1.00, FALSE, 6, 14, 6), -- 6 (Impaga)
('Tarjeta_Amarilla', 0, 1.00, TRUE, 9, 23, 7),  -- 7
('Tarjeta_Roja', 1, 2.00, TRUE, 10, 27, 7),     -- 8
('Sancion_Barra', 0, 5.00, FALSE, 11, 30, 6);   -- 9 (Impaga)

-- ============================================================================
-- 21. PREMIACIONES (12: 4 por edición, coherentes con Trigger #8)
-- ============================================================================

INSERT INTO premiacion (puesto, tipo_premio, fecha_premiacion, observaciones, id_competencia, id_disciplina_categoria, id_prueba, id_equipo, id_deportista) VALUES
(1, 'Trofeo_Campeon', '2024-11-18', 'Campeón Fútbol 9 2024', 1, 1, NULL, 1, NULL),
(2, 'Trofeo_Vicecampeon', '2024-11-18', 'Vicecampeón Fútbol 9 2024', 1, 1, NULL, 2, NULL),
(1, 'Trofeo_Campeon', '2024-11-18', 'Campeón Baloncesto Damas 2024', 1, 2, NULL, 3, NULL),
(1, 'Medalla_Oro', '2024-11-18', 'Oro 100m planos 2024', 1, 4, 1, NULL, 5),
(1, 'Trofeo_Campeon', '2025-11-17', 'Campeón Fútbol 9 2025', 2, 1, NULL, 7, NULL),
(1, 'Trofeo_Campeon', '2025-11-17', 'Campeón Vóley Damas 2025', 2, 7, NULL, 11, NULL),
(1, 'Medalla_Oro', '2025-11-17', 'Oro 200m Damas 2025', 2, 5, 3, NULL, 16),
(2, 'Medalla_Plata', '2025-11-17', 'Plata 200m Damas 2025', 2, 5, 3, NULL, 18),
(1, 'Trofeo_Campeon', '2026-11-16', 'Campeón Futsal 2026', 3, 8, NULL, 15, NULL),
(1, 'Trofeo_Campeon', '2026-11-16', 'Campeón Vóley Damas 2026', 3, 7, NULL, 17, NULL),
(1, 'Medalla_Oro', '2026-11-16', 'Oro Salto Longitud Damas 2026', 3, 5, 4, NULL, 22),
(2, 'Medalla_Plata', '2026-11-16', 'Plata Salto Longitud Damas 2026', 3, 5, 4, NULL, 28);

-- ============================================================================
-- 22. PAGOS (12: inscripciones y multas; 3 con comprobante NULL para Trigger #9)
-- ============================================================================
INSERT INTO pago (concepto, monto, fecha_pago, comprobante, id_deportista_categoria, id_sancion) VALUES
('Inscripcion', 2.00, '2024-10-25 10:00:00', 'COMP-2024-0001', 1, NULL),
('Inscripcion', 2.00, '2024-10-25 10:10:00', NULL, 2, NULL),
('Multa Amarilla', 1.00, '2024-11-17 09:00:00', 'COMP-2024-0003', NULL, 1),
('Multa Roja', 2.00, '2024-11-17 09:15:00', 'COMP-2024-0004', NULL, 2),
('Inscripcion', 2.00, '2025-10-24 10:00:00', 'COMP-2025-0001', 7, NULL),
('Inscripcion', 2.50, '2025-10-24 10:10:00', NULL, 9, NULL),
('Multa Amarilla', 1.00, '2025-11-17 09:00:00', 'COMP-2025-0003', NULL, 4),
('Multa Roja', 2.00, '2025-11-17 09:15:00', 'COMP-2025-0004', NULL, 5),
('Inscripcion', 2.50, '2026-10-22 10:00:00', 'COMP-2026-0001', 13, NULL),
('Inscripcion', 2.50, '2026-10-22 10:10:00', NULL, 16, NULL),
('Multa Amarilla', 1.00, '2026-11-07 09:00:00', 'COMP-2026-0003', NULL, 7),
('Multa Roja', 2.00, '2026-11-16 09:15:00', 'COMP-2026-0004', NULL, 8);