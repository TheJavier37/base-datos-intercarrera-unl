USE db_competencias_deportivas_javierguarnizo;

-- ============================================================================
-- CATÁLOGOS BASE (REUTILIZABLES PARA 2024, 2025 Y 2026)
-- ============================================================================

-- 1. Facultades (5)
INSERT INTO facultad (nombre_facultad, siglas) VALUES
('Facultad de la Energía, las Industrias y los Recursos Naturales no Renovables', 'FEIRNNR'),
('Facultad Jurídica, Social y Administrativa', 'FJSA'),
('Facultad de la Salud Humana', 'FSH'),
('Facultad Agropecuaria y de Recursos Naturales Renovables', 'FARNR'),
('Facultad de la Educación, el Arte y la Comunicación', 'FEAC');

-- 2. Carreras (6)
INSERT INTO carrera (nombre_carrera, id_facultad) VALUES
('Ingeniería en Computación', 1),
('Ingeniería Civil', 1),
('Derecho', 2),
('Medicina', 3),
('Medicina Veterinaria', 4),
('Pedagogía de la Actividad Física y Deporte', 5);

-- 3. Delegaciones (5 - una por facultad)
INSERT INTO delegacion (nombre_delegacion, id_facultad) VALUES
('Delegación Energía e Industrias', 1),
('Delegación Jurídica y Social', 2),
('Delegación Salud Humana', 3),
('Delegación Agropecuaria', 4),
('Delegación Educación y Arte', 5);

-- 4. Disciplinas (5)
INSERT INTO disciplina (nombre_disciplina, costo_inscripcion, min_jugadores, max_jugadores) VALUES
('Fútbol 9', 2.00, 9, 15),
('Baloncesto', 2.00, 5, 12),
('Ecuavóley', 2.00, 3, 6),
('Atletismo', 2.00, 1, 1),
('Ajedrez', 2.00, 1, 1);

-- 5. Categorías (5)
INSERT INTO categoria (nombre_categoria, genero) VALUES
('Única Varones', 'Varones'),
('Única Damas', 'Damas'),
('Novatos Varones', 'Varones'),
('Novatos Damas', 'Damas'),
('Abierta Mixto', 'Mixto');

-- 6. Disciplina - Categoría (5)
INSERT INTO disciplina_categoria (id_disciplina, id_categoria) VALUES
(1, 1), -- 1: Fútbol 9 - Única Varones
(2, 2), -- 2: Baloncesto - Única Damas
(3, 5), -- 3: Ecuavóley - Abierta Mixto
(4, 1), -- 4: Atletismo - Única Varones
(5, 5); -- 5: Ajedrez - Abierta Mixto

-- 7. Pruebas específicas (5 - para deportes individuales)
INSERT INTO prueba (nombre_prueba, id_disciplina_categoria) VALUES
('100 metros planos', 4),
('400 metros planos', 4),
('Salto de longitud', 4),
('Ajedrez Clásico', 5),
('Ajedrez Blitz 5+3', 5);

-- 8. Escenarios (5)
INSERT INTO escenario (nombre_escenario, ubicacion, capacidad) VALUES
('Estadio Universitario UNL', 'Campus La Argelia - Zona Deportiva', 1500),
('Coliseo de Baloncesto UNL', 'Campus La Argelia - Bloque Central', 800),
('Canchas de Ecuavóley FEIRNNR', 'Campus La Argelia - Sector Norte', 300),
('Pista Atlética Universitaria', 'Campus La Argelia - Estadio', 1200),
('Salón Social de Bienestar Universitario', 'Campus La Argelia - Edificio Administrativo', 150);

-- 9. Personal de Arbitraje (5)
INSERT INTO personal_arbitraje (nombres, apellidos, tipo_juez) VALUES
('Carlos Eduardo', 'Mendoza Silva', 'Arbitro_Externo'),
('María Fernanda', 'Loaiza Torres', 'Juez_PAFD'),
('Luis Alberto', 'Cueva Paredes', 'Vinculacion_Docente'),
('Andrea Sofía', 'Jaramillo Vega', 'Vinculacion_Estudiante'),
('Diego Patricio', 'Ortega Guamán', 'Arbitro_Externo');

-- ============================================================================
-- PRIMERA EDICIÓN: JUEGOS DEPORTIVOS INTERCARRERAS UNL 2024
-- ============================================================================

-- 10. Competencia (Edición 2024 -> id_competencia = 1)
INSERT INTO competencia (nombre_competencia, fecha_inicio, fecha_fin, fecha_inicio_inscripcion, fecha_fin_inscripcion) VALUES
('Juegos Deportivos Estudiantiles Intercarreras UNL 2024', '2024-11-04', '2024-11-18', '2024-10-14', '2024-10-30');

