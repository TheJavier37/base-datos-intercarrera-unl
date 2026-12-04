USE db_competencias_deportivas_javierguarnizo;

-- ============================================================================
-- 1. Validar que la fecha de fin no sea menor a la fecha de inicio en fase_torneo
-- ============================================================================
CREATE TRIGGER trg_fase_validar_fechas_bi
BEFORE INSERT ON fase_torneo
FOR EACH ROW
BEGIN
    IF NEW.fecha_fin < NEW.fecha_inicio THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: La fecha_fin de la fase no puede ser anterior a la fecha_inicio.';
    END IF;
END //

-- ============================================================================
-- 2. Evitar choque de horarios en el mismo escenario deportivo
-- ============================================================================
CREATE TRIGGER trg_encuentro_conflicto_escenario_bi
BEFORE INSERT ON encuentro
FOR EACH ROW
BEGIN
    DECLARE v_ocupado INT;

    SELECT COUNT(*) INTO v_ocupado
    FROM encuentro
    WHERE id_escenario = NEW.id_escenario
        AND fecha_encuentro = NEW.fecha_encuentro
        AND hora_programada = NEW.hora_programada;

    IF v_ocupado > 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: El escenario ya tiene un encuentro programado en esa fecha y hora.';
    END IF;
END //

-- ============================================================================
-- 3. Evitar asignar al mismo juez a dos encuentros a la misma hora
-- ============================================================================
CREATE TRIGGER trg_encuentro_conflicto_juez_bi
BEFORE INSERT ON encuentro
FOR EACH ROW
BEGIN
    DECLARE v_juez_ocupado INT;

    SELECT COUNT(*) INTO v_juez_ocupado
    FROM encuentro
    WHERE id_juez = NEW.id_juez
        AND fecha_encuentro = NEW.fecha_encuentro
        AND hora_programada = NEW.hora_programada;

    IF v_juez_ocupado > 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: El juez asignado ya dirige otro encuentro en esa misma fecha y hora.';
    END IF;
END //

-- ============================================================================
-- 4. Garantizar exclusividad (XOR) entre equipo y deportista en participacion
-- ============================================================================
CREATE TRIGGER trg_participacion_exclusividad_bi
BEFORE INSERT ON participacion
FOR EACH ROW
BEGIN
    IF NEW.id_equipo IS NOT NULL AND NEW.id_deportista IS NOT NULL THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: Una participacion debe registrar un equipo o un deportista, no ambos a la vez.';
    END IF;
END //

-- ============================================================================
-- 5. Marcar automáticamente como ganador si el puesto_final es 1
-- ============================================================================
CREATE TRIGGER trg_participacion_auto_ganador_bi
BEFORE INSERT ON participacion
FOR EACH ROW
BEGIN
    IF NEW.puesto_final = 1 THEN
        SET NEW.es_ganador = TRUE;
    END IF;
END //

-- ============================================================================
-- 6. Proteger resultados: impedir borrar participaciones de encuentros finalizados
-- ============================================================================
CREATE TRIGGER trg_participacion_proteger_finalizado_bd
BEFORE DELETE ON participacion
FOR EACH ROW
BEGIN
    DECLARE v_estado VARCHAR(30);

    SELECT estado INTO v_estado
    FROM encuentro
    WHERE id_encuentro = OLD.id_encuentro;

    IF v_estado = 'Finalizado' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: No se puede eliminar una participacion de un encuentro ya Finalizado.';
    END IF;
END //

-- ============================================================================
-- 7. Validar coherencia entre el puesto (1, 2, 3) y el tipo_premio en premiacion
-- ============================================================================
CREATE TRIGGER trg_premiacion_coherencia_puesto_bi
BEFORE INSERT ON premiacion
FOR EACH ROW
BEGIN
    IF NEW.puesto = 1 AND NEW.tipo_premio NOT IN ('Medalla_Oro', 'Trofeo_Campeon') THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: El puesto 1 solo puede recibir Medalla_Oro o Trofeo_Campeon.';
    ELSEIF NEW.puesto = 2 AND NEW.tipo_premio NOT IN ('Medalla_Plata', 'Trofeo_Vicecampeon') THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: El puesto 2 solo puede recibir Medalla_Plata o Trofeo_Vicecampeon.';
    ELSEIF NEW.puesto = 3 AND NEW.tipo_premio <> 'Medalla_Bronce' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: El puesto 3 solo puede recibir Medalla_Bronce.';
    END IF;
END //

-- ============================================================================
-- 8. Autogenerar código de comprobante en pago si viene vacío o NULL
-- ============================================================================
CREATE TRIGGER trg_pago_comprobante_auto_bi
BEFORE INSERT ON pago
FOR EACH ROW
BEGIN
    IF NEW.comprobante IS NULL OR TRIM(NEW.comprobante) = '' THEN
        SET NEW.comprobante = CONCAT('UNL-', YEAR(NOW()), '-', RIGHT(UUID_SHORT(), 8));
    END IF;
END //

-- ============================================================================
-- 9. Integridad financiera: impedir la eliminación física de pagos registrados
-- ============================================================================
CREATE TRIGGER trg_pago_evitar_borrado_bd
BEFORE DELETE ON pago
FOR EACH ROW
BEGIN
    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'Error: Por seguridad contable, los registros de pago no pueden ser eliminados.';
END //

-- 10. Inscripciones fuera del horario de competencia, realizado en clases
CREATE TRIGGER trg_validar_fecha_inscripcion
BEFORE INSERT ON nomina_deportista
FOR EACH ROW
BEGIN
    DECLARE v_fecha_inicio DATE;
    DECLARE v_fecha_fin DATE;

    SELECT c.fecha_inicio_inscripcion, c.fecha_fin_inscripcion
    INTO v_fecha_inicio, v_fecha_fin
    FROM competencia c
    JOIN registro_delegacion rd ON c.id_competencia = rd.id_competencia
    WHERE rd.id_registro_delegacion = NEW.id_registro_delegacion;

    IF CURDATE() NOT BETWEEN v_fecha_inicio AND v_fecha_fin THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: No se puede registrar en nomina fuera del periodo oficial de inscripciones.';
    END IF;
END;