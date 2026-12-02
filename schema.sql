CREATE TABLE users (
    id            INTEGER PRIMARY KEY,
    full_name     VARCHAR(100) NOT NULL,
    email         VARCHAR(100) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL
);

CREATE TABLE drugs (
    id                INTEGER PRIMARY KEY,
    name              VARCHAR(100) NOT NULL,
    active_substance  VARCHAR(100) NOT NULL,
    category          VARCHAR(50)  NOT NULL
);

CREATE TABLE user_drugs (
    id          INTEGER PRIMARY KEY,
    user_id     INTEGER NOT NULL REFERENCES users(id),
    drug_id     INTEGER NOT NULL REFERENCES drugs(id),
    dose        VARCHAR(50) NOT NULL,
    start_date  DATE NOT NULL
);

CREATE TABLE interactions (
    id           INTEGER PRIMARY KEY,
    drug_a_id    INTEGER NOT NULL REFERENCES drugs(id),
    drug_b_id    INTEGER NOT NULL REFERENCES drugs(id),
    description  VARCHAR(255) NOT NULL
);

CREATE TABLE checks (
    id          INTEGER PRIMARY KEY,
    user_id     INTEGER NOT NULL REFERENCES users(id),
    checked_at  DATE NOT NULL,
    status      VARCHAR(10) NOT NULL
                CHECK (status IN ('safe', 'warning', 'danger'))
);
