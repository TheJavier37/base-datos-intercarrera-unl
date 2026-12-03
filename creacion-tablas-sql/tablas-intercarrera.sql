-- Author: Javier Guarnizo Vega
-- Base de datos para la gestión integral de competencias deportivas universitarias.

DROP DATABASE IF EXISTS db_competencias_deportivas_javierguarnizo;
CREATE DATABASE db_competencias_deportivas_javierguarnizo
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE db_competencias_deportivas_javierguarnizo;

-- Almacena las facultades académicas de la universidad participantes en el torneo.
CREATE TABLE facultad (
    id_facultad INT AUTO_INCREMENT PRIMARY KEY,
    nombre_facultad VARCHAR(120) NOT NULL UNIQUE,
    siglas VARCHAR(20) NOT NULL UNIQUE
) ENGINE=InnoDB;

-- Registra las carreras universitarias pertenecientes a cada facultad.
CREATE TABLE carrera (
    id_carrera INT AUTO_INCREMENT PRIMARY KEY, 
    nombre_carrera VARCHAR(125) NOT NULL UNIQUE,
    id_facultad INT NOT NULL,
    FOREIGN KEY (id_facultad) REFERENCES facultad(id_facultad)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

-- Representa la comitiva deportiva oficial que agrupa a los representantes de cada facultad.
CREATE TABLE delegacion (
    id_delegacion INT AUTO_INCREMENT PRIMARY KEY,
    nombre_delegacion VARCHAR(120) NOT NULL UNIQUE,
    id_facultad INT NOT NULL UNIQUE,
    FOREIGN KEY (id_facultad) REFERENCES facultad(id_facultad)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

-- Define cada edición del torneo con sus fechas oficiales de competencia e inscripción.
CREATE TABLE competencia (
    id_competencia INT AUTO_INCREMENT PRIMARY KEY,
    nombre_competencia VARCHAR(250) NOT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NOT NULL,
    fecha_inicio_inscripcion DATE NOT NULL,
    fecha_fin_inscripcion DATE NOT NULL,
    CONSTRAINT chk_competencia_fechas CHECK (fecha_fin >= fecha_inicio),
    CONSTRAINT chk_inscripcion_fechas CHECK (fecha_fin_inscripcion >= fecha_inicio_inscripcion)
) ENGINE=InnoDB;

-- Cataloga los deportes disponibles con su costo de inscripción y límites reglamentarios de jugadores.
CREATE TABLE disciplina (
    id_disciplina INT AUTO_INCREMENT PRIMARY KEY,
    nombre_disciplina VARCHAR(50) NOT NULL UNIQUE,
    costo_inscripcion DECIMAL(5,2) NOT NULL DEFAULT 2.00,
    min_jugadores INT NOT NULL,
    max_jugadores INT NOT NULL,
    CONSTRAINT chk_disciplina_costo CHECK (costo_inscripcion >= 0.00),
    CONSTRAINT chk_disciplina_jugadores CHECK (min_jugadores > 0 AND max_jugadores >= min_jugadores)
) ENGINE=InnoDB;

-- Define las ramas o divisiones competitivas según género (Damas, Varones o Mixto).
CREATE TABLE categoria (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nombre_categoria VARCHAR(60) NOT NULL,
    genero ENUM('Damas','Varones','Mixto') NOT NULL,
    CONSTRAINT uq_categoria_nombre_genero UNIQUE (nombre_categoria, genero)
) ENGINE=InnoDB;

-- Contiene los datos personales, identificación y carnet de cada estudiante deportista.
CREATE TABLE deportista (
    id_deportista INT AUTO_INCREMENT PRIMARY KEY,
    cedula VARCHAR(10) NOT NULL UNIQUE,
    numero_carnet VARCHAR(20) NOT NULL UNIQUE,
    primer_nombre VARCHAR(50) NOT NULL,
    segundo_nombre VARCHAR(50) NULL,
    primer_apellido VARCHAR(50) NOT NULL,
    segundo_apellido VARCHAR(50) NULL,
    genero ENUM('Masculino','Femenino') NOT NULL,
    id_delegacion INT NOT NULL,
    FOREIGN KEY (id_delegacion) REFERENCES delegacion(id_delegacion)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

-- Formaliza la inscripción de una delegación en una competencia asignando a su delegado general.
CREATE TABLE registro_delegacion (
    id_registro_delegacion INT AUTO_INCREMENT PRIMARY KEY,
    fecha_registro DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    id_delegacion INT NOT NULL,
    id_competencia INT NOT NULL,
    id_delegado INT NOT NULL,
    CONSTRAINT uq_delegacion_competencia UNIQUE (id_delegacion, id_competencia),
    FOREIGN KEY (id_delegacion) REFERENCES delegacion(id_delegacion)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    FOREIGN KEY (id_competencia) REFERENCES competencia(id_competencia)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    FOREIGN KEY (id_delegado) REFERENCES deportista(id_deportista)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

-- Controla el padrón oficial de deportistas habilitados por cada delegación en el torneo.
CREATE TABLE nomina_deportista (
    id_nomina_deportista INT AUTO_INCREMENT PRIMARY KEY,
    habilitado_juego BOOLEAN NOT NULL DEFAULT FALSE,
    id_deportista INT NOT NULL,
    id_registro_delegacion INT NOT NULL,
    CONSTRAINT uq_deportista_registro UNIQUE (id_deportista, id_registro_delegacion),
    FOREIGN KEY (id_deportista) REFERENCES deportista(id_deportista)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    FOREIGN KEY (id_registro_delegacion) REFERENCES registro_delegacion(id_registro_delegacion)
        ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB;

-- Vincula cada disciplina deportiva con las categorías habilitadas para competir.

CREATE TABLE deportista_categoria (
    id_deportista_categoria INT AUTO_INCREMENT PRIMARY KEY,
    fecha_inscripcion DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    dorsal INT NULL,
    es_capitan BOOLEAN NOT NULL DEFAULT FALSE,
    id_nomina_deportista INT NOT NULL,
    id_disciplina_categoria INT NOT NULL,
    id_prueba INT NULL,
    id_equipo INT NULL,
    CONSTRAINT chk_depcat_dorsal CHECK (dorsal IS NULL OR dorsal > 0),
    FOREIGN KEY (id_nomina_deportista) REFERENCES nomina_deportista(id_nomina_deportista)
        ON UPDATE CASCADE ON DELETE CASCADE,
    FOREIGN KEY (id_disciplina_categoria) REFERENCES disciplina_categoria(id_disciplina_categoria)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    FOREIGN KEY (id_prueba) REFERENCES prueba(id_prueba)
        ON UPDATE CASCADE ON DELETE SET NULL,
    FOREIGN KEY (id_equipo) REFERENCES equipo(id_equipo)
        ON UPDATE CASCADE ON DELETE SET NULL
) ENGINE=InnoDB;

-- Detalla las modalidades específicas dentro de una disciplina y categoría (ej. 100m planos, posta 4x100).
CREATE TABLE prueba (
    id_prueba INT AUTO_INCREMENT PRIMARY KEY,
    nombre_prueba VARCHAR(80) NOT NULL,
    id_disciplina_categoria INT NOT NULL,
    CONSTRAINT uq_prueba_categoria UNIQUE (nombre_prueba, id_disciplina_categoria),
    FOREIGN KEY (id_disciplina_categoria) REFERENCES disciplina_categoria(id_disciplina_categoria)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

-- Administra los grupos o llaves sorteados en el congresillo técnico para las fases clasificatorias.
CREATE TABLE grupo (
    id_grupo INT AUTO_INCREMENT PRIMARY KEY,
    nombre_grupo VARCHAR(30) NOT NULL,
    estado ENUM('Borrador', 'Conformado') NOT NULL DEFAULT 'Borrador'
) ENGINE=InnoDB;

-- Representa a cada conjunto inscrito por una delegación en una disciplina y categoría específica.
CREATE TABLE equipo (
    id_equipo INT AUTO_INCREMENT PRIMARY KEY,
    nombre_equipo VARCHAR(100) NOT NULL,
    id_registro_delegacion INT NOT NULL,
    id_disciplina_categoria INT NOT NULL,
    id_delegado INT NOT NULL,
    id_grupo INT NULL,
    FOREIGN KEY (id_registro_delegacion) REFERENCES registro_delegacion(id_registro_delegacion)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    FOREIGN KEY (id_disciplina_categoria) REFERENCES disciplina_categoria(id_disciplina_categoria)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    FOREIGN KEY (id_delegado) REFERENCES deportista(id_deportista)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    FOREIGN KEY (id_grupo) REFERENCES grupo(id_grupo)
        ON UPDATE CASCADE ON DELETE SET NULL
) ENGINE=InnoDB;

-- Asigna a cada deportista habilitado su inscripción en disciplinas, categorías, pruebas, equipos y dorsales.
CREATE TABLE deportista_categoria (
    id_deportista_categoria INT AUTO_INCREMENT PRIMARY KEY,
    fecha_inscripcion DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    dorsal INT NULL,
    es_capitan BOOLEAN NOT NULL DEFAULT FALSE,
    id_nomina_deportista INT NOT NULL,
    id_disciplina_categoria INT NOT NULL,
    id_prueba INT NULL,
    id_equipo INT NULL,
    CONSTRAINT chk_depcat_dorsal CHECK (dorsal IS NULL OR dorsal > 0),
    FOREIGN KEY (id_nomina_deportista) REFERENCES nomina_deportista(id_nomina_deportista)
        ON UPDATE CASCADE ON DELETE CASCADE,
    FOREIGN KEY (id_disciplina_categoria) REFERENCES disciplina_categoria(id_disciplina_categoria)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    FOREIGN KEY (id_prueba) REFERENCES prueba(id_prueba)
        ON UPDATE CASCADE ON DELETE SET NULL,
    FOREIGN KEY (id_equipo) REFERENCES equipo(id_equipo)
        ON UPDATE CASCADE ON DELETE SET NULL
) ENGINE=InnoDB;

-- Registra las instalaciones deportivas, canchas y pistas donde se programan los eventos.
CREATE TABLE escenario (
    id_escenario INT AUTO_INCREMENT PRIMARY KEY,
    nombre_escenario VARCHAR(150) NOT NULL UNIQUE,
    ubicacion VARCHAR(150) NOT NULL,
    capacidad INT NULL,
    CONSTRAINT chk_escenario_capacidad CHECK (capacidad IS NULL OR capacidad > 0)
) ENGINE=InnoDB;

-- Almacena el personal arbitral, jueces y docentes/estudiantes de vinculación que dirigen los juegos.
CREATE TABLE personal_arbitraje (
    id_juez INT AUTO_INCREMENT PRIMARY KEY,
    nombres VARCHAR(100) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    tipo_juez ENUM(
        'Vinculacion_Docente',
        'Vinculacion_Estudiante',
        'Juez_PAFD',
        'Arbitro_Externo'
    ) NOT NULL
) ENGINE=InnoDB;

-- Define las etapas competitivas del torneo y su sistema de eliminación o puntuación.
CREATE TABLE fase_torneo (
    id_fase INT AUTO_INCREMENT PRIMARY KEY,
    nombre_fase VARCHAR(60) NOT NULL,
    sistema_juego ENUM(
        'Todos_Contra_Todos',
        'Eliminacion_Simple',
        'Sistema_Suizo'
    ) NOT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NOT NULL,
    CONSTRAINT chk_fase_fechas CHECK (fecha_fin >= fecha_inicio)
) ENGINE=InnoDB;

-- Programa cada partido, serie o carrera con su fecha, hora, escenario, fase y juez asignado.
CREATE TABLE encuentro (
    id_encuentro INT AUTO_INCREMENT PRIMARY KEY,
    fecha_encuentro DATE NOT NULL,
    hora_programada TIME NOT NULL,
    numero_ronda_serie INT NULL,
    estado ENUM('Programado', 'En_Juego', 'Finalizado', 'Walkover') NOT NULL DEFAULT 'Programado',
    id_disciplina_categoria INT NOT NULL,
    id_prueba INT NULL,
    id_fase INT NOT NULL,
    id_escenario INT NOT NULL,
    id_juez INT NOT NULL,
    FOREIGN KEY (id_disciplina_categoria) REFERENCES disciplina_categoria(id_disciplina_categoria)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    FOREIGN KEY (id_prueba) REFERENCES prueba(id_prueba)
        ON UPDATE CASCADE ON DELETE SET NULL,
    FOREIGN KEY (id_fase) REFERENCES fase_torneo(id_fase)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    FOREIGN KEY (id_escenario) REFERENCES escenario(id_escenario)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    FOREIGN KEY (id_juez) REFERENCES personal_arbitraje(id_juez)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

-- Registra los competidores (equipos o deportistas) de cada encuentro junto con sus marcadores y resultados.
CREATE TABLE participacion (
    id_participacion INT AUTO_INCREMENT PRIMARY KEY,
    bando VARCHAR(20) NULL,
    marcador_puntos INT NULL,
    marcador_tiempo VARCHAR(20) NULL,
    puesto_final INT NULL,
    es_ganador BOOLEAN NOT NULL DEFAULT FALSE,
    observaciones TEXT NULL,
    id_encuentro INT NOT NULL,
    id_equipo INT NULL,
    id_deportista INT NULL,
    CONSTRAINT chk_participacion_competidor CHECK (id_equipo IS NOT NULL OR id_deportista IS NOT NULL),
    CONSTRAINT chk_participacion_puesto CHECK (puesto_final IS NULL OR puesto_final > 0),
    FOREIGN KEY (id_encuentro) REFERENCES encuentro(id_encuentro)
        ON UPDATE CASCADE ON DELETE CASCADE,
    FOREIGN KEY (id_equipo) REFERENCES equipo(id_equipo)
        ON UPDATE RESTRICT ON DELETE RESTRICT,
    FOREIGN KEY (id_deportista) REFERENCES deportista(id_deportista)
        ON UPDATE RESTRICT ON DELETE RESTRICT
) ENGINE=InnoDB;

-- Controla las tarjetas, descalificaciones, suspensiones y multas económicas impuestas en los encuentros.
CREATE TABLE sancion (
    id_sancion INT AUTO_INCREMENT PRIMARY KEY,
    tipo_sancion ENUM(
        'Tarjeta_Amarilla',
        'Tarjeta_Roja',
        'Descalificacion_Pista',
        'Sancion_Barra'
    ) NOT NULL,
    partidos_suspension INT NOT NULL DEFAULT 0,
    multa_economica DECIMAL(5,2) NOT NULL DEFAULT 0.00,
    multa_pagada BOOLEAN NOT NULL DEFAULT FALSE,
    id_encuentro INT NOT NULL,
    id_deportista INT NOT NULL,
    id_juez INT NOT NULL,
    CONSTRAINT chk_sancion_suspension CHECK (partidos_suspension >= 0),
    CONSTRAINT chk_sancion_multa CHECK (multa_economica >= 0.00),
    FOREIGN KEY (id_encuentro) REFERENCES encuentro(id_encuentro)
        ON UPDATE CASCADE ON DELETE CASCADE,
    FOREIGN KEY (id_deportista) REFERENCES deportista(id_deportista)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    FOREIGN KEY (id_juez) REFERENCES personal_arbitraje(id_juez)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

-- Registra el cuadro de honor oficial con las medallas y trofeos otorgados al finalizar cada modalidad.
CREATE TABLE premiacion (
    id_premiacion INT AUTO_INCREMENT PRIMARY KEY,
    puesto TINYINT NOT NULL,
    tipo_premio ENUM(
        'Medalla_Oro',
        'Medalla_Plata',
        'Medalla_Bronce',
        'Trofeo_Campeon',
        'Trofeo_Vicecampeon'
    ) NOT NULL,
    fecha_premiacion DATE NOT NULL,
    observaciones TEXT NULL,
    id_competencia INT NOT NULL,
    id_disciplina_categoria INT NOT NULL,
    id_prueba INT NULL,
    id_equipo INT NULL,
    id_deportista INT NULL,
    CONSTRAINT chk_premiacion_puesto CHECK (puesto BETWEEN 1 AND 3),
    CONSTRAINT chk_premiacion_ganador CHECK (id_equipo IS NOT NULL OR id_deportista IS NOT NULL),
    FOREIGN KEY (id_competencia) REFERENCES competencia(id_competencia)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    FOREIGN KEY (id_disciplina_categoria) REFERENCES disciplina_categoria(id_disciplina_categoria)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    FOREIGN KEY (id_prueba) REFERENCES prueba(id_prueba)
        ON UPDATE CASCADE ON DELETE SET NULL,
    FOREIGN KEY (id_equipo) REFERENCES equipo(id_equipo)
        ON UPDATE RESTRICT ON DELETE RESTRICT,
    FOREIGN KEY (id_deportista) REFERENCES deportista(id_deportista)
        ON UPDATE RESTRICT ON DELETE RESTRICT
) ENGINE=InnoDB;
-- Administra los ingresos monetarios y comprobantes por concepto de inscripciones y multas disciplinarias.
CREATE TABLE pago (
    id_pago INT AUTO_INCREMENT PRIMARY KEY,
    concepto ENUM(
        'Inscripcion',
        'Multa Amarilla',
        'Multa Roja',
        'Otro'
    ) NOT NULL,
    monto DECIMAL(6,2) NOT NULL,
    fecha_pago DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    comprobante VARCHAR(30) NULL UNIQUE,
    id_deportista_categoria INT NULL,
    id_sancion INT NULL,
    CONSTRAINT chk_pago_monto CHECK (monto > 0.00),
    CONSTRAINT chk_pago_origen CHECK (
        concepto = 'Otro' OR id_deportista_categoria IS NOT NULL OR id_sancion IS NOT NULL
    ),
    FOREIGN KEY (id_deportista_categoria) REFERENCES deportista_categoria(id_deportista_categoria),
    FOREIGN KEY (id_sancion) REFERENCES sancion(id_sancion)
) ENGINE=InnoDB;