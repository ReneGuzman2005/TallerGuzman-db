
-- ============================
-- -----| DATA TABLES |-----
-- ============================
-- Tablas que almacenan los datos de nuestros usuarios,
-- Estas tablas pueden ser modificadas por medio de una api o ejecutanco consultas directas.

--tabla tg_account--

--datos del usuario--
CREATE TABLE tg_account (
    id BIGSERIAL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    username VARCHAR(100) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT true,
    phone_prefix VARCHAR(5) NOT NULL,
    phone VARCHAR(20) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    deleted_at TIMESTAMP,
    id_app_role BIGINT,
    id_app_gender BIGINT,
    FOREIGN KEY (id_app_role) REFERENCES app_role (id),
    FOREIGN KEY (id_app_gender) REFERENCES app_gender (id)
);

--Token de acceso--
CREATE TABLE tg_access_token (
    id BIGSERIAL PRIMARY KEY,
    access_token TEXT NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    expires_at TIMESTAMP NOT NULL,
    deleted_at TIMESTAMP,
    id_tg_account BIGINT NOT NULL,
    FOREIGN KEY (id_tg_account) REFERENCES tg_account(id)
);
--tabla tg_employment--
--datos del empleado--
CREATE TABLE tg_employment (
    id BIGSERIAL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_prefix VARCHAR(5) NOT NULL,
    phone VARCHAR(20) NOT NULL,
    standard_daily_hours NUMERIC(4,2),
    is_verified BOOLEAN NOT NULL DEFAULT false,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    deleted_at TIMESTAMP,
    id_tg_account BIGINT,
    FOREIGN KEY (id_tg_account) REFERENCES tg_account(id)
);
CREATE TABLE tg_employment_salary (
    id BIGSERIAL PRIMARY KEY,
    salary_month NUMERIC(10,2) NOT NULL,
    salary_hours NUMERIC(8,2) NOT NULL,
    salary_extra_hours NUMERIC(8,2) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    deleted_at TIMESTAMP,
    start_date DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date DATE,
    id_tg_employment BIGINT NOT NULL,
    FOREIGN KEY (id_tg_employment) REFERENCES tg_employment(id)
);

CREATE TABLE tg_work_hours (
    id BIGSERIAL PRIMARY KEY,
    work_date DATE NOT NULL,
    start_time TIME ,
    end_time TIME ,
    total_hours NUMERIC(5,2) ,
    extra_hours NUMERIC(5,2) DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    deleted_at TIMESTAMP,
    id_tg_employment BIGINT,
    CONSTRAINT uq_work_hours_employment_date UNIQUE (id_tg_employment, work_date),
    FOREIGN KEY (id_tg_employment) REFERENCES tg_employment(id)
);

CREATE TABLE salary_pay (
    id BIGSERIAL PRIMARY KEY,
    amountTotal NUMERIC(10,2),
    description TEXT,
    amount NUMERIC(10,2),
    credit_date DATE NOT NULL,
    salary_pay_date DATE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    deleted_at TIMESTAMP,
    id_tg_employment BIGINT,
    FOREIGN KEY (id_tg_employment) REFERENCES tg_employment(id)
);

CREATE TABLE tg_vehicle_information (
    id BIGSERIAL PRIMARY KEY,
    plates VARCHAR(100) NOT NULL UNIQUE,
    owner VARCHAR(100) NOT NULL,
    description TEXT,
    entry_date DATE  ,
    closure_date DATE DEFAULT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    deleted_at TIMESTAMP
);
--status--
--1: realizando
--2: completada
--3: cancelada
CREATE TABLE tg_work_orders (
    id BIGSERIAL PRIMARY KEY,
    status INT DEFAULT 1,
    closure_date TIMESTAMP,
    serial_number TEXT UNIQUE, -- Aquí va el número tipo "ORD-2025-00001"
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    deleted_at TIMESTAMP,
    id_tg_employment BIGINT,
    id_tg_vehicle_information BIGINT,
    FOREIGN KEY (id_tg_employment) REFERENCES tg_employment(id),
    FOREIGN KEY (id_tg_vehicle_information) REFERENCES tg_vehicle_information(id)
);
CREATE TABLE tg_work_order_descriptions (
    id BIGSERIAL PRIMARY KEY,
    description TEXT NOT NULL,
    amount REAL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    deleted_at TIMESTAMP,
    id_tg_work_order BIGINT NOT NULL,
    FOREIGN KEY (id_tg_work_order) REFERENCES tg_work_orders(id)
);
--status--
--1: entregado
--2: no entregado
--payment_status--
--1: Pagado
--2: espera
--3: morosos
CREATE TABLE tg_order_document (
    id BIGSERIAL PRIMARY KEY,
    document TEXT, --nombreId que me dara al insertar el pdf en Cloudinary
    status INT NOT NULL DEFAULT 2,
    payment_status INT DEFAULT 2,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    deleted_at TIMESTAMP,
    id_tg_work_order BIGINT NOT NULL,
    FOREIGN KEY (id_tg_work_order) REFERENCES tg_work_orders(id)
);
