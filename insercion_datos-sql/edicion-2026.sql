USE db_competencias_deportivas_javierguarnizo;

-- ============================================================================
-- AMPLIACIÓN DE CATÁLOGOS PARA LA EDICIÓN 2026
-- ============================================================================

-- Nuevas Carreras (id_carrera: 9, 10)
INSERT INTO carrera (nombre_carrera, id_facultad) VALUES
('Ingeniería en Telecomunicaciones', 1),
('Psicología Clínica', 3);

-- Nuevas Disciplinas (id_disciplina: 8, 9)
INSERT INTO disciplina (nombre_disciplina, costo_inscripcion, min_jugadores, max_jugadores) VALUES
('Fútbol Sala', 2.50, 5, 12),
('Natación', 2.00, 1, 1);

-- Nuevas Disciplina - Categoría (id_disciplina_categoria: 9, 10, 11)
INSERT INTO disciplina_categoria (id_disciplina, id_categoria) VALUES
(8, 1), -- 9: Fútbol Sala - Única Varones
(9, 2), -- 10: Natación - Única Damas
(7, 2); -- 11: Tenis de Mesa - Única Damas

-- Nuevas Pruebas (id_prueba: 9, 10)
INSERT INTO prueba (nombre_prueba, id_disciplina_categoria) VALUES
('50 metros Estilo Libre Damas', 10),
('Individual Damas', 11);

-- Nuevo Escenario (id_escenario: 7)
INSERT INTO escenario (nombre_escenario, ubicacion, capacidad) VALUES
('Piscina Semiolímpica UNL', 'Campus La Argelia - Complejo Acuático', 350);

-- Nuevo Personal de Arbitraje (id_juez: 7)
INSERT INTO personal_arbitraje (nombres, apellidos, tipo_juez) VALUES
('Lucía Fernanda', 'Torres Vera', 'Arbitro_Externo');

-- ============================================================================
-- TERCERA EDICIÓN: JUEGOS DEPORTIVOS INTERCARRERAS UNL 2026
-- ============================================================================

-- 1. Competencia (Edición 2026 -> id_competencia = 3)
INSERT INTO competencia (nombre_competencia, fecha_inicio, fecha_fin, fecha_inicio_inscripcion, fecha_fin_inscripcion) VALUES
('Juegos Deportivos Estudiantiles Intercarreras UNL 2026', '2026-11-02', '2026-11-16', '2026-10-12', '2026-10-30');

-- 2. Nuevos Deportistas 2026 (id_deportista: 21 al 30)
INSERT INTO deportista (cedula, numero_carnet, primer_nombre, segundo_nombre, primer_apellido, segundo_apellido, genero, id_delegacion) VALUES
('1105620021', 'UNL-2026-021', 'Mateo', 'Sebastián', 'Jiménez', 'Pineda', 'Masculino', 1),
('1105620022', 'UNL-2026-022', 'Valeria', 'Alejandra', 'Cárdenas', 'Luna', 'Femenino', 1),
('1105620023', 'UNL-2026-023', 'Cristian', 'Andrés', 'Salazar', 'Mora', 'Masculino', 2),
('1105620024', 'UNL-2026-024', 'Camila', 'Sofía', 'Núñez', 'Reyes', 'Femenino', 2),
('1105620025', 'UNL-2026-025', 'Jonathan', 'Xavier', 'Brito', 'Vargas', 'Masculino', 3),
('1105620026', 'UNL-2026-026', 'Daniela', 'Paola', 'Pacheco', 'Aguilar', 'Femenino', 3),
('1105620027', 'UNL-2026-027', 'Kevin', 'Alexander', 'Guamán', 'Tene', 'Masculino', 4),
('1105620028', 'UNL-2026-028', 'Andrea', 'Carolina', 'Lozano', 'Bravo', 'Femenino', 4),
('1105620029', 'UNL-2026-029', 'Fabricio', 'Daniel', 'Calva', 'Ochoa', 'Masculino', 5),
('1105620030', 'UNL-2026-030', 'Génesis', 'Nicole', 'Jaramillo', 'Celi', 'Femenino', 5);

-- 3. Registro de Delegaciones 2026 (id_registro_delegacion: 11 al 15)
INSERT INTO registro_delegacion (fecha_registro, id_delegacion, id_competencia, id_delegado) VALUES
('2026-10-16 08:45:00', 1, 3, 21),
('2026-10-17 09:30:00', 2, 3, 23),
('2026-10-18 11:00:00', 3, 3, 25),
('2026-10-19 14:20:00', 4, 3, 27),
('2026-10-20 16:10:00', 5, 3, 29);

