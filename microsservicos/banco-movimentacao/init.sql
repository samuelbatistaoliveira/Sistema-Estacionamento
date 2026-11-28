-- Banco de Movimentação: pertence EXCLUSIVAMENTE ao movimentacao-service.
-- reserva_id é só uma referência lógica a uma reserva do reservas-service (outro banco, sem FK).

CREATE TABLE IF NOT EXISTS movimentacoes (
    id                 SERIAL PRIMARY KEY,
    veiculo_id         BIGINT        NOT NULL,
    placa              VARCHAR(10)   NOT NULL,
    tipo_veiculo       VARCHAR(10)   NOT NULL CHECK (tipo_veiculo IN ('CARRO', 'MOTO')),
    vaga_id            BIGINT        NOT NULL,
    reserva_id         INT,
    data_hora_entrada  TIMESTAMPTZ   NOT NULL,
    data_hora_saida    TIMESTAMPTZ,
    minutos_cobrados   INT,
    valor              NUMERIC(10,2) CHECK (valor >= 0),
    pagamento_id       VARCHAR(64),
    status             VARCHAR(10)   NOT NULL CHECK (status IN ('ABERTA', 'FINALIZADA'))
);

-- um veículo só pode ter uma movimentação aberta por vez
CREATE UNIQUE INDEX IF NOT EXISTS ux_movimentacao_veiculo_aberta
    ON movimentacoes (veiculo_id) WHERE status = 'ABERTA';
CREATE INDEX IF NOT EXISTS ix_movimentacoes_placa_status ON movimentacoes (placa, status);
