# Diseño e Implementación de Base de Datos Relacional (SQL)

Modelado conceptual, lógico y físico de una base de datos relacional desarrollado para la materia **Base de Datos 1** — *Tecnicatura Universitaria en Inteligencia Artificial (UNR)*.

---

## Descripción del problema

El objetivo del proyecto es diseñar e implementar una base de datos normalizada para gestionar **[completar con el rubro del TP, ej: reservas de un complejo deportivo / gestión de una clínica / plataforma de cursos]**, asegurando integridad referencial, eliminación de redundancias y soporte para consultas analíticas y operativas.

---

## Diagrama Entidad-Relación / Modelo Relacional

![Diagrama Entidad-Relación](docs/diagrama_er.png)

---

## Estructura del repositorio

* `01_creacion.sql` — Script DDL con la creación de la base de datos, tablas, claves primarias (`PK`), claves foráneas (`FK`) y restricciones (`CHECK`, `UNIQUE`, `NOT NULL`).
* `02_insercion.sql` — Script DML con el lote de datos de prueba para validar relaciones y cardinalidades.
* `03_consultas.sql` — Consultas SQL resueltas (joins, agregaciones, subconsultas y filtros).
* `docs/` — Consigna original del trabajo práctico, informe técnico y diagrama en alta resolución.

---

## Cómo ejecutar los scripts

1. Abrir el gestor de base de datos (**[MySQL Workbench / SQL Server / PostgreSQL]**).
2. Ejecutar `01_creacion.sql` para generar el esquema y las tablas.
3. Ejecutar `02_insercion.sql` para poblar la base con datos iniciales.
4. Ejecutar `03_consultas.sql` para probar los casos de uso y reportes.
