-- Consultas

SELECT TOP 1 c.Codigo_cuadrilla, COUNT(*) AS Cantidad_Tareas
FROM Tarea t
LEFT JOIN Cuadrilla c ON c.ID_Cuadrilla = t.ID_Cuadrilla
WHERE t.Fecha_realizada >= '2025-10-01' AND t.Fecha_realizada <  '2025-11-01'
GROUP BY c.Codigo_cuadrilla
ORDER BY Cantidad_Tareas DESC;

SELECT m.Nombre_motivo, COUNT(*) AS Cantidad_Reclamos_No_Asignados
FROM Reclamos r
JOIN Motivo m ON r.ID_Motivo = m.ID_Motivo
WHERE r.ID_Tarea IS NULL
GROUP BY m.Nombre_motivo
HAVING COUNT(*) > 3;

SELECT a.Codigo_Arbol, e.Nombre_comun AS Especie, u.Nombre_ubicacion AS Ubicacion
FROM Arbol a
JOIN Especie e ON a.ID_Especie = e.ID_Especie
JOIN Ubicacion u ON a.ID_Ubicacion = u.ID_Ubicacion
LEFT JOIN Reclamos r ON a.Codigo_Arbol = r.Codigo_Arbol
WHERE r.Codigo_Arbol IS NULL;

SELECT e.Nombre_comun AS Especie, a.Codigo_Arbol, a.Altura
FROM (SELECT ID_Arbol, Codigo_Arbol, ID_Especie, Altura,
        ROW_NUMBER() OVER (
            PARTITION BY ID_Especie
            ORDER BY Altura DESC
        ) AS rn
    FROM Arbol
    WHERE Altura IS NOT NULL
) AS a
LEFT JOIN Especie e ON e.ID_Especie = a.ID_Especie
WHERE rn <= 3
ORDER BY e.Nombre_comun ASC, a.Altura DESC;

-- Vistas

SELECT ID_Reclamos, Codigo_Arbol, Dias_asignacion
FROM Vista_Reclamos
WHERE Dias_asignacion > 10;

SELECT * FROM Vista_Reclamos
WHERE Dias_asignacion = DATEDIFF(DAY, Fecha_reclamo, GETDATE());


SELECT Tipo_Tarea, Cantidad_Tareas_Realizadas, Primera_Tarea_Realizada, Ultima_Tarea_Realizada
FROM Resumen_Tareas_Realizadas
WHERE Tipo_Tarea = 'Poda';

SELECT Tipo_Tarea, Cantidad_Tareas_Realizadas
FROM Resumen_Tareas_Realizadas
WHERE Cantidad_Tareas_Realizadas > 3;


-- Procedimientos

DECLARE @Fecha DATE;
DECLARE @Cantidad INT;

EXEC @Cantidad = Verificar_Tareas_Pendientes
    @Codigo_Arbol = 'A001',
    @ID_Tipo_Tarea = 1,
    @Proxima_Fecha = @Fecha OUTPUT;

SELECT
    @Cantidad AS Cantidad_Tareas_Pendientes,
    @Fecha AS Proxima_Tarea_Planificada;


DECLARE @Fecha DATE;
DECLARE @Cantidad INT;

EXEC @Cantidad = Verificar_Tareas_Pendientes
    @Codigo_Arbol = 'A999',
    @ID_Tipo_Tarea = 1,
    @Proxima_Fecha = @Fecha OUTPUT;

SELECT
    @Cantidad AS Cantidad_Tareas_Pendientes,
    @Fecha AS Proxima_Tarea_Planificada;
