# Proyecto Cafetería NW 2025

## Integrantes del Proyecto

1. **Brayan Emanuel Martinez Lazo** - 0801200500469
2. **Héctor Enrique Castellanos Canales** - 0401200400593
3. **Erick Roberto Mencia Flores** - 0801200200160
4. **Brayan Armando Ramírez Ramos** - 0209200201974

---

## Instrucciones de Base de Datos

### Orden de Ejecución de Scripts

Para crear la base de datos del sistema de cafetería, ejecutar los scripts SQL en el siguiente orden:

#### 1. **01_createdb_cafeteria.sql**
- Crea la base de datos `cafeteriadb`
- Crea el usuario `cafeteria` con permisos necesarios
- Establece los privilegios de acceso

#### 2. **01_security.sql**
- Crea las tablas de seguridad y autenticación del sistema

#### 3. **02_carretillas.sql**
- Crea las tablas para manejo del carrito de compras

#### 4. **productos.sql**
- Crea las tablas de productos, marcas y categorías

#### 5. **03_clientes.sql**
- Crea la tabla de clientes
- Inserta datos de prueba

#### 6. **05_bitacora.sql**
- Crea la tabla de bitácora para auditoría

#### 7. **11_detalle_compra.sql**
- Crea la tabla de detalle de compras

#### 8. **10_incidentes_estudiantiles.sql**
- Crea la tabla de incidentes estudiantiles

#### 9. **06_ventas_funciones.sql**
- Inserta funciones para el controlador de ventas

#### 10. **trigger.sql**
- Crea triggers adicionales del sistema

---

## Tablas Creadas en la Base de Datos

### Módulo de Seguridad
- **usuario**: Almacena información de usuarios del sistema
- **roles**: Define los roles de acceso
- **roles_usuarios**: Relación entre usuarios y roles
- **funciones**: Define las funciones disponibles en el sistema
- **funciones_roles**: Relación entre roles y funciones

### Módulo de Productos
- **products**: Catálogo de productos (versión principal)
- **productos**: Tabla alternativa de productos con marcas y categorías
- **marcas**: Catálogo de marcas de productos
- **categorias**: Categorías de productos

### Módulo de Carrito de Compras
- **carretilla**: Carrito de compras para usuarios autenticados
- **carretillaanon**: Carrito de compras para usuarios anónimos

### Módulo de Clientes
- **clientes**: Información de clientes registrados

### Módulo de Compras
- **detalle_compra**: Detalles de las compras realizadas

### Módulo de Auditoría
- **bitacora**: Registro de acciones del sistema

### Módulo Adicional
- **incidentes_estudiantiles**: Registro de incidentes estudiantiles

---

## Notas Importantes

1. Ejecutar los scripts en el orden especificado para evitar errores de dependencias entre tablas
2. Verificar que el usuario `cafeteria` tenga los permisos adecuados
3. La base de datos utiliza el charset `utf8` y `utf8mb4` según la tabla
4. Algunas tablas tienen datos de prueba incluidos en sus scripts

---

**Fecha de creación:** Diciembre 12, 2025
