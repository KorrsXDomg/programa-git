# Sistema de Gestión de Clientes, Productos y Pedidos

Sistema web desarrollado como proyecto formativo del programa **Análisis y Desarrollo de Software** del SENA.

## Información del Proyecto

- **Aprendiz:** Angel David Martinez Tirado
- **Ficha:** 3186653
- **Programa:** Análisis y Desarrollo de Software
- **Instructor:** Andrés Mauricio Montoya Sánchez
- **Centro:** Tecnología del Diseño y la Productividad Empresarial - Regional Cundinamarca

## Descripción

Sistema que permite la gestión de:
- Clientes
- Productos
- Pedidos
- Categorías

Incluye funcionalidades de registro, consulta, actualización y eliminación de información, junto con un servicio de autenticación.

## Contenido del Repositorio

| Carpeta / Archivo              | Descripción                                      |
|--------------------------------|--------------------------------------------------|
| `GA7_AA2_EV01_Proyecto`        | Módulo de gestión de clientes (Java)             |
| `GA7_AA2_EV02_Web`             | Aplicación web (Servlet + JSP)                   |
| `GA7_AA3_EV01_Proyecto`        | Implementación MVC                               |
| `GA7_AA4_EV03_Frontend`        | Componentes de frontend                          |
| `src/com/sena/mvc`             | Estructura MVC                                   |
| `server.js`                    | Servidor de autenticación (Node.js / Express)    |
| `package.json`                 | Dependencias del servidor                        |
| `Script_Base_Datos.sql`        | Script de creación de la base de datos (MySQL)   |
| `ENLACE_REPOSITORIO.txt`       | Enlace del repositorio                           |

## Base de Datos

El script `Script_Base_Datos.sql` crea la base de datos `gestion_clientes_productos_pedidos` con las siguientes tablas:

- Cliente
- Categoria
- Producto
- Pedido
- DetallePedido

Incluye restricciones de clave primaria, clave foránea, NOT NULL, UNIQUE, CHECK y DEFAULT.

## Tecnologías Utilizadas

- Java
- HTML / CSS / JavaScript
- Node.js + Express
- MySQL
- Git / GitHub

## Ejecución del Servidor de Autenticación

```bash
npm install
node server.js
