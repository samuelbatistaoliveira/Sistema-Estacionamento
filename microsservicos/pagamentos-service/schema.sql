CREATE DATABASE IF NOT EXISTS estacionamento_pagamentos
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE estacionamento_pagamentos;

CREATE TABLE IF NOT EXISTS pagamentos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    origem VARCHAR(20) NOT NULL DEFAULT 'MOVIMENTACAO',
    referencia_id INT NOT NULL,
    valor DECIMAL(10,2) NOT NULL CHECK (valor > 0),
    metodo VARCHAR(30) NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'pendente',
    data_pagamento DATETIME DEFAULT NULL,

    CONSTRAINT uk_origem_referencia
        UNIQUE (origem, referencia_id)
);