-- 4. Nómina de Deportistas 2026 (id_nomina_deportista: 21 al 30)
INSERT INTO nomina_deportista (habilitado_juego, id_deportista, id_registro_delegacion) VALUES
(TRUE, 21, 11),
(TRUE, 22, 11),
(TRUE, 23, 12),
(TRUE, 24, 12),
(TRUE, 25, 13),
(TRUE, 26, 13),
(TRUE, 27, 14),
(TRUE, 28, 14),
(TRUE, 29, 15),
(TRUE, 30, 15);

-- 5. Grupos 2026 (id_grupo: 11 al 15)
INSERT INTO grupo (nombre_grupo, estado) VALUES
('Grupo A - Fútbol Sala 2026', 'Conformado'),
('Grupo B - Fútbol Sala 2026', 'Conformado'),
('Grupo Único - Vóley Damas 2026', 'Conformado'),
('Serie Final - Natación 2026', 'Conformado'),
('Llave Única - Tenis Mesa 2026', 'Conformado');

-- 6. Equipos 2026 (id_equipo: 11 al 15)
INSERT INTO equipo (nombre_equipo, id_registro_delegacion, id_disciplina_categoria, id_delegado, id_grupo) VALUES
('Energía Futsal', 11, 9, 21, 11),        -- 11: Fútbol Sala Varones
('Derecho Futsal', 12, 9, 23, 11),        -- 12: Fútbol Sala Varones
('Salud Futsal', 13, 9, 25, 12),          -- 13: Fútbol Sala Varones
('Agro Vóley Damas', 14, 6, 28, 13),      -- 14: Voleibol Sala Damas
('Educación Vóley Damas', 15, 6, 30, 13); -- 15: Voleibol Sala Damas

-- 7. Inscripciones en Categoría/Prueba 2026 (id_deportista_categoria: 21 al 30)
INSERT INTO deportista_categoria (fecha_inscripcion, dorsal, es_capitan, id_nomina_deportista, id_disciplina_categoria, id_prueba, id_equipo) VALUES
('2026-10-22 09:00:00', 10, TRUE, 21, 9, NULL, 11),  -- Mateo en Fútbol Sala
('2026-10-22 09:15:00', 7, TRUE, 23, 9, NULL, 12),   -- Cristian en Fútbol Sala
('2026-10-22 09:30:00', 8, TRUE, 25, 9, NULL, 13),   -- Jonathan en Fútbol Sala
('2026-10-22 09:45:00', 5, TRUE, 28, 6, NULL, 14),   -- Andrea en Voleibol Sala Damas
('2026-10-22 10:00:00', 12, TRUE, 30, 6, NULL, 15),  -- Génesis en Voleibol Sala Damas
('2026-10-23 10:15:00', NULL, FALSE, 22, 10, 9, NULL), -- Valeria en Natación 50m Libre
('2026-10-23 10:30:00', NULL, FALSE, 24, 10, 9, NULL), -- Camila en Natación 50m Libre
('2026-10-23 10:45:00', NULL, FALSE, 26, 10, 9, NULL), -- Daniela en Natación 50m Libre
('2026-10-23 11:00:00', NULL, FALSE, 27, 7, 6, NULL),  -- Kevin en Tenis de Mesa Varones
('2026-10-23 11:15:00', NULL, FALSE, 29, 7, 6, NULL);  -- Fabricio en Tenis de Mesa Varones

-- Ajuste de ENUM para soportar 'Final_Cronometrada'
ALTER TABLE fase_torneo
MODIFY COLUMN sistema_juego ENUM(
    'Todos_Contra_Todos',
    'Eliminacion_Simple',
    'Sistema_Suizo',
    'Final_Cronometrada'
) NOT NULL;

-- 8. Fases del Torneo 2026 (id_fase: 11 al 15)
INSERT INTO fase_torneo (nombre_fase, sistema_juego, fecha_inicio, fecha_fin) VALUES
('Fase de Grupos 2026', 'Todos_Contra_Todos', '2026-11-02', '2026-11-09'),
('Cuartos de Final 2026', 'Eliminacion_Simple', '2026-11-10', '2026-11-11'),
('Semifinales 2026', 'Eliminacion_Simple', '2026-11-12', '2026-11-13'),
('Finales Colectivos 2026', 'Eliminacion_Simple', '2026-11-14', '2026-11-16'),
('Finales Individuales 2026', 'Final_Cronometrada', '2026-11-14', '2026-11-15');

-- 9. Encuentros 2026 (id_encuentro: 11 al 15)
INSERT INTO encuentro (fecha_encuentro, hora_programada, numero_ronda_serie, estado, id_disciplina_categoria, id_prueba, id_fase, id_escenario, id_juez) VALUES
('2026-11-04', '15:00:00', 1, 'Finalizado', 9, NULL, 11, 6, 7),  -- 11: Fútbol Sala (Fase de Grupos)
('2026-11-15', '17:00:00', 1, 'Finalizado', 9, NULL, 14, 6, 7),  -- 12: Fútbol Sala (Final Colectivos)
('2026-11-15', '15:00:00', 1, 'Finalizado', 6, NULL, 14, 6, 6),  -- 13: Voleibol Sala Damas (Final Colectivos)
('2026-11-14', '10:00:00', 1, 'Finalizado', 10, 9, 15, 7, 3),    -- 14: Natación 50m Libre Damas (Final Individuales)
('2026-11-14', '14:00:00', 1, 'Finalizado', 7, 6, 15, 5, 4);     -- 15: Tenis de Mesa Varones (Final Individuales)

