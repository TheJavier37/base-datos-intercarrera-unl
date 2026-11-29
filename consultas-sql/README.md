# 🏆 Juegos Deportivos Estudiantiles Intercarreras UNL 2026 — Base de Datos Relacional

## 📋 Información Académica

| Campo | Detalle |
| :--- | :--- |
| **Facultad:** | Facultad de la Energía, las Industrias y los Recursos Naturales no Renovables |
| **Carrera:** | Ingeniería en Ciencias de la Computación |
| **Semestre y Paralelo:** | Tercer Ciclo "A" |
| **Periodo Académico:** | Septiembre 2026 - Febrero 2027 |
| **Asignatura:** | Base de Datos |
| **Docente:** | Ing. Rene Guaman |
| **Estudiante:** | Javier Guarnizo Vega |

---

## 📌 Descripción del Proyecto

Este repositorio contiene el diseño lógico y la implementación física en **MySQL (InnoDB)** de una base de datos relacional de **22 tablas** orientada a la administración integral de los **Juegos Deportivos Estudiantiles Intercarreras UNL**.

El sistema centraliza la información deportiva, logística y financiera de las ediciones **2024, 2025 y 2026**, permitiendo gestionar:
* **Estructura competitiva:** Disciplinas colectivas e individuales, categorías, pruebas, fases del torneo y escenarios deportivos.
* **Participantes y arbitraje:** Carreras, equipos, deportistas, inscripciones y cuerpo de jueces.
* **Desarrollo de encuentros:** Programación de partidos/pruebas, resultados por puntos o tiempos, posiciones finales y cuadro de premiaciones (medallas y trofeos).
* **Control disciplinario y financiero:** Registro de sanciones (tarjetas amarillas y rojas), multas, pagos de inscripción y seguimiento de morosidad.

---

## ⚠️ Aviso sobre los Datos (Disclaimer)

> **Nota Importante:** Este proyecto tiene fines **estrictamente académicos y educativos**.
>
> * **Datos 100 % ficticios:** Todos los deportistas, equipos, resultados, encuentros, sanciones, comprobantes de pago y registros históricos de las ediciones 2024, 2025 y 2026 incluidos en este repositorio son completamente simulados y fueron generados únicamente para validar la integridad del esquema y el funcionamiento de las consultas SQL.
> * **Sin carácter oficial:** Aunque toma como contexto académico los Juegos Deportivos Intercarreras de la Universidad Nacional de Loja (UNL), este repositorio no constituye un sistema ni registro oficial de la institución.

---

## 📊 Consultas Analíticas Incluidas

El proyecto incorpora **6 consultas SQL avanzadas** diseñadas para la generación de reportes gerenciales y deportivos:
1. **Medallero histórico:** Conteo de medallas y trofeos acumulados por carrera y edición.
2. **Auditoría financiera:** Resumen de ingresos por concepto de inscripciones y multas.
3. **Control de morosidad:** Identificación de sanciones o inscripciones pendientes de pago.
4. **Estadísticas de rendimiento:** Desempeño de equipos y deportistas por disciplina.
5. **Rigor arbitral:** Análisis de sanciones emitidas por cada juez en los encuentros.
6. **Cuadro de honor histórico:** Listado consolidado de campeones y ganadores por categoría.

---

## 🛠️ Tecnologías Utilizadas

* **Motor de Base de Datos:** MySQL 8.0+ (Motor `InnoDB` en modo estricto)
* **Entorno de Desarrollo:** Visual Studio Code
* **Modelado de Datos:** Draw.io
* **Control de Versiones:** Git & GitHub

---

## 🚀 Orden de Ejecución en MySQL

1. Ejecutar el script de creación del esquema y las **22 tablas** (DDL con `PRIMARY KEY`, `FOREIGN KEY`, `CHECK`, `UNIQUE` y `ENUM`).
2. Ejecutar los scripts de población de datos (DML) en orden cronológico: **2024 → 2025 → 2026**.
3. Ejecutar el script de **consultas complejas** para visualizar los reportes.

---

## ✒️ Autor

* **Javier Guarnizo Vega** — *Ingeniería en Ciencias de la Computación*