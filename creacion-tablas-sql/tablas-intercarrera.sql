--Author: Javier Guarnizo Vega
CREATE DATABASE db_competencias_deportivas_javierguarnizo;

USE db_competencias_deportivas_javierguarnizo;

CREATE TABLE facultad (
    id_facultad INT AUTO_INCREMENT PRIMARY KEY,
    nombre_facultad VARCHAR(120) NOT NULL UNIQUE,
    siglas VARCHAR(20) NOT NULL UNIQUE
);

CREATE TABLE carrera (
    id_carrera INT AUTO_INCREMENT PRIMARY KEY, 
    nombre_carrera VARCHAR(125) NOT NULL UNIQUE,
    id_facultad INT NOT NULL,
    FOREIGN KEY (id_facultad) REFERENCES facultad(id_facultad)
);

CREATE TABLE delegacion (
    id_delegacion INT AUTO_INCREMENT PRIMARY KEY,
    nombre_delegacion VARCHAR(120) NOT NULL UNIQUE,
    id_facultad INT NOT NULL UNIQUE,
    FOREIGN KEY (id_facultad) REFERENCES facultad(id_facultad)
);

CREATE TABLE competencia(
    id_competencia INT AUTO_INCREMENT PRIMARY KEY,
    nombre_competencia VARCHAR(250) NOT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NOT NULL,
    fecha_inicio_inscripcion DATE NOT NULL,
    fecha_fin_inscripcion DATE NOT NULL
);

CREATE TABLE disciplina(
    id_disciplina INT AUTO_INCREMENT PRIMARY KEY,
    nombre_disciplina VARCHAR(50) NOT NULL UNIQUE,
    costo_inscripcion DECIMAL(5,2) NOT NULL DEFAULT 2.00,
    min_jugadores INT NOT NULL,
    max_jugadores INT NOT NULL
);

CREATE TABLE categoria(
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nombre_categoria VARCHAR(60) NOT NULL,
    genero ENUM('Damas','Varones','Mixto') NOT NULL
);

CREATE TABLE deportista(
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
);

ALTER TABLE deportista
    DROP COLUMN cedula;

ALTER TABLE deportista
    ADD COLUMN cedula VARCHAR(10) NOT NULL UNIQUE AFTER id_deportista; 

DESCRIBE deportista;    

CREATE TABLE registro_delegacion (
    id_registro_delegacion INT AUTO_INCREMENT PRIMARY KEY,
    fecha_registro DATETIME NOT NULL,
    id_delegacion INT NOT NULL,
    id_competencia INT NOT NULL,
    id_delegado INT NOT NULL,
    FOREIGN KEY (id_delegacion) REFERENCES delegacion(id_delegacion),
    FOREIGN KEY (id_competencia) REFERENCES competencia(id_competencia),
    FOREIGN KEY (id_delegado) REFERENCES deportista(id_deportista)
);

CREATE TABLE nomina_deportista(
    id_nomina_deportista INT AUTO_INCREMENT PRIMARY KEY,
    habilitado_juego BOOLEAN NOT NULL DEFAULT FALSE,
    id_deportista INT NOT NULL,
    id_registro_delegacion INT NOT NULL,
    FOREIGN KEY (id_deportista) REFERENCES deportista(id_deportista),
    FOREIGN KEY (id_registro_delegacion) REFERENCES registro_delegacion(id_registro_delegacion)
);

CREATE TABLE disciplina_categoria (
    id_disciplina_categoria INT AUTO_INCREMENT PRIMARY KEY,
    id_disciplina INT NOT NULL,
    id_categoria INT NOT NULL,
    FOREIGN KEY (id_disciplina) REFERENCES disciplina(id_disciplina),
    FOREIGN KEY (id_categoria) REFERENCES categoria(id_categoria)
);

CREATE TABLE prueba (
    id_prueba INT AUTO_INCREMENT PRIMARY KEY,
    nombre_prueba VARCHAR(80) NOT NULL,
    id_disciplina_categoria INT NOT NULL,
    FOREIGN KEY (id_disciplina_categoria) REFERENCES disciplina_categoria(id_disciplina_categoria)
);

CREATE TABLE grupo (
    id_grupo INT AUTO_INCREMENT PRIMARY KEY,
    nombre_grupo VARCHAR(30) NOT NULL,
    estado ENUM('Borrador', 'Conformado') NOT NULL DEFAULT 'Borrador'
);

