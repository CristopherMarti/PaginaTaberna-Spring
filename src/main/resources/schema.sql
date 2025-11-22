-- Tabla Administrador
CREATE TABLE IF NOT EXISTS administrador (
                                             adm_dni VARCHAR(8) PRIMARY KEY,
    adm_nombre VARCHAR(50) NOT NULL,
    adm_apellido VARCHAR(50) NOT NULL,
    adm_correo VARCHAR(100) UNIQUE NOT NULL,
    adm_contrasena VARCHAR(255) NOT NULL
    );

-- Tabla Tipo Producto
CREATE TABLE IF NOT EXISTS tipo_producto (
                                             tip_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
                                             tip_nombre VARCHAR(100) NOT NULL,
    tip_descripcion TEXT,
    tip_imagen VARCHAR(255),
    tip_fecha_creacion DATE DEFAULT CURRENT_DATE
    );

-- Tabla Producto
CREATE TABLE IF NOT EXISTS producto (
                                        pro_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
                                        pro_nombre VARCHAR(100) NOT NULL,
    pro_precio DECIMAL(10,2) NOT NULL,
    pro_descripcion TEXT,
    pro_imagen VARCHAR(255),
    tip_id INT NOT NULL,
    pro_fecha_creacion DATE DEFAULT CURRENT_DATE,
    CONSTRAINT fk_tipo_producto FOREIGN KEY (tip_id)
    REFERENCES tipo_producto(tip_id) ON DELETE CASCADE
    );

-- Tabla Ventas
CREATE TABLE IF NOT EXISTS ventas (
                                      ven_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
                                      ven_fecha TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                                      ven_metodo VARCHAR(50),
    ven_total DECIMAL(10,2) NOT NULL,
    ven_estado VARCHAR(30) DEFAULT 'COMPLETADA',
    adm_dni VARCHAR(8),
    CONSTRAINT fk_administrador FOREIGN KEY (adm_dni)
    REFERENCES administrador(adm_dni) ON DELETE SET NULL
    );