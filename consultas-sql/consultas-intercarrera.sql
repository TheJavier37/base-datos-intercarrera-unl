USE db_competencias_deportivas_javierguarnizo;

-- 1. Medallero histórico y ranking general por facultad (unifica trofeos de equipo y medallas individuales)
WITH premios_unificados AS (
    SELECT 
        pr.id_premiacion,
        pr.tipo_premio,
        pr.puesto,
        COALESCE(del_eq.id_delegacion, del_dep.id_delegacion) AS id_delegacion
    FROM premiacion pr
    LEFT JOIN equipo eq ON pr.id_equipo = eq.id_equipo
    LEFT JOIN registro_delegacion rd ON eq.id_registro_delegacion = rd.id_registro_delegacion
    LEFT JOIN delegacion del_eq ON rd.id_delegacion = del_eq.id_delegacion
    LEFT JOIN deportista dep ON pr.id_deportista = dep.id_deportista
    LEFT JOIN delegacion del_dep ON dep.id_delegacion = del_dep.id_delegacion
)
SELECT 
    DENSE_RANK() OVER (
        ORDER BY 
            SUM(CASE WHEN pu.puesto = 1 THEN 1 ELSE 0 END) DESC,
            SUM(CASE WHEN pu.puesto = 2 THEN 1 ELSE 0 END) DESC,
            COUNT(pu.id_premiacion) DESC
    ) AS ranking_general,
    f.siglas AS facultad,
    d.nombre_delegacion,
    SUM(CASE WHEN pu.tipo_premio = 'Trofeo_Campeon' THEN 1 ELSE 0 END) AS trofeos_campeon,
    SUM(CASE WHEN pu.tipo_premio = 'Trofeo_Vicecampeon' THEN 1 ELSE 0 END) AS trofeos_vicecampeon,
    SUM(CASE WHEN pu.tipo_premio = 'Medalla_Oro' THEN 1 ELSE 0 END) AS medallas_oro,
    SUM(CASE WHEN pu.tipo_premio = 'Medalla_Plata' THEN 1 ELSE 0 END) AS medallas_plata,
    SUM(CASE WHEN pu.tipo_premio = 'Medalla_Bronce' THEN 1 ELSE 0 END) AS medallas_bronce,
    COUNT(pu.id_premiacion) AS total_premios
FROM delegacion d
INNER JOIN facultad f ON d.id_facultad = f.id_facultad
LEFT JOIN premios_unificados pu ON d.id_delegacion = pu.id_delegacion
GROUP BY f.siglas, d.id_delegacion, d.nombre_delegacion
ORDER BY ranking_general, facultad;

-- 2. Balance financiero por edición (inscripciones vs. multas) con total general acumulado
SELECT 
    COALESCE(c_final.nombre_competencia, 'TOTAL GENERAL (2024 - 2026)') AS edicion,
    COUNT(*) AS total_transacciones,
    SUM(CASE WHEN p.concepto = 'Inscripcion' THEN p.monto ELSE 0 END) AS ingresos_inscripciones,
    SUM(CASE WHEN p.concepto IN ('Multa Amarilla', 'Multa Roja') THEN p.monto ELSE 0 END) AS ingresos_multas_tarjetas,
    SUM(CASE WHEN p.concepto = 'Otro' THEN p.monto ELSE 0 END) AS otros_ingresos,
    SUM(p.monto) AS recaudacion_total
FROM pago p
LEFT JOIN deportista_categoria dc ON p.id_deportista_categoria = dc.id_deportista_categoria
LEFT JOIN nomina_deportista nd ON dc.id_nomina_deportista = nd.id_nomina_deportista
LEFT JOIN registro_delegacion rd ON nd.id_registro_delegacion = rd.id_registro_delegacion
LEFT JOIN competencia c_ins ON rd.id_competencia = c_ins.id_competencia
LEFT JOIN sancion s ON p.id_sancion = s.id_sancion
LEFT JOIN encuentro e ON s.id_encuentro = e.id_encuentro
LEFT JOIN competencia c_san ON e.fecha_encuentro BETWEEN c_san.fecha_inicio AND c_san.fecha_fin
INNER JOIN competencia c_final ON c_final.id_competencia = COALESCE(c_ins.id_competencia, c_san.id_competencia)
GROUP BY c_final.nombre_competencia WITH ROLLUP;

