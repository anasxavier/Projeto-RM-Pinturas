CREATE DATABASE IF NOT EXISTS rm_pinturas CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE rm_pinturas;

CREATE TABLE IF NOT EXISTS clientes (
    id_cliente  INT PRIMARY KEY AUTO_INCREMENT,
    nome        VARCHAR(100),
    telefone    VARCHAR(20),
    email       VARCHAR(100),
    ip_acesso   VARCHAR(45),
    data_acesso DATETIME DEFAULT CURRENT_TIMESTAMP
) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
