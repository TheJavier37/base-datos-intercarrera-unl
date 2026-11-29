USE db_competencias_deportivas_javierguarnizo;

-- ============================================================================
-- AMPLIACIÓN DE CATÁLOGOS PARA LA EDICIÓN 2025
-- ============================================================================

-- Nuevas Carreras (id_carrera: 7, 8)
INSERT INTO carrera (nombre_carrera, id_facultad) VALUES
('Arquitectura', 1),
('Contabilidad y Auditoría', 2);

-- Nuevas Disciplinas (id_disciplina: 6, 7)
INSERT INTO disciplina (nombre_disciplina, costo_inscripcion, min_jugadores, max_jugadores) VALUES
('Voleibol Sala', 2.50, 6, 12),
('Tenis de Mesa', 2.00, 1, 1);

-- Nuevas Disciplina - Categoría (id_disciplina_categoria: 6, 7, 8)
INSERT INTO disciplina_categoria (id_disciplina, id_categoria) VALUES
(6, 2), -- 6: Voleibol Sala - Única Damas
(7, 1), -- 7: Tenis de Mesa - Única Varones
(4, 2); -- 8: Atletismo - Única Damas

-- Nuevas Pruebas (id_prueba: 6, 7, 8)
INSERT INTO prueba (nombre_prueba, id_disciplina_categoria) VALUES
('Individual Varones', 7),
('200 metros planos Damas', 8),
('Salto de longitud Damas', 8);

-- Nuevo Escenario (id_escenario: 6)
INSERT INTO escenario (nombre_escenario, ubicacion, capacidad) VALUES
('Coliseo Cubierto de Voleibol UNL', 'Campus La Argelia - Sector Sur', 600);

-- Nuevo Personal de Arbitraje (id_juez: 6)
INSERT INTO personal_arbitraje (nombres, apellidos, tipo_juez) VALUES
('Roberto Carlos', 'Paredes León', 'Juez_PAFD');

-- ============================================================================
-- SEGUNDA EDICIÓN: JUEGOS DEPORTIVOS INTERCARRERAS UNL 2025
-- ============================================================================

-- 1. Competencia (Edición 2025 -> id_competencia = 2)
INSERT INTO competencia (nombre_competencia, fecha_inicio, fecha_fin, fecha_inicio_inscripcion, fecha_fin_inscripcion) VALUES
('Juegos Deportivos Estudiantiles Intercarreras UNL 2025', '2025-11-03', '2025-11-17', '2025-10-13', '2025-10-29');

-- 2. Nuevos Deportistas 2025 (id_deportista: 11 al 20)
INSERT INTO deportista (cedula, numero_carnet, primer_nombre, segundo_nombre, primer_apellido, segundo_apellido, genero, id_delegacion) VALUES
('1105620011', 'UNL-2025-011', 'Diego', 'Fernando', 'Maza', 'Cueva', 'Masculino', 1),
('1105620012', 'UNL-2025-012', 'doménica', 'Estefanía', 'Granda', 'Peña', 'Femenino', 1),
('1105620013', 'UNL-2025-013', 'Alejandro', 'David', 'Velez', 'Romero', 'Masculino', 2),
('1105620014', 'UNL-2025-014', 'karla', 'Michelle', 'Pardo', 'Serrano', 'Femenino', 2),
('1105620015', 'UNL-2025-015', 'Josué', 'Ismael', 'Espinosa', 'Soto', 'Masculino', 3),
('1105620016', 'UNL-2025-016', 'Nathaly', 'Gabriela', 'Ríos', 'Macas', 'Femenino', 3),
('1105620017', 'UNL-2025-017', 'Byron', 'Patricio', 'Chamba', 'Gómez', 'Masculino', 4),
('1105620018', 'UNL-2025-018', 'Melissa', 'Andrea', 'Ordoñez', 'Cruz', 'Femenino', 4),
('1105620019', 'UNL-2025-019', 'Steven', 'Rafael', 'Yaguana', 'Díaz', 'Masculino', 5),
('1105620020', 'UNL-2025-020', 'Paula', 'Cristina', 'Vidal', 'Méndez', 'Femenino', 5);

-- 3. Registro de Delegaciones 2025 (id_registro_delegacion: 6 al 10)
INSERT INTO registro_delegacion (fecha_registro, id_delegacion, id_competencia, id_delegado) VALUES
('2025-10-18 09:00:00', 1, 2, 11),
('2025-10-19 10:30:00', 2, 2, 13),
('2025-10-20 11:15:00', 3, 2, 15),
('2025-10-21 15:00:00', 4, 2, 17),
('2025-10-22 16:45:00', 5, 2, 19);