-- 3. Auditoría de morosidad: deportistas inscritos sin pago de inscripción registrado
SELECT 
    c.nombre_competencia AS edicion,
    f.siglas AS facultad,
    CONCAT(dep.primer_nombre, ' ', dep.primer_apellido) AS deportista,
    dep.cedula,
    dis.nombre_disciplina,
    COALESCE(pr.nombre_prueba, 'Modalidad Colectiva') AS prueba,
    dis.costo_inscripcion AS monto_pendiente
FROM deportista_categoria dc
INNER JOIN nomina_deportista nd ON dc.id_nomina_deportista = nd.id_nomina_deportista
INNER JOIN deportista dep ON nd.id_deportista = dep.id_deportista
INNER JOIN registro_delegacion rd ON nd.id_registro_delegacion = rd.id_registro_delegacion
INNER JOIN competencia c ON rd.id_competencia = c.id_competencia
INNER JOIN delegacion del ON rd.id_delegacion = del.id_delegacion
INNER JOIN facultad f ON del.id_facultad = f.id_facultad
INNER JOIN disciplina_categoria dcat ON dc.id_disciplina_categoria = dcat.id_disciplina_categoria
INNER JOIN disciplina dis ON dcat.id_disciplina = dis.id_disciplina
LEFT JOIN prueba pr ON dc.id_prueba = pr.id_prueba
WHERE NOT EXISTS (
    SELECT 1
    FROM pago p
    WHERE p.id_deportista_categoria = dc.id_deportista_categoria
        AND p.concepto = 'Inscripcion'
)
ORDER BY c.fecha_inicio DESC, f.siglas, deportista;

-- 4. Tabla de posiciones y efectividad de equipos agrupada por edición y disciplina
WITH estadisticas_equipos AS (
    SELECT 
        c.nombre_competencia AS edicion,
        dis.nombre_disciplina AS disciplina,
        eq.id_equipo,
        eq.nombre_equipo,
        f.siglas AS facultad,
        COUNT(par.id_participacion) AS partidos_jugados,
        SUM(CASE WHEN par.es_ganador = TRUE THEN 1 ELSE 0 END) AS ganados,
        SUM(CASE WHEN par.es_ganador = FALSE THEN 1 ELSE 0 END) AS perdidos,
        COALESCE(SUM(par.marcador_puntos), 0) AS puntos_anotados
    FROM equipo eq
    INNER JOIN registro_delegacion rd ON eq.id_registro_delegacion = rd.id_registro_delegacion
    INNER JOIN competencia c ON rd.id_competencia = c.id_competencia
    INNER JOIN delegacion del ON rd.id_delegacion = del.id_delegacion
    INNER JOIN facultad f ON del.id_facultad = f.id_facultad
    INNER JOIN disciplina_categoria dcat ON eq.id_disciplina_categoria = dcat.id_disciplina_categoria
    INNER JOIN disciplina dis ON dcat.id_disciplina = dis.id_disciplina
    INNER JOIN participacion par ON eq.id_equipo = par.id_equipo
    GROUP BY c.nombre_competencia, dis.nombre_disciplina, eq.id_equipo, eq.nombre_equipo, f.siglas
)
SELECT 
    edicion,
    disciplina,
    RANK() OVER (
        PARTITION BY edicion, disciplina 
        ORDER BY ganados DESC, puntos_anotados DESC
    ) AS posicion,
    nombre_equipo,
    facultad,
    partidos_jugados,
    ganados,
    perdidos,
    puntos_anotados,
    ROUND((ganados / partidos_jugados) * 100, 1) AS efectividad_pct
