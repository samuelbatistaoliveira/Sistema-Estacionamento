USE estacionamento_pagamentos;

ALTER TABLE pagamentos
    DROP INDEX movimentacao_id,
    CHANGE COLUMN movimentacao_id referencia_id INT NOT NULL,
    CHANGE COLUMN forma_pagamento metodo VARCHAR(30) NOT NULL,
    ADD COLUMN origem VARCHAR(20) NOT NULL
        DEFAULT 'MOVIMENTACAO' AFTER id,
    ADD CONSTRAINT uk_origem_referencia
        UNIQUE (origem, referencia_id);

UPDATE pagamentos
SET metodo = UPPER(metodo);

UPDATE pagamentos
SET status = 'APROVADO'
WHERE status = 'pago';