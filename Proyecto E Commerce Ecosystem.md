# Proyecto E-Commerce Ecosystem - Riwi Performance Test

## Project Description / Descripción del Proyecto

**English:** 

**Español:** 
Este proyecto contiene el diseño e implementación física de una base de datos para la gestión e-commerce de una cadena de distribución y abastecimiento.

------------------------------------------------------------------------

## Technologies Used / Tecnologías Utilizadas

-   MySQL Workbench
-   Microsoft Excel
-   Draw.io
-   Visual Studio Code


------------------------------------------------------------------------

## Database Engine / Motor de Base de Datos

MySQL 8.0

------------------------------------------------------------------------

## Normalization Process / Proceso de Normalización

**English:** The data was normalized to Third Normal Form (3NF).


------------------------------------------------------------------------

##Estructura del Modelo de Datos (Tablas)

Tables / Tablas:

-  eco_categories: Clasificación jerárquica de los productos alimenticios.
-  eco_distribution_centers*: Sedes logísticas de distribución.
-  eco_clients: Registro único de clientes (Depende de ciudades).
-  eco_products: Catálogo de bienes y control de stock (Depende de categorías)
-  eco_orders: Registro consolidado de pedidos y cantidades (Centraliza las relaciones).

------------------------------------------------------------------------
