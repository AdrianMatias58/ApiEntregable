CREATE DATABASE IF NOT EXISTS abogadossa
CREATE TABLE IF NOT EXISTS rol (
    id_rol INT AUTO_INCREMENT PRIMARY KEY,
    nombre_rol VARCHAR(255),
    descripcion VARCHAR(255),
    eliminado BOOLEAN NOT NULL DEFAULT FALSE
);

-- 2. Crear tabla Abogado (es la tabla dependiente)
CREATE TABLE IF NOT EXISTS abogado (
    id_abogado INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(255),
    apellido VARCHAR(255),
    nro_registro VARCHAR(100),
    telefono VARCHAR(20),
    correo VARCHAR(255),
    activo BOOLEAN DEFAULT TRUE,
    fecha_creacion DATETIME DEFAULT CURRENT_TIMESTAMP,
    fecha_eliminacion DATETIME,
    id_rol INT NOT NULL,
    CONSTRAINT fk_abogado_rol 
        FOREIGN KEY (id_rol) 
        REFERENCES rol(id_rol)
        ON DELETE RESTRICT 
        ON UPDATE CASCADE
);

INSERT INTO rol (nombre_rol, descripcion, eliminado) 
VALUES ('Administrador', 'Acceso total al sistema', false),
       ('Socio', 'Abogado con privilegios de gestión', false),
       ('Junior', 'Abogado en formación', false);