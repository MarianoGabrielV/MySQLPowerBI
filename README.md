# 🌍 World Database Analysis | MySQL + Power BI

Proyecto de análisis de datos utilizando MySQL para modelado y preparación de datos, y Power BI para visualización ejecutiva.

El proyecto trabaja sobre el dataset clásico `world`, creando una capa de vistas SQL para estructurar la información antes de su consumo en Power BI.

---

## 🛠 Tecnologías Utilizadas

- MySQL
- SQL (Views, Joins, Aggregations)
- Power BI
- Data Modeling
- Business Intelligence

---

## 📂 Archivos del Proyecto

- `MySQLScripts.sql` → Contiene todas las vistas y consultas necesarias.
- `SqlPowerBi.pbix` → Dashboard final en Power BI.

---

## 🚀 Cómo Ejecutar el Proyecto

### 1️⃣ Requisitos

- MySQL instalado
- Base de datos `world` cargada
- Power BI Desktop

---

### 2️⃣ Importar Base de Datos

Si no tenés la base `world`, podés importarla desde:

https://dev.mysql.com/doc/index-other.html

---

### 3️⃣ Ejecutar Scripts SQL

Abrir MySQL Workbench o consola y ejecutar:

```sql
USE world;
SOURCE MySQLScripts.sql;
