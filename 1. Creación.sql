-- Creación de la base de datos

CREATE DATABASE TP_BBDD1_2025_G08;
GO

USE TP_BBDD1_2025_G08;
GO

-- Creación de tablas

CREATE TABLE Arbol(
    ID_Arbol int  NOT NULL,
    Codigo_Arbol varchar(40)  NOT NULL,
    ID_Especie int  NOT NULL,
    ID_Ubicacion int  NOT NULL,
    Coordenadas_lat decimal(10,7)  NOT NULL,
    Coordenadas_lon decimal(10,7)  NOT NULL,
    Fecha_plantado date  NULL,
    Altura decimal(5,2)  NULL,
    Fecha_medida_altura date  NULL,
    ID_Estado_Salud int  NOT NULL,
    CONSTRAINT AK_0 UNIQUE (Codigo_Arbol),
    CONSTRAINT Arbol_pk PRIMARY KEY  (ID_Arbol)
);

CREATE TABLE Cuadrilla(
    ID_Cuadrilla int  NOT NULL,
    ID_Tipo_Tarea int  NOT NULL,
    Codigo_cuadrilla varchar(40)  NOT NULL,
    CONSTRAINT AK_1 UNIQUE (Codigo_cuadrilla),
    CONSTRAINT Cuadrilla_pk PRIMARY KEY  (ID_Cuadrilla)
);

CREATE TABLE Empleados(
    ID_Empleados int  NOT NULL,
    CUIL varchar(50)  NOT NULL,
    Nombre_completo varchar(80)  NOT NULL,
    Numero_telefonico varchar(80)  NOT NULL,
    Fecha_ingreso_direccion date  NOT NULL,
    ID_Cuadrilla int  NOT NULL,
    CONSTRAINT AK_2 UNIQUE (CUIL),
    CONSTRAINT Empleados_pk PRIMARY KEY  (ID_Empleados)
);

CREATE TABLE Especie(
    ID_Especie int  NOT NULL,
    Nombre_comun varchar(100)  NOT NULL,
    Nombre_cientifico varchar(100)  NOT NULL,
    CONSTRAINT AK_3 UNIQUE (Nombre_comun),
    CONSTRAINT Especie_pk PRIMARY KEY  (ID_Especie)
);

CREATE TABLE Estado_Salud(
    ID_Estado_Salud int  NOT NULL,
    Nombre_estado varchar(120)  NOT NULL,
    CONSTRAINT AK_4 UNIQUE (Nombre_estado),
    CONSTRAINT Estado_Salud_pk PRIMARY KEY  (ID_Estado_Salud)
);

CREATE TABLE Motivo(
    ID_Motivo int  NOT NULL,
    Nombre_motivo varchar(800)  NOT NULL,
    CONSTRAINT Motivo_pk PRIMARY KEY  (ID_Motivo)
);

CREATE TABLE Reclamos(
    ID_Reclamos int  NOT NULL,
    Mail varchar(100)  NOT NULL,
    Fecha_reclamo date  NOT NULL,
    Codigo_Arbol varchar(40)  NOT NULL,
    ID_Tarea int  NULL,
    ID_Motivo int  NOT NULL,
    CONSTRAINT Reclamos_pk PRIMARY KEY  (ID_Reclamos)
);

CREATE TABLE Tarea(
    ID_Tarea int  NOT NULL,
    Fecha_planificada date  NOT NULL,
    Fecha_realizada date  NULL,
    Comentario varchar(max)  NULL,
    ID_Tipo_Tarea int  NOT NULL,
    ID_Cuadrilla int  NOT NULL,
    CONSTRAINT Tarea_pk PRIMARY KEY  (ID_Tarea)
);

CREATE TABLE Tarea_Arbol(
    ID_Tarea_Arbol int  NOT NULL,
    ID_Tarea int  NOT NULL,
    Codigo_Arbol varchar(40)  NOT NULL,
    Observaciones varchar(max)  NULL,
    CONSTRAINT Tarea_Arbol_pk PRIMARY KEY  (ID_Tarea_Arbol)
);

CREATE TABLE Tipo_Tarea(
    ID_Tipo_Tarea int  NOT NULL,
    Nombre varchar(80)  NOT NULL,
    CONSTRAINT AK_5 UNIQUE (Nombre),
    CONSTRAINT Tipo_Tarea_pk PRIMARY KEY  (ID_Tipo_Tarea)
);

CREATE TABLE Ubicacion(
    ID_Ubicacion int  NOT NULL,
    Nombre_ubicacion varchar(100)  NOT NULL,
    CONSTRAINT AK_6 UNIQUE (Nombre_ubicacion),
    CONSTRAINT Ubicacion_pk PRIMARY KEY  (ID_Ubicacion)
);