-- 4. Nómina de Deportistas 2025 (id_nomina_deportista: 11 al 20)
INSERT INTO nomina_deportista (habilitado_juego, id_deportista, id_registro_delegacion) VALUES
(TRUE, 11, 6),
(TRUE, 12, 6),
(TRUE, 13, 7),
(TRUE, 14, 7),
(TRUE, 15, 8),
(TRUE, 16, 8),
(TRUE, 17, 9),
(TRUE, 18, 9),
(TRUE, 19, 10),
(TRUE, 20, 10);

-- 5. Grupos 2025 (id_grupo: 6 al 10)
INSERT INTO grupo (nombre_grupo, estado) VALUES
('Grupo A - Voleibol 2025', 'Conformado'),
('Grupo B - Voleibol 2025', 'Conformado'),
('Grupo Único - Fútbol 2025', 'Conformado'),
('Llave A - Tenis Mesa 2025', 'Conformado'),
('Serie Única - Pista 2025', 'Conformado');

-- 6. Equipos 2025 (id_equipo: 6 al 10)
INSERT INTO equipo (nombre_equipo, id_registro_delegacion, id_disciplina_categoria, id_delegado, id_grupo) VALUES
('Energía Vóley Damas', 6, 6, 12, 6),    -- 6: Voleibol Sala Damas
('Derecho Vóley Damas', 7, 6, 14, 6),    -- 7: Voleibol Sala Damas
('Salud Fútbol 9', 8, 1, 15, 8),         -- 8: Fútbol 9 Varones
('Agro Fútbol 9', 9, 1, 17, 8),          -- 9: Fútbol 9 Varones
('Educación Ecuavóley', 10, 3, 19, 6);   -- 10: Ecuavóley Mixto

-- 7. Inscripciones en Categoría/Prueba 2025 (id_deportista_categoria: 11 al 20)
INSERT INTO deportista_categoria (fecha_inscripcion, dorsal, es_capitan, id_nomina_deportista, id_disciplina_categoria, id_prueba, id_equipo) VALUES
('2025-10-24 09:00:00', 4, TRUE, 12, 6, NULL, 6),   -- Doménica en Voleibol Sala
('2025-10-24 09:10:00', 11, TRUE, 14, 6, NULL, 7),  -- Karla en Voleibol Sala
('2025-10-24 09:20:00', 9, TRUE, 15, 1, NULL, 8),   -- Josué en Fútbol 9
('2025-10-24 09:30:00', 10, TRUE, 17, 1, NULL, 9),  -- Byron en Fútbol 9
('2025-10-24 09:40:00', 3, TRUE, 19, 3, NULL, 10),  -- Steven en Ecuavóley
('2025-10-25 10:00:00', NULL, FALSE, 11, 7, 6, NULL),-- Diego en Tenis de Mesa
('2025-10-25 10:10:00', NULL, FALSE, 13, 7, 6, NULL),-- Alejandro en Tenis de Mesa
('2025-10-25 10:20:00', 201, FALSE, 16, 8, 7, NULL), -- Nathaly en Atletismo 200m Damas
('2025-10-25 10:30:00', 202, FALSE, 18, 8, 7, NULL), -- Melissa en Atletismo 200m Damas
('2025-10-25 10:40:00', 203, FALSE, 20, 8, 7, NULL); -- Paula en Atletismo 200m Damas

-- 8. Fases del Torneo 2025 (id_fase: 6 al 10)
INSERT INTO fase_torneo (nombre_fase, sistema_juego, fecha_inicio, fecha_fin) VALUES
('Fase de Grupos 2025', 'Todos_Contra_Todos', '2025-11-03', '2025-11-10'),
('Cuartos de Final 2025', 'Eliminacion_Simple', '2025-11-11', '2025-11-12'),
('Semifinales 2025', 'Eliminacion_Simple', '2025-11-13', '2025-11-14'),
('Finales Colectivos 2025', 'Eliminacion_Simple', '2025-11-15', '2025-11-17'),
('Finales Individuales 2025', 'Eliminacion_Simple', '2025-11-14', '2025-11-16');

-- 9. Encuentros 2025 (id_encuentro: 6 al 10)
INSERT INTO encuentro (fecha_encuentro, hora_programada, numero_ronda_serie, estado, id_disciplina_categoria, id_prueba, id_fase, id_escenario, id_juez) VALUES
('2025-11-05', '11:00:00', 1, 'Finalizado', 6, NULL, 6, 6, 6),  -- 6: Voleibol Sala (Grupo)
('2025-11-16', '16:00:00', 1, 'Finalizado', 6, NULL, 9, 6, 6),  -- 7: Voleibol Sala (Final)
('2025-11-16', '10:00:00', 1, 'Finalizado', 1, NULL, 9, 1, 1),  -- 8: Fútbol 9 (Final)
('2025-11-15', '14:30:00', 1, 'Finalizado', 7, 6, 10, 5, 4),    -- 9: Tenis de Mesa (Final)
('2025-11-15', '09:00:00', 1, 'Finalizado', 8, 7, 10, 4, 3);    -- 10: Atletismo 200m Damas

