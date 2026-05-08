-- ============================================================================
-- Script SQL para crear esquema de base de datos - Integracion Proyectos
-- PostgreSQL / Supabase
-- ============================================================================

-- Tabla: usuarios
-- Descripción: Almacena los datos de los usuarios del sistema
CREATE TABLE usuarios (
    id BIGSERIAL PRIMARY KEY,
    nombre VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    rol VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Índice para búsquedas rápidas por email
CREATE INDEX idx_usuarios_email ON usuarios(email);

-- ============================================================================

-- Tabla: tecnologias
-- Descripción: Almacena las tecnologías disponibles en la plataforma
CREATE TABLE tecnologias (
    id BIGSERIAL PRIMARY KEY,
    nombre VARCHAR(255) NOT NULL,
    color VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ============================================================================

-- Tabla: proyectos
-- Descripción: Almacena los proyectos creados en el sistema
CREATE TABLE proyectos (
    id BIGSERIAL PRIMARY KEY,
    titulo VARCHAR(255) NOT NULL,
    descripcion TEXT,
    estado VARCHAR(100),
    duracion VARCHAR(100),
    url_imagen VARCHAR(500),
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    autor_id BIGINT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_proyectos_autor FOREIGN KEY (autor_id) REFERENCES usuarios(id) ON DELETE CASCADE
);

-- Índices para proyectos
CREATE INDEX idx_proyectos_autor_id ON proyectos(autor_id);
CREATE INDEX idx_proyectos_estado ON proyectos(estado);

-- ============================================================================

-- Tabla: miembros_proyecto
-- Descripción: Relación muchos-a-muchos entre usuarios y proyectos (membresías)
CREATE TABLE miembros_proyecto (
    id BIGSERIAL PRIMARY KEY,
    proyecto_id BIGINT NOT NULL,
    usuario_id BIGINT NOT NULL,
    rol VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_miembros_proyecto_proyecto FOREIGN KEY (proyecto_id) REFERENCES proyectos(id) ON DELETE CASCADE,
    CONSTRAINT fk_miembros_proyecto_usuario FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE CASCADE,
    CONSTRAINT uk_miembros_proyecto UNIQUE(proyecto_id, usuario_id)
);

-- Índices para miembros_proyecto
CREATE INDEX idx_miembros_proyecto_proyecto_id ON miembros_proyecto(proyecto_id);
CREATE INDEX idx_miembros_proyecto_usuario_id ON miembros_proyecto(usuario_id);

-- ============================================================================

-- Tabla: proyectos_tecnologia
-- Descripción: Relación muchos-a-muchos entre proyectos y tecnologías
CREATE TABLE proyectos_tecnologia (
    id BIGSERIAL PRIMARY KEY,
    proyecto_id BIGINT NOT NULL,
    tecnologia_id BIGINT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_proyectos_tecnologia_proyecto FOREIGN KEY (proyecto_id) REFERENCES proyectos(id) ON DELETE CASCADE,
    CONSTRAINT fk_proyectos_tecnologia_tecnologia FOREIGN KEY (tecnologia_id) REFERENCES tecnologias(id) ON DELETE CASCADE,
    CONSTRAINT uk_proyectos_tecnologia UNIQUE(proyecto_id, tecnologia_id)
);

-- Índices para proyectos_tecnologia
CREATE INDEX idx_proyectos_tecnologia_proyecto_id ON proyectos_tecnologia(proyecto_id);
CREATE INDEX idx_proyectos_tecnologia_tecnologia_id ON proyectos_tecnologia(tecnologia_id);

-- ============================================================================
-- Fin del script
-- ============================================================================