-- foreign keys
ALTER TABLE Arbol ADD CONSTRAINT FK_Arbol_Especie
    FOREIGN KEY (ID_Especie)
    REFERENCES Especie (ID_Especie);

ALTER TABLE Arbol ADD CONSTRAINT FK_Arbol_Estado
    FOREIGN KEY (ID_Estado_Salud)
    REFERENCES Estado_Salud (ID_Estado_Salud);

ALTER TABLE Arbol ADD CONSTRAINT FK_Arbol_Ubicacion
    FOREIGN KEY (ID_Ubicacion)
    REFERENCES Ubicacion (ID_Ubicacion);

ALTER TABLE Cuadrilla ADD CONSTRAINT FK_Cuadrilla_Tipo_Tarea
    FOREIGN KEY (ID_Tipo_Tarea)
    REFERENCES Tipo_Tarea (ID_Tipo_Tarea);

ALTER TABLE Empleados ADD CONSTRAINT FK_Empleados_Cuadrilla
    FOREIGN KEY (ID_Cuadrilla)
    REFERENCES Cuadrilla (ID_Cuadrilla);

ALTER TABLE Reclamos ADD CONSTRAINT FK_Reclamos_Arbol
    FOREIGN KEY (Codigo_Arbol)
    REFERENCES Arbol (Codigo_Arbol);

ALTER TABLE Reclamos ADD CONSTRAINT FK_Reclamos_Motivo
    FOREIGN KEY (ID_Motivo)
    REFERENCES Motivo (ID_Motivo);

ALTER TABLE Reclamos ADD CONSTRAINT FK_Reclamos_Tarea
    FOREIGN KEY (ID_Tarea)
    REFERENCES Tarea (ID_Tarea);

ALTER TABLE Tarea_Arbol ADD CONSTRAINT FK_TareaArbol_Arbol
    FOREIGN KEY (Codigo_Arbol)
    REFERENCES Arbol (Codigo_Arbol);

ALTER TABLE Tarea_Arbol ADD CONSTRAINT FK_TareaArbol_Tarea
    FOREIGN KEY (ID_Tarea)
    REFERENCES Tarea (ID_Tarea);

ALTER TABLE Tarea ADD CONSTRAINT FK_Tarea_Cuadrilla
    FOREIGN KEY (ID_Cuadrilla)
    REFERENCES Cuadrilla (ID_Cuadrilla);

ALTER TABLE Tarea ADD CONSTRAINT FK_Tarea_Tipo
    FOREIGN KEY (ID_Tipo_Tarea)
    REFERENCES Tipo_Tarea (ID_Tipo_Tarea);

-- Creación de vistas

GO
CREATE VIEW Vista_Reclamos AS
SELECT r.ID_Reclamos, r.Fecha_reclamo, r.Codigo_Arbol,
    DATEDIFF(DAY, r.Fecha_reclamo, ISNULL(t.Fecha_planificada, GETDATE())) AS Dias_asignacion,
    DATEDIFF(DAY, r.Fecha_reclamo, ISNULL(t.Fecha_realizada, GETDATE())) AS Dias_resolucion
FROM Reclamos r
LEFT JOIN Tarea t ON r.ID_Tarea = t.ID_Tarea;
GO

GO
CREATE VIEW Resumen_Tareas_Realizadas AS
SELECT tt.ID_Tipo_Tarea, tt.Nombre AS Tipo_Tarea,
    MIN(t.Fecha_realizada) AS Primera_Tarea_Realizada,
    MAX(t.Fecha_realizada) AS Ultima_Tarea_Realizada,
    COUNT(*) AS Cantidad_Tareas_Realizadas
FROM Tarea t
LEFT JOIN Tipo_Tarea tt ON t.ID_Tipo_Tarea = tt.ID_Tipo_Tarea
WHERE t.Fecha_realizada IS NOT NULL
GROUP BY tt.ID_Tipo_Tarea, tt.Nombre;
GO

-- Creación del procedimiento

CREATE PROCEDURE Verificar_Tareas_Pendientes
    @Codigo_Arbol VARCHAR(40),
    @ID_Tipo_Tarea INT,
    @Proxima_Fecha DATE OUTPUT
AS
BEGIN
    DECLARE @Cantidad INT;

    SELECT
        @Cantidad = COUNT(*),
        @Proxima_Fecha = MIN(t.Fecha_planificada)
    FROM Tarea t
    JOIN Tarea_Arbol ta ON t.ID_Tarea = ta.ID_Tarea
    WHERE ta.Codigo_Arbol = @Codigo_Arbol
      AND t.ID_Tipo_Tarea = @ID_Tipo_Tarea
      AND t.Fecha_realizada IS NULL;

    RETURN @Cantidad;
END;
GO