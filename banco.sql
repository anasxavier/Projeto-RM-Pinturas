-- ===== Opção A: banco novo =====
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

-- ===== Opção B: você já criou a tabela "clientes" =====
-- (rode só estas linhas, sem rodar o CREATE acima)
-- ALTER TABLE clientes
--     MODIFY nome  VARCHAR(100),
--     MODIFY email VARCHAR(100),
--     ADD COLUMN ip_acesso   VARCHAR(45),
--     ADD COLUMN data_acesso DATETIME DEFAULT CURRENT_TIMESTAMP;
-- ALTER TABLE clientes CONVERT TO CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;

-- ===== Consultas de controle de acessos =====
-- SELECT COUNT(*) AS total_acessos FROM clientes;
-- SELECT COUNT(DISTINCT email) AS pessoas_diferentes FROM clientes;
-- SELECT DATE(data_acesso) AS dia, COUNT(*) AS acessos FROM clientes GROUP BY dia ORDER BY dia DESC;