FROM estadisticas_equipos
ORDER BY edicion, disciplina, posicion;

-- 5. Rigurosidad arbitral: jueces cuyo promedio de multa iguala o supera el promedio general
SELECT 
    CONCAT(pa.nombres, ' ', pa.apellidos) AS arbitro,
    pa.tipo_juez,
    COALESCE(enc.encuentros_dirigidos, 0) AS encuentros_dirigidos,
    COUNT(s.id_sancion) AS total_sanciones,
    SUM(CASE WHEN s.tipo_sancion = 'Tarjeta_Amarilla' THEN 1 ELSE 0 END) AS amarillas,
    SUM(CASE WHEN s.tipo_sancion = 'Tarjeta_Roja' THEN 1 ELSE 0 END) AS rojas,
    SUM(CASE WHEN s.tipo_sancion = 'Sancion_Barra' THEN 1 ELSE 0 END) AS sanciones_barra,
    COALESCE(SUM(s.multa_economica), 0.00) AS total_multas_impuestas,
    ROUND(AVG(s.multa_economica), 2) AS promedio_multa_juez
FROM personal_arbitraje pa
LEFT JOIN (
    SELECT id_juez, COUNT(*) AS encuentros_dirigidos
    FROM encuentro
    GROUP BY id_juez
) enc ON pa.id_juez = enc.id_juez
LEFT JOIN sancion s ON pa.id_juez = s.id_juez
GROUP BY pa.id_juez, pa.nombres, pa.apellidos, pa.tipo_juez, enc.encuentros_dirigidos
HAVING AVG(s.multa_economica) >= (
    SELECT AVG(multa_economica)
    FROM sancion
)
ORDER BY total_multas_impuestas DESC;

-- 6. Cuadro de honor histórico unificado (campeones colectivos e individuales por año)
SELECT 
    YEAR(c.fecha_inicio) AS anio,
    dis.nombre_disciplina AS disciplina,
    cat.nombre_categoria AS categoria,
    COALESCE(prb.nombre_prueba, 'Deporte Colectivo') AS modalidad_prueba,
    CASE 
        WHEN prm.id_equipo IS NOT NULL THEN eq.nombre_equipo
        ELSE CONCAT(dep.primer_nombre, ' ', dep.primer_apellido)
    END AS ganador,
    CASE 
        WHEN prm.id_equipo IS NOT NULL THEN 'Equipo'
        ELSE 'Individual'
    END AS tipo_participacion,
    COALESCE(f_eq.siglas, f_dep.siglas) AS facultad,
    prm.puesto,
    prm.tipo_premio,
    prm.fecha_premiacion
FROM premiacion prm
INNER JOIN competencia c ON prm.id_competencia = c.id_competencia
INNER JOIN disciplina_categoria dcat ON prm.id_disciplina_categoria = dcat.id_disciplina_categoria
INNER JOIN disciplina dis ON dcat.id_disciplina = dis.id_disciplina
INNER JOIN categoria cat ON dcat.id_categoria = cat.id_categoria
LEFT JOIN prueba prb ON prm.id_prueba = prb.id_prueba
LEFT JOIN equipo eq ON prm.id_equipo = eq.id_equipo
LEFT JOIN registro_delegacion rd ON eq.id_registro_delegacion = rd.id_registro_delegacion
LEFT JOIN delegacion del_eq ON rd.id_delegacion = del_eq.id_delegacion
LEFT JOIN facultad f_eq ON del_eq.id_facultad = f_eq.id_facultad
LEFT JOIN deportista dep ON prm.id_deportista = dep.id_deportista
LEFT JOIN delegacion del_dep ON dep.id_delegacion = del_dep.id_delegacion
LEFT JOIN facultad f_dep ON del_dep.id_facultad = f_dep.id_facultad
ORDER BY anio DESC, dis.nombre_disciplina, prm.puesto ASC;