-- 10. Participaciones 2025 (id_participacion: 11 al 21)
INSERT INTO participacion (bando, marcador_puntos, marcador_tiempo, puesto_final, es_ganador, observaciones, id_encuentro, id_equipo, id_deportista) VALUES
('Local', 2, NULL, 1, TRUE, 'Sets: 25-18, 25-21', 6, 6, NULL),
('Visitante', 0, NULL, 2, FALSE, NULL, 6, 7, NULL),
('Local', 3, NULL, 1, TRUE, 'Campeón Voleibol Sala 2025', 7, 6, NULL),
('Visitante', 1, NULL, 2, FALSE, 'Subcampeón Voleibol Sala 2025', 7, 7, NULL),
('Local', 4, NULL, 1, TRUE, 'Campeón Fútbol 9 2025', 8, 8, NULL),
('Visitante', 2, NULL, 2, FALSE, 'Subcampeón Fútbol 9 2025', 8, 9, NULL),
('Mesa 1 - A', 3, NULL, 1, TRUE, 'Victoria 3 sets a 1', 9, NULL, 11),
('Mesa 1 - B', 1, NULL, 2, FALSE, NULL, 9, NULL, 13),
('Carril 2', NULL, '26.15s', 1, TRUE, 'Récord intercarreras', 10, NULL, 16),
('Carril 4', NULL, '26.80s', 2, FALSE, NULL, 10, NULL, 18),
('Carril 6', NULL, '27.45s', 3, FALSE, NULL, 10, NULL, 20);

-- 11. Sanciones 2025 (id_sancion: 6 al 10)
INSERT INTO sancion (tipo_sancion, partidos_suspension, multa_economica, multa_pagada, id_encuentro, id_deportista, id_juez) VALUES
('Tarjeta_Amarilla', 0, 1.00, TRUE, 8, 15, 1),
('Tarjeta_Roja', 1, 2.00, TRUE, 8, 17, 1),
('Tarjeta_Amarilla', 0, 1.00, TRUE, 6, 14, 6),
('Sancion_Barra', 0, 5.00, TRUE, 7, 12, 6),
('Descalificacion_Pista', 0, 0.00, TRUE, 10, 20, 3);

-- 12. Premiaciones 2025 (id_premiacion: 6 al 10)
INSERT INTO premiacion (puesto, tipo_premio, fecha_premiacion, observaciones, id_competencia, id_disciplina_categoria, id_prueba, id_equipo, id_deportista) VALUES
(1, 'Trofeo_Campeon', '2025-11-17', 'Campeón Voleibol Sala Damas 2025', 2, 6, NULL, 6, NULL),
(2, 'Trofeo_Vicecampeon', '2025-11-17', 'Vicecampeón Voleibol Sala Damas 2025', 2, 6, NULL, 7, NULL),
(1, 'Trofeo_Campeon', '2025-11-17', 'Campeón Fútbol 9 2025', 2, 1, NULL, 8, NULL),
(1, 'Medalla_Oro', '2025-11-17', 'Campeón Tenis de Mesa 2025', 2, 7, 6, NULL, 11),
(1, 'Medalla_Oro', '2025-11-17', 'Ganadora 200m planos Damas 2025', 2, 8, 7, NULL, 16);

-- 13. Pagos 2025 (id_pago: 7 al 12)
INSERT INTO pago (concepto, monto, fecha_pago, comprobante, id_deportista_categoria, id_sancion) VALUES
('Inscripcion', 2.50, '2025-10-24 10:00:00', 'COMP-2025-0001', 11, NULL),
('Inscripcion', 2.50, '2025-10-24 10:05:00', 'COMP-2025-0002', 12, NULL),
('Inscripcion', 2.00, '2025-10-24 10:15:00', 'COMP-2025-0003', 13, NULL),
('Multa Amarilla', 1.00, '2025-11-16 12:30:00', 'COMP-2025-0004', NULL, 6),
('Multa Roja', 2.00, '2025-11-16 12:45:00', 'COMP-2025-0005', NULL, 7),
('Otro', 5.00, '2025-11-16 18:00:00', 'COMP-2025-0006', NULL, 9);