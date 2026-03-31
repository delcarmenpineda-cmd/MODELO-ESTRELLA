-- ==========================================
-- MODELO ESTRELLA: BASE DE DATOS JARDINERÍA
-- ==========================================

-- 1. Dimensión Tiempo
CREATE TABLE dim_tiempo (
    id_fecha INT PRIMARY KEY, -- Formato numérico YYYYMMDD (Ej: 20240331)
    fecha_completa DATE NOT NULL,
    anio INT NOT NULL,
    mes INT NOT NULL,
    trimestre INT NOT NULL,
    dia_semana VARCHAR(15) NOT NULL
);

-- 2. Dimensión Cliente
CREATE TABLE dim_cliente (
    id_cliente INT PRIMARY KEY,
    nombre_cliente VARCHAR(50) NOT NULL,
    ciudad VARCHAR(50),
    pais VARCHAR(50),
    limite_credito NUMERIC(15,2)
);

-- 3. Dimensión Producto
CREATE TABLE dim_producto (
    id_producto VARCHAR(15) PRIMARY KEY, -- Usamos VARCHAR por los códigos alfanuméricos
    nombre_producto VARCHAR(70) NOT NULL,
    gama VARCHAR(50) NOT NULL,
    proveedor VARCHAR(50)
);

-- 4. Dimensión Empleado
CREATE TABLE dim_empleado (
    id_empleado INT PRIMARY KEY,
    nombre_completo VARCHAR(100) NOT NULL,
    puesto VARCHAR(50),
    oficina_ciudad VARCHAR(50),
    oficina_pais VARCHAR(50)
);

-- 5. Tabla de Hechos: Ventas (Se crea al final para poder referenciar a las dimensiones)
CREATE TABLE hechos_ventas (
    id_venta SERIAL PRIMARY KEY, -- Identificador único para cada línea de venta
    
    -- Claves Foráneas (Conexión con las dimensiones)
    id_fecha INT NOT NULL,
    id_cliente INT NOT NULL,
    id_producto VARCHAR(15) NOT NULL,
    id_empleado INT NOT NULL,
    
    -- Métricas / Hechos
    cantidad_vendida INT NOT NULL,
    precio_unitario NUMERIC(15,2) NOT NULL,
    total_venta NUMERIC(15,2) NOT NULL, -- (cantidad * precio_unitario)
    costo_total NUMERIC(15,2),          -- Opcional
    
    -- Restricciones de Integridad Referencial
    FOREIGN KEY (id_fecha) REFERENCES dim_tiempo (id_fecha),
    FOREIGN KEY (id_cliente) REFERENCES dim_cliente (id_cliente),
    FOREIGN KEY (id_producto) REFERENCES dim_producto (id_producto),
    FOREIGN KEY (id_cliente) REFERENCES dim_cliente (id_cliente)
);