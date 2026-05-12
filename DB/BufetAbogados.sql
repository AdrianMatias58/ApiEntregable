CREATE DATABASE IF NOT EXISTS bufetdeabogadosSA
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE bufetdeabogadosSA;

-- ------------------------------------------------------------
-- 1. ROLES DEL SISTEMA
-- ------------------------------------------------------------
CREATE TABLE rol (
    id_rol           INT           NOT NULL AUTO_INCREMENT,
    nombre_rol       CHAR(20)      NOT NULL,
    descripcion      CHAR(100)     NOT NULL DEFAULT '',
    eliminado        TINYINT(1)    NOT NULL DEFAULT 0,
    CONSTRAINT pk_rol        PRIMARY KEY (id_rol),
    CONSTRAINT uq_rol_nombre UNIQUE      (nombre_rol)
) ENGINE=InnoDB;

-- ------------------------------------------------------------
-- 2. USUARIOS
-- ------------------------------------------------------------
CREATE TABLE usuario (
    id_usuario      INT          NOT NULL AUTO_INCREMENT,
    correo          CHAR(100)    NOT NULL,
    contrasena      CHAR(60)     NOT NULL COMMENT 'Hash bcrypt',
    id_rol          INT          NOT NULL,
    activo          TINYINT(1)   NOT NULL DEFAULT 1,
    eliminado       TINYINT(1)   NOT NULL DEFAULT 0,
    fecha_creacion  DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    fecha_eliminacion DATETIME   NULL,
    ultimo_acceso   DATETIME     NULL,
    CONSTRAINT pk_usuario        PRIMARY KEY (id_usuario),
    CONSTRAINT uq_usuario_correo UNIQUE      (correo),
    CONSTRAINT fk_usuario_rol    FOREIGN KEY (id_rol)
        REFERENCES rol (id_rol) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

-- ------------------------------------------------------------
-- 3. ESTADO LICENCIA
-- ------------------------------------------------------------
CREATE TABLE estado_licencia (
    id_estado_licencia  INT       NOT NULL AUTO_INCREMENT,
    descripcion         CHAR(20)  NOT NULL,
    eliminado           TINYINT(1) NOT NULL DEFAULT 0,
    CONSTRAINT pk_estado_licencia        PRIMARY KEY (id_estado_licencia),
    CONSTRAINT uq_estado_licencia_desc   UNIQUE      (descripcion)
) ENGINE=InnoDB;

-- ------------------------------------------------------------
-- 4. ÁREA DE PRÁCTICA
-- ------------------------------------------------------------
CREATE TABLE area_practica (
    id_area_practica  INT       NOT NULL AUTO_INCREMENT,
    nombre            CHAR(30)  NOT NULL,
    eliminado         TINYINT(1) NOT NULL DEFAULT 0,
    CONSTRAINT pk_area_practica        PRIMARY KEY (id_area_practica),
    CONSTRAINT uq_area_practica_nombre UNIQUE      (nombre)
) ENGINE=InnoDB;

-- ------------------------------------------------------------
-- 5. SUB-ESPECIALIDADES
-- ------------------------------------------------------------
CREATE TABLE sub_especialidad (
    id_sub_especialidad  INT       NOT NULL AUTO_INCREMENT,
    nombre               CHAR(60)  NOT NULL,
    id_area_practica     INT       NOT NULL,
    eliminado            TINYINT(1) NOT NULL DEFAULT 0,
    CONSTRAINT pk_sub_especialidad      PRIMARY KEY (id_sub_especialidad),
    CONSTRAINT uq_sub_esp_nombre_area   UNIQUE      (nombre, id_area_practica),
    CONSTRAINT fk_sub_esp_area          FOREIGN KEY (id_area_practica)
        REFERENCES area_practica (id_area_practica) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

-- ------------------------------------------------------------
-- 6. ABOGADO
-- ------------------------------------------------------------
CREATE TABLE abogado (
    id_abogado          INT       NOT NULL AUTO_INCREMENT,
    id_usuario          INT       NOT NULL,
    nombre              CHAR(60)  NOT NULL,
    apellido            CHAR(60)  NOT NULL,
    correo              CHAR(100) NOT NULL,
    telefono            CHAR(15)  NOT NULL,
    nro_colegiatura     CHAR(20)  NOT NULL,
    jurisdiccion        CHAR(80)  NOT NULL,
    id_estado_licencia  INT       NOT NULL,
    eliminado           TINYINT(1) NOT NULL DEFAULT 0,
    fecha_eliminacion   DATETIME   NULL,
    CONSTRAINT pk_abogado              PRIMARY KEY (id_abogado),
    CONSTRAINT uq_abogado_usuario      UNIQUE      (id_usuario),
    CONSTRAINT uq_abogado_correo       UNIQUE      (correo),
    CONSTRAINT uq_abogado_colegiatura  UNIQUE      (nro_colegiatura),
    CONSTRAINT fk_abogado_usuario      FOREIGN KEY (id_usuario)
        REFERENCES usuario (id_usuario) ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_abogado_licencia     FOREIGN KEY (id_estado_licencia)
        REFERENCES estado_licencia (id_estado_licencia) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

-- ------------------------------------------------------------
-- 7. ABOGADO ↔ ÁREA DE PRÁCTICA  (N:M)
-- ------------------------------------------------------------
CREATE TABLE abogado_area_practica (
    id_abogado        INT  NOT NULL,
    id_area_practica  INT  NOT NULL,
    CONSTRAINT pk_abogado_area    PRIMARY KEY (id_abogado, id_area_practica),
    CONSTRAINT fk_aap_abogado     FOREIGN KEY (id_abogado)
        REFERENCES abogado (id_abogado)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_aap_area        FOREIGN KEY (id_area_practica)
        REFERENCES area_practica (id_area_practica)
        ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB COMMENT='Áreas de práctica asignadas a cada abogado';


-- ------------------------------------------------------------
-- 8. ABOGADO ↔ SUB-ESPECIALIDAD  (N:M)
-- ------------------------------------------------------------
CREATE TABLE abogado_sub_especialidad (
    id_abogado           INT  NOT NULL,
    id_sub_especialidad  INT  NOT NULL,
    CONSTRAINT pk_abogado_sub     PRIMARY KEY (id_abogado, id_sub_especialidad),
    CONSTRAINT fk_ase_abogado     FOREIGN KEY (id_abogado)
        REFERENCES abogado (id_abogado)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_ase_sub         FOREIGN KEY (id_sub_especialidad)
        REFERENCES sub_especialidad (id_sub_especialidad)
        ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB COMMENT='Sub-especialidades asignadas a cada abogado';


-- ------------------------------------------------------------
-- 9. CLIENTE
-- ------------------------------------------------------------
CREATE TABLE cliente (
    id_cliente  INT        NOT NULL AUTO_INCREMENT,
    id_usuario  INT        NOT NULL,
    nombre      CHAR(60)   NOT NULL,
    apellido    CHAR(60)   NOT NULL,
    telefono    CHAR(15)   NOT NULL,
    dni         CHAR(15)   NOT NULL,
    correo      CHAR(100)  NOT NULL,
    direccion   CHAR(150)  NOT NULL,
    eliminado   TINYINT(1) NOT NULL DEFAULT 0,
    fecha_eliminacion DATETIME NULL,
    CONSTRAINT pk_cliente          PRIMARY KEY (id_cliente),
    CONSTRAINT uq_cliente_usuario  UNIQUE      (id_usuario),
    CONSTRAINT uq_cliente_dni      UNIQUE      (dni),
    CONSTRAINT uq_cliente_correo   UNIQUE      (correo),
    CONSTRAINT fk_cliente_usuario  FOREIGN KEY (id_usuario)
        REFERENCES usuario (id_usuario) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

-- ------------------------------------------------------------
-- 10. ESTADO EXPEDIENTE  (catálogo)
-- ------------------------------------------------------------
CREATE TABLE estado_expediente (
    id_estado_expediente  INT       NOT NULL AUTO_INCREMENT,
    descripcion           CHAR(20)  NOT NULL,
    CONSTRAINT pk_estado_expediente       PRIMARY KEY (id_estado_expediente),
    CONSTRAINT uq_estado_expediente_desc  UNIQUE      (descripcion)
) ENGINE=InnoDB COMMENT='Abierto | Tramite | Suspendido | Archivado | Sentenciado';

-- ------------------------------------------------------------
-- 11. EXPEDIENTE
-- ------------------------------------------------------------
CREATE TABLE expediente (
    id_expediente         INT        NOT NULL AUTO_INCREMENT,
    id_cliente            INT        NOT NULL,
    id_area_practica      INT        NOT NULL,
    id_estado_expediente  INT        NOT NULL,
    titulo_expediente     CHAR(120)  NOT NULL,
    nro_exp_interno       CHAR(20)   NOT NULL,
    nro_radicado          CHAR(30)   NOT NULL,
    fecha_apertura        DATE       NOT NULL DEFAULT (CURRENT_DATE),
    observaciones         CHAR(255)  NOT NULL DEFAULT '',
    eliminado             TINYINT(1) NOT NULL DEFAULT 0,
    fecha_eliminacion     DATETIME   NULL,
    CONSTRAINT pk_expediente              PRIMARY KEY (id_expediente),
    CONSTRAINT uq_expediente_interno      UNIQUE      (nro_exp_interno),
    CONSTRAINT uq_expediente_radicado     UNIQUE      (nro_radicado),
    CONSTRAINT fk_exp_cliente             FOREIGN KEY (id_cliente)
        REFERENCES cliente (id_cliente) ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_exp_area                FOREIGN KEY (id_area_practica)
        REFERENCES area_practica (id_area_practica) ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_exp_estado              FOREIGN KEY (id_estado_expediente)
        REFERENCES estado_expediente (id_estado_expediente) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

-- ------------------------------------------------------------
-- 12. ABOGADO ↔ EXPEDIENTE  (N:M — varios abogados por caso)
-- ------------------------------------------------------------
CREATE TABLE abogado_expediente (
    id_abogado     INT         NOT NULL,
    id_expediente  INT         NOT NULL,
    rol_en_caso    CHAR(30)    NOT NULL DEFAULT 'Titular',
    fecha_asig     DATE        NOT NULL DEFAULT (CURRENT_DATE),
    CONSTRAINT pk_abogado_expediente  PRIMARY KEY (id_abogado, id_expediente),
    CONSTRAINT fk_ae_abogado          FOREIGN KEY (id_abogado)
        REFERENCES abogado (id_abogado)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_ae_expediente       FOREIGN KEY (id_expediente)
        REFERENCES expediente (id_expediente)
        ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB COMMENT='Abogados asignados a cada expediente';


-- ------------------------------------------------------------
-- 13. MODALIDAD CITA  (catálogo)
-- ------------------------------------------------------------
CREATE TABLE modalidad_cita (
    id_modalidad  INT       NOT NULL AUTO_INCREMENT,
    descripcion   CHAR(20)  NOT NULL,
    CONSTRAINT pk_modalidad_cita        PRIMARY KEY (id_modalidad),
    CONSTRAINT uq_modalidad_cita_desc   UNIQUE      (descripcion)
) ENGINE=InnoDB COMMENT='Presencial | Virtual';


-- ------------------------------------------------------------
-- 14. ESTADO CITA  (catálogo)
-- ------------------------------------------------------------
CREATE TABLE estado_cita (
    id_estado_cita  INT       NOT NULL AUTO_INCREMENT,
    descripcion     CHAR(20)  NOT NULL,
    CONSTRAINT pk_estado_cita        PRIMARY KEY (id_estado_cita),
    CONSTRAINT uq_estado_cita_desc   UNIQUE      (descripcion)
) ENGINE=InnoDB COMMENT='Pendiente | Confirmada | Cancelada | Realizada';


-- ------------------------------------------------------------
-- 15. CITA
-- ------------------------------------------------------------
CREATE TABLE cita (
    id_cita         INT        NOT NULL AUTO_INCREMENT,
    id_abogado      INT        NOT NULL,
    id_cliente      INT        NOT NULL,
    id_modalidad    INT        NOT NULL,
    id_estado_cita  INT        NOT NULL,
    fecha_cita      DATETIME   NOT NULL,
    descripcion     CHAR(255)  NOT NULL DEFAULT '',
    enlace_virtual  CHAR(150)  NOT NULL DEFAULT '' COMMENT 'URL si es virtual',
    CONSTRAINT pk_cita             PRIMARY KEY (id_cita),
    CONSTRAINT fk_cita_abogado     FOREIGN KEY (id_abogado)
        REFERENCES abogado (id_abogado)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_cita_cliente     FOREIGN KEY (id_cliente)
        REFERENCES cliente (id_cliente)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_cita_modalidad   FOREIGN KEY (id_modalidad)
        REFERENCES modalidad_cita (id_modalidad)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_cita_estado      FOREIGN KEY (id_estado_cita)
        REFERENCES estado_cita (id_estado_cita)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB COMMENT='Citas entre abogados y clientes';


-- ============================================================
--  FIN DEL SCHEMA
-- ============================================================