-- 11. Deportistas (10 - dos por cada delegación)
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
('1104510010', 'UNL-2024-010', 'Sofía', 'Maribel', 'Benítez', 'Flores', 'Femenino', 5);

-- 12. Registro de Delegaciones 2024 (5)
INSERT INTO registro_delegacion (fecha_registro, id_delegacion, id_competencia, id_delegado) VALUES
('2024-10-20 09:30:00', 1, 1, 1),
('2024-10-21 10:15:00', 2, 1, 3),
('2024-10-22 11:00:00', 3, 1, 5),
('2024-10-23 14:20:00', 4, 1, 7),
('2024-10-24 16:00:00', 5, 1, 9);

-- 13. Nómina de Deportistas 2024 (10)
INSERT INTO nomina_deportista (habilitado_juego, id_deportista, id_registro_delegacion) VALUES
(TRUE, 1, 1),
(TRUE, 2, 1),
(TRUE, 3, 2),
(TRUE, 4, 2),
(TRUE, 5, 3),
(TRUE, 6, 3),
(TRUE, 7, 4),
(TRUE, 8, 4),
(TRUE, 9, 5),
(TRUE, 10, 5);

-- 14. Grupos 2024 (5)
INSERT INTO grupo (nombre_grupo, estado) VALUES
('Grupo A - Fútbol 2024', 'Conformado'),
('Grupo B - Fútbol 2024', 'Conformado'),
('Grupo Único - Basket 2024', 'Conformado'),
('Grupo A - Ecuavóley 2024', 'Conformado'),
('Serie Única - Pista 2024', 'Conformado');

-- 15. Equipos 2024 (5)
INSERT INTO equipo (nombre_equipo, id_registro_delegacion, id_disciplina_categoria, id_delegado, id_grupo) VALUES
('Ingeniería FC', 1, 1, 1, 1),        -- 1: Fútbol 9 Varones
('Leyes United', 2, 1, 3, 1),         -- 2: Fútbol 9 Varones
('Salud Basket Damas', 3, 2, 6, 3),   -- 3: Baloncesto Damas
('Educación Basket Damas', 5, 2, 10, 3), -- 4: Baloncesto Damas
('Agro Ecuavóley Mixto', 4, 3, 7, 4); -- 5: Ecuavóley Mixto

-- 16. Inscripciones en Categoría/Prueba (10)
INSERT INTO deportista_categoria (fecha_inscripcion, dorsal, es_capitan, id_nomina_deportista, id_disciplina_categoria, id_prueba, id_equipo) VALUES
('2024-10-25 10:00:00', 10, TRUE, 1, 1, NULL, 1),   -- Mateo en Fútbol 9
('2024-10-25 10:05:00', 7, TRUE, 3, 1, NULL, 2),    -- Sebastián en Fútbol 9
('2024-10-25 10:10:00', 12, TRUE, 6, 2, NULL, 3),   -- Daniela en Baloncesto Damas
('2024-10-25 10:15:00', 8, TRUE, 10, 2, NULL, 4),   -- Sofía en Baloncesto Damas
('2024-10-25 10:20:00', 5, TRUE, 7, 3, NULL, 5),    -- Cristian en Ecuavóley
('2024-10-26 09:00:00', 101, FALSE, 5, 4, 1, NULL), -- Gabriel en Atletismo 100m
('2024-10-26 09:05:00', 102, FALSE, 9, 4, 1, NULL), -- Kevin en Atletismo 100m
('2024-10-26 09:10:00', NULL, FALSE, 2, 5, 4, NULL),-- Camila en Ajedrez Clásico
('2024-10-26 09:15:00', NULL, FALSE, 4, 5, 4, NULL),-- Valeria en Ajedrez Clásico
('2024-10-26 09:20:00', 9, FALSE, 8, 3, NULL, 5);   -- Génesis en Ecuavóley

-- 17. Fases del Torneo 2024 (5)
INSERT INTO fase_torneo (nombre_fase, sistema_juego, fecha_inicio, fecha_fin) VALUES
('Fase de Grupos 2024', 'Todos_Contra_Todos', '2024-11-04', '2024-11-11'),
('Semifinales 2024', 'Eliminacion_Simple', '2024-11-12', '2024-11-14'),
('Finales Colectivos 2024', 'Eliminacion_Simple', '2024-11-15', '2024-11-18'),
('Rondas Suizas Ajedrez 2024', 'Sistema_Suizo', '2024-11-06', '2024-11-08'),
('Finales Atletismo 2024', 'Eliminacion_Simple', '2024-11-15', '2024-11-16');

