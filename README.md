# sql-select-fundamentals

Consultas SQL básicas con `SELECT` y alias para el equipo de finanzas de TechStore.

---

## Contenido del repositorio

```
sql-select-fundamentals/
├── consultas_basicas.sql
└── README.md
```

---

## Consultas incluidas

| # | Descripción |
|---|-------------|
| 1 | Exploración general de la tabla `sales` con `SELECT *` |
| 2 | Selección de columnas específicas para el área de finanzas |
| 3 | Selección con alias en español para stakeholders no técnicos |

---

## Preguntas de documentación

### ¿Por qué es mala práctica usar `SELECT *` en producción?

Usar `SELECT *` puede parecer cómodo al escribir una consulta rápida, pero en un entorno de producción genera problemas concretos:

**1. Rendimiento**
Cuando se ejecuta `SELECT *`, la base de datos transfiere todas las columnas de la tabla al cliente, incluso las que nunca se van a usar. En tablas con muchas columnas o millones de filas, esto aumenta innecesariamente el uso de memoria, el tráfico de red y el tiempo de respuesta. Si solo necesitamos tres campos, cargar veinte es un desperdicio de recursos.

**2. Mantenibilidad**
Si en algún momento alguien agrega, elimina o reordena columnas en la tabla, una consulta con `SELECT *` puede devolver resultados distintos sin que el código haya cambiado. Por ejemplo, si un script espera que la tercera columna sea `total_amount` y se agrega una columna nueva antes de ella, el script empieza a leer datos incorrectos sin lanzar ningún error evidente. Nombrar las columnas explícitamente hace que el código sea predecible y más fácil de mantener.

**3. Seguridad**
Las tablas suelen contener columnas sensibles como contraseñas hasheadas, datos personales, tokens de autenticación o información financiera confidencial. Al usar `SELECT *`, esos datos viajan por la red y quedan expuestos en los resultados aunque no sean necesarios para la consulta. Especificar las columnas es una capa extra de control de acceso a la información.

---

### ¿Por qué son importantes los alias para un stakeholder no técnico?

Cuando un analista entrega un reporte a alguien del área de finanzas, esa persona no debería necesitar un diccionario de la base de datos para entender qué está mirando.

**Ejemplo concreto:**

Sin alias, el reporte muestra:

| order_date | product_name | quantity |
|------------|--------------|----------|
| 2024-01-05 | Laptop Pro 15 | 2 |

Una persona de finanzas podría preguntarse: *¿`order_date` es la fecha en que se hizo el pedido, en que se entregó, o en que se facturó? ¿`quantity` es unidades vendidas, devueltas, o disponibles en stock?*

Con alias en español y nombres descriptivos, el mismo reporte se ve así:

| fecha_pedido | nombre_producto | cantidad_unidades |
|--------------|-----------------|-------------------|
| 2024-01-05   | Laptop Pro 15   | 2                 |

Ahora cualquier persona del área puede leerlo directamente sin necesidad de asistencia técnica. El alias `total_amount AS monto_total` es otro ejemplo claro: la columna técnica `total_amount` no deja en claro si es el monto bruto, neto, en dólares o en pesos. `monto_total` es más directo, y si se quisiera ser aún más preciso, podría usarse `monto_total_ars` para eliminar cualquier ambigüedad.

Los alias no cambian los datos: solo hacen que la presentación de esos datos sea comprensible para quien toma decisiones.

---

## Tabla de referencia: `sales`

```sql
DROP TABLE IF EXISTS sales;
CREATE TABLE sales (
    order_id       INT,
    order_date     DATE,
    customer_id    INT,
    product_id     INT,
    product_name   VARCHAR(100),
    category       VARCHAR(50),
    quantity       INT,
    unit_price     DECIMAL(10,2),
    total_amount   DECIMAL(10,2)
);
```