CREATE TABLE equipo (
    id_equipo INT AUTO_INCREMENT PRIMARY KEY,
    nombre_equipo VARCHAR(100) NOT NULL,
    id_registro_delegacion INT NOT NULL,
    id_disciplina_categoria INT NOT NULL,
    id_delegado INT NOT NULL,
    id_grupo INT NULL,
    FOREIGN KEY (id_registro_delegacion) REFERENCES registro_delegacion(id_registro_delegacion),
    FOREIGN KEY (id_disciplina_categoria) REFERENCES disciplina_categoria(id_disciplina_categoria),
    FOREIGN KEY (id_delegado) REFERENCES deportista(id_deportista),
    FOREIGN KEY (id_grupo) REFERENCES grupo(id_grupo)
);

CREATE TABLE deportista_categoria (
    id_deportista_categoria INT AUTO_INCREMENT PRIMARY KEY,
    fecha_inscripcion DATETIME NOT NULL,
    dorsal INT NULL,
    es_capitan BOOLEAN NOT NULL DEFAULT FALSE,
    id_nomina_deportista INT NOT NULL,
    id_categoria INT NOT NULL,
    id_prueba INT NULL,
    id_equipo INT NULL,
    FOREIGN KEY (id_nomina_deportista) REFERENCES nomina_deportista(id_nomina_deportista),
    FOREIGN KEY (id_categoria) REFERENCES categoria(id_categoria),
    FOREIGN KEY (id_prueba) REFERENCES prueba(id_prueba),
    FOREIGN KEY (id_equipo) REFERENCES equipo(id_equipo)
);

CREATE TABLE escenario (
    id_escenario INT AUTO_INCREMENT PRIMARY KEY,
    nombre_escenario VARCHAR(150) NOT NULL UNIQUE,
    ubicacion VARCHAR(150) NOT NULL,
    capacidad INT NULL
);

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
);

CREATE TABLE fase_torneo (
    id_fase INT AUTO_INCREMENT PRIMARY KEY,
    nombre_fase VARCHAR(60) NOT NULL,
    sistema_juego ENUM(
        'Todos_Contra_Todos',
        'Eliminacion_Simple',
        'Sistema_Suizo'
    ) NOT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NOT NULL
);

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
    FOREIGN KEY (id_disciplina_categoria) REFERENCES disciplina_categoria(id_disciplina_categoria),
    FOREIGN KEY (id_prueba) REFERENCES prueba(id_prueba),
    FOREIGN KEY (id_fase) REFERENCES fase_torneo(id_fase),
    FOREIGN KEY (id_escenario) REFERENCES escenario(id_escenario),
    FOREIGN KEY (id_juez) REFERENCES personal_arbitraje(id_juez)
);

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
    FOREIGN KEY (id_encuentro) REFERENCES encuentro(id_encuentro),
    FOREIGN KEY (id_equipo) REFERENCES equipo(id_equipo),
    FOREIGN KEY (id_deportista) REFERENCES deportista(id_deportista)
);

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
    FOREIGN KEY (id_encuentro) REFERENCES encuentro(id_encuentro),
    FOREIGN KEY (id_deportista) REFERENCES deportista(id_deportista),
    FOREIGN KEY (id_juez) REFERENCES personal_arbitraje(id_juez)
);

CREATE TABLE premiacion (
    id_premiacion INT AUTO_INCREMENT PRIMARY KEY,
    puesto TINYINT NOT NULL CHECK (puesto BETWEEN 1 AND 3),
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
    id_prueba INT NOT NULL,
    id_equipo INT NULL,
    id_deportista INT NULL,
    FOREIGN KEY (id_competencia) REFERENCES competencia(id_competencia),
    FOREIGN KEY (id_disciplina_categoria) REFERENCES disciplina_categoria(id_disciplina_categoria),
    FOREIGN KEY (id_prueba) REFERENCES prueba(id_prueba),
    FOREIGN KEY (id_equipo) REFERENCES equipo(id_equipo),
    FOREIGN KEY (id_deportista) REFERENCES deportista(id_deportista)
);

CREATE TABLE pago (
    pago_id INT AUTO_INCREMENT PRIMARY KEY,
    concepto ENUM(
        'Inscripcion',
        'Multa Amarilla',
        'Multa Roja',
        'Otro'
    ) NOT NULL,
    monto DECIMAL(6,2) NOT NULL CHECK (monto > 0.00),
    fecha_pago DATETIME NOT NULL,
    comprobante VARCHAR(30) NULL UNIQUE,
    id_deportista_categoria INT NULL,
    id_sancion INT NULL,
    FOREIGN KEY (id_deportista_categoria) REFERENCES deportista_categoria(id_deportista_categoria),
    FOREIGN KEY (id_sancion) REFERENCES sancion(id_sancion)
);
