-- ============================
-- -----| CATALOG TABLES |-----
-- ============================
-- Tablas con valores por defecto del sistema,
-- son parte del funcionamiento del sistema y en el mayor de los casos necesitan mantener su valor constante.


CREATE TABLE app_role (
    id BIGSERIAL,
    role_name VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    deleted_at TIMESTAMP,
    PRIMARY KEY (id)
);
INSERT INTO app_role (role_name) VALUES
('admin'),
('empleado');

CREATE TABLE app_gender (
    id BIGSERIAL,
    gender_name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    deleted_at TIMESTAMP,
    PRIMARY KEY (id)
);
INSERT INTO app_gender (gender_name) VALUES
('masculino'),
('femenino'),
('trailer'),
('Freightliner'),
('otro'),
('mecanico');

CREATE TABLE app_spare_parts (
    id BIGSERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);