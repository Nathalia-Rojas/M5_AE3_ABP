# 📦 Base de Datos de Clientes y Pedidos

Este proyecto contiene la creación y gestión de una base de datos con dos tablas principales: **clientes** y **pedidos**. Incluye inserciones de datos, consultas SQL, actualizaciones, eliminaciones y proyecciones solicitadas como parte del ejercicio práctico.

---

## 📌 Modelo ERD


**Tabla: clientes**
- id (PK)
- nombre
- direccion
- telefono

**Tabla: pedidos**
- id (PK)
- cliente_id (FK → clientes.id)
- fecha
- total

---

## 🛠️ Tecnologías utilizadas
- SQL (MySQL o MariaDB compatible)
- Llaves foráneas con `ON DELETE CASCADE`
- Scripts de creación, inserción y consultas

---

## 📥 Contenido del archivo `.sql`

El archivo incluye:

### ✔️ Creación de tablas  
- Tabla `clientes`  
- Tabla `pedidos` con `FOREIGN KEY` y `ON DELETE CASCADE`

### ✔️ Inserción de datos  
- 5 clientes de prueba  
- 10 pedidos asociados  

### ✔️ Consultas solicitadas  
- Proyección de clientes y pedidos  
- Pedidos por cliente específico  
- Total gastado por cliente  
- Actualización de dirección  
- Eliminación de cliente y sus pedidos  
- Top 3 clientes con más pedidos  

---

## ▶️ Cómo ejecutar el archivo

1. Abre tu entorno de base de datos (MySQL, MariaDB o phpMyAdmin).
2. Crea una base de datos, por ejemplo:

   ```sql
   CREATE DATABASE tienda;
   USE tienda;

3. Importa el archivo .sql o pégalo en tu consola.

Estructura del repositorio

├── solucion_clientes_pedidos.sql
└── README.md


Autor

Proyecto realizado para práctica de consultas SQL y manipulación de bases de datos relacionales.