-- 10. Participaciones 2026 (id_participacion: 22 al 32)
INSERT INTO participacion (bando, marcador_puntos, marcador_tiempo, puesto_final, es_ganador, observaciones, id_encuentro, id_equipo, id_deportista) VALUES
('Local', 5, NULL, 1, TRUE, 'Victoria en fase de grupos', 11, 11, NULL),
('Visitante', 2, NULL, 2, FALSE, NULL, 11, 12, NULL),
('Local', 4, NULL, 1, TRUE, 'Campeón Fútbol Sala 2026', 12, 11, NULL),
('Visitante', 3, NULL, 2, FALSE, 'Subcampeón Fútbol Sala 2026', 12, 13, NULL),
('Local', 3, NULL, 1, TRUE, 'Campeón Voleibol Sala Damas 2026', 13, 14, NULL),
('Visitante', 2, NULL, 2, FALSE, 'Partido definido en 5to set', 13, 15, NULL),
('Carril 3', NULL, '28.40s', 1, TRUE, 'Mejor marca del torneo', 14, NULL, 22),
('Carril 4', NULL, '29.10s', 2, FALSE, NULL, 14, NULL, 24),
('Carril 5', NULL, '30.05s', NULL, FALSE, 'Descalificado por salida en falso', 14, NULL, 26),
('Mesa 1 - A', 3, NULL, 1, TRUE, 'Campeón Tenis de Mesa 2026', 15, NULL, 27),
('Mesa 1 - B', 0, NULL, 2, FALSE, NULL, 15, NULL, 29);

-- 11. Sanciones 2026 (id_sancion: 11 al 15)
INSERT INTO sancion (tipo_sancion, partidos_suspension, multa_economica, multa_pagada, id_encuentro, id_deportista, id_juez) VALUES
('Tarjeta_Amarilla', 0, 1.00, TRUE, 11, 23, 7),
('Tarjeta_Roja', 1, 2.00, TRUE, 12, 25, 7),
('Tarjeta_Amarilla', 0, 1.00, TRUE, 13, 30, 6),
('Sancion_Barra', 0, 5.00, TRUE, 12, 21, 7),
('Descalificacion_Pista', 0, 0.00, TRUE, 14, 26, 3);

-- 12. Premiaciones 2026 (id_premiacion: 11 al 15)
INSERT INTO premiacion (puesto, tipo_premio, fecha_premiacion, observaciones, id_competencia, id_disciplina_categoria, id_prueba, id_equipo, id_deportista) VALUES
(1, 'Trofeo_Campeon', '2026-11-16', 'Campeón Fútbol Sala Varones 2026', 3, 9, NULL, 11, NULL),
(2, 'Trofeo_Vicecampeon', '2026-11-16', 'Vicecampeón Fútbol Sala Varones 2026', 3, 9, NULL, 13, NULL),
(1, 'Trofeo_Campeon', '2026-11-16', 'Campeón Voleibol Sala Damas 2026', 3, 6, NULL, 14, NULL),
(1, 'Medalla_Oro', '2026-11-16', 'Ganadora 50m Estilo Libre Damas 2026', 3, 10, 9, NULL, 22),
(1, 'Medalla_Oro', '2026-11-16', 'Campeón Tenis de Mesa Varones 2026', 3, 7, 6, NULL, 27);

-- 13. Pagos 2026 (id_pago: 13 al 19)
INSERT INTO pago (concepto, monto, fecha_pago, comprobante, id_deportista_categoria, id_sancion) VALUES
('Inscripcion', 2.50, '2026-10-22 10:30:00', 'COMP-2026-0001', 21, NULL),
('Inscripcion', 2.50, '2026-10-22 10:35:00', 'COMP-2026-0002', 22, NULL),
('Inscripcion', 2.50, '2026-10-22 10:40:00', 'COMP-2026-0003', 24, NULL),
('Multa Amarilla', 1.00, '2026-11-15 18:30:00', 'COMP-2026-0004', NULL, 11),
('Multa Roja', 2.00, '2026-11-15 18:45:00', 'COMP-2026-0005', NULL, 12),
('Multa Amarilla', 1.00, '2026-11-15 18:50:00', 'COMP-2026-0006', NULL, 13),
('Otro', 5.00, '2026-11-15 19:00:00', 'COMP-2026-0007', NULL, 14);