-- 18. Encuentros 2024 (5)
INSERT INTO encuentro (fecha_encuentro, hora_programada, numero_ronda_serie, estado, id_disciplina_categoria, id_prueba, id_fase, id_escenario, id_juez) VALUES
('2024-11-05', '10:00:00', 1, 'Finalizado', 1, NULL, 1, 1, 1), -- 1: Fútbol 9 (Grupo)
('2024-11-16', '15:00:00', 1, 'Finalizado', 1, NULL, 3, 1, 5), -- 2: Fútbol 9 (Final)
('2024-11-16', '17:00:00', 1, 'Finalizado', 2, NULL, 3, 2, 2), -- 3: Baloncesto Damas (Final)
('2024-11-15', '09:30:00', 1, 'Finalizado', 4, 1, 5, 4, 3),    -- 4: Atletismo 100m planos
('2024-11-07', '14:00:00', 3, 'Finalizado', 5, 4, 4, 5, 4);    -- 5: Ajedrez Clásico Ronda 3

-- 19. Participaciones 2024 (10 - dos competidores por encuentro)
INSERT INTO participacion (bando, marcador_puntos, marcador_tiempo, puesto_final, es_ganador, observaciones, id_encuentro, id_equipo, id_deportista) VALUES
('Local', 2, NULL, 1, TRUE, 'Partido disputado sin novedades', 1, 1, NULL),
('Visitante', 1, NULL, 2, FALSE, NULL, 1, 2, NULL),
('Local', 3, NULL, 1, TRUE, 'Campeón Fútbol 9 2024', 2, 1, NULL),
('Visitante', 1, NULL, 2, FALSE, 'Subcampeón Fútbol 9 2024', 2, 2, NULL),
('Local', 48, NULL, 1, TRUE, 'Campeón Baloncesto Damas 2024', 3, 3, NULL),
('Visitante', 42, NULL, 2, FALSE, 'Subcampeón Baloncesto Damas 2024', 3, 4, NULL),
('Carril 3', NULL, '11.42s', 1, TRUE, 'Mejor marca del torneo', 4, NULL, 5),
('Carril 5', NULL, '11.89s', 2, FALSE, NULL, 4, NULL, 9),
('Blancas', 1, NULL, 1, TRUE, 'Jaque mate en 34 jugadas', 5, NULL, 2),
('Negras', 0, NULL, 2, FALSE, NULL, 5, NULL, 4);

-- 20. Sanciones 2024 (5)
INSERT INTO sancion (tipo_sancion, partidos_suspension, multa_economica, multa_pagada, id_encuentro, id_deportista, id_juez) VALUES
('Tarjeta_Amarilla', 0, 1.00, TRUE, 1, 1, 1),
('Tarjeta_Roja', 1, 2.00, TRUE, 1, 3, 1),
('Tarjeta_Amarilla', 0, 1.00, TRUE, 2, 1, 5),
('Sancion_Barra', 0, 5.00, TRUE, 3, 6, 2),
('Descalificacion_Pista', 0, 0.00, TRUE, 4, 9, 3);

-- 21. Premiaciones 2024 (5)
INSERT INTO premiacion (puesto, tipo_premio, fecha_premiacion, observaciones, id_competencia, id_disciplina_categoria, id_prueba, id_equipo, id_deportista) VALUES
(1, 'Trofeo_Campeon', '2024-11-18', 'Campeón absoluto Fútbol 9 2024', 1, 1, NULL, 1, NULL),
(2, 'Trofeo_Vicecampeon', '2024-11-18', 'Vicecampeón Fútbol 9 2024', 1, 1, NULL, 2, NULL),
(1, 'Trofeo_Campeon', '2024-11-18', 'Campeón Baloncesto Damas 2024', 1, 2, NULL, 3, NULL),
(1, 'Medalla_Oro', '2024-11-18', 'Ganador 100m planos 2024', 1, 4, 1, NULL, 5),
(1, 'Medalla_Oro', '2024-11-18', 'Ganadora Ajedrez Clásico 2024', 1, 5, 4, NULL, 2);

-- 22. Pagos 2024 (6 - inscripciones y multas)
INSERT INTO pago (concepto, monto, fecha_pago, comprobante, id_deportista_categoria, id_sancion) VALUES
('Inscripcion', 2.00, '2024-10-25 10:30:00', 'COMP-2024-0001', 1, NULL),
('Inscripcion', 2.00, '2024-10-25 10:35:00', 'COMP-2024-0002', 2, NULL),
('Inscripcion', 2.00, '2024-10-25 10:40:00', 'COMP-2024-0003', 3, NULL),
('Multa Amarilla', 1.00, '2024-11-06 09:00:00', 'COMP-2024-0004', NULL, 1),
('Multa Roja', 2.00, '2024-11-06 09:15:00', 'COMP-2024-0005', NULL, 2),
('Otro', 5.00, '2024-11-17 11:00:00', 'COMP-2024-0006', NULL, 4);