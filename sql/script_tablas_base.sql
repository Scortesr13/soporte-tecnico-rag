CREATE TABLE usuarios (
    id_usuario BIGSERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    correo VARCHAR(150) NOT NULL UNIQUE,
    telefono VARCHAR(20),
    area VARCHAR(100) NOT NULL
);

CREATE TABLE tecnicos (
    id_tecnico BIGSERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    correo VARCHAR(150) NOT NULL UNIQUE,
    especialidad VARCHAR(100) NOT NULL,
    estado_laboral VARCHAR(30) NOT NULL
);
CREATE TABLE categorias (
    id_categoria BIGSERIAL PRIMARY KEY,
    nombre_categoria VARCHAR(100) NOT NULL UNIQUE,
    descripcion TEXT
);
CREATE TABLE prioridades (
    id_prioridad BIGSERIAL PRIMARY KEY,
    nombre_prioridad VARCHAR(30) NOT NULL UNIQUE
);
CREATE TABLE estados_ticket (
    id_estado BIGSERIAL PRIMARY KEY,
    nombre_estado VARCHAR(30) NOT NULL UNIQUE
);
CREATE TABLE tickets (
    id_ticket BIGSERIAL PRIMARY KEY,
    id_usuario BIGINT NOT NULL,
    id_categoria BIGINT NOT NULL,
    id_prioridad BIGINT NOT NULL,
    id_estado BIGINT NOT NULL,
    titulo VARCHAR(150) NOT NULL,
    descripcion TEXT NOT NULL,
    fecha_creacion TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    fecha_cierre TIMESTAMP NULL,

    CONSTRAINT fk_tickets_usuario
        FOREIGN KEY (id_usuario)
        REFERENCES usuarios(id_usuario)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT fk_tickets_categoria
        FOREIGN KEY (id_categoria)
        REFERENCES categorias(id_categoria)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT fk_tickets_prioridad
        FOREIGN KEY (id_prioridad)
        REFERENCES prioridades(id_prioridad)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT fk_tickets_estado
        FOREIGN KEY (id_estado)
        REFERENCES estados_ticket(id_estado)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);


CREATE TABLE asignaciones (
    id_asignacion BIGSERIAL PRIMARY KEY,
    id_ticket BIGINT NOT NULL,
    id_tecnico BIGINT NOT NULL,
    fecha_asignacion TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_asignaciones_ticket
        FOREIGN KEY (id_ticket)
        REFERENCES tickets(id_ticket)
        ON UPDATE CASCADE
        ON DELETE CASCADE,

    CONSTRAINT fk_asignaciones_tecnico
        FOREIGN KEY (id_tecnico)
        REFERENCES tecnicos(id_tecnico)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE seguimientos (
    id_seguimiento BIGSERIAL PRIMARY KEY,
    id_ticket BIGINT NOT NULL,
    comentario TEXT NOT NULL,
    autor_tipo VARCHAR(20) NOT NULL,
    fecha_seguimiento TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_seguimientos_ticket
        FOREIGN KEY (id_ticket)
        REFERENCES tickets(id_ticket)
        ON UPDATE CASCADE
        ON DELETE CASCADE,

    CONSTRAINT chk_autor_tipo
        CHECK (autor_tipo IN ('usuario', 'tecnico', 'sistema'))
);

CREATE TABLE soluciones (
    id_solucion BIGSERIAL PRIMARY KEY,
    id_ticket BIGINT NOT NULL UNIQUE,
    descripcion_solucion TEXT NOT NULL,
    fecha_solucion TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_soluciones_ticket
        FOREIGN KEY (id_ticket)
        REFERENCES tickets(id_ticket)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE articulos_base_conocimiento (
    id_articulo BIGSERIAL PRIMARY KEY,
    id_categoria BIGINT NOT NULL,
    titulo VARCHAR(200) NOT NULL,
    contenido TEXT NOT NULL,
    fuente VARCHAR(150),
    fecha_creacion TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,


    CONSTRAINT fk_articulos_categoria
        FOREIGN KEY (id_categoria)
        REFERENCES categorias(id_categoria)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE adjuntos_ticket (
    id_adjunto BIGSERIAL PRIMARY KEY,
    id_ticket BIGINT NOT NULL,
    url_archivo TEXT NOT NULL,
    tipo_archivo VARCHAR(50) NOT NULL,
    descripcion TEXT,

    CONSTRAINT fk_adjuntos_ticket
        FOREIGN KEY (id_ticket)
        REFERENCES tickets(id_ticket)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);
