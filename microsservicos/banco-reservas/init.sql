-- Banco de Reservas: pertence EXCLUSIVAMENTE ao reservas-service.
-- Nenhum outro serviço acessa estas tabelas; o movimentacao-service consulta/conclui reservas pela API HTTP.

CREATE EXTENSION IF NOT EXISTS btree_gist;

CREATE TABLE IF NOT EXISTS reservas (
    id             SERIAL PRIMARY KEY,
    cliente_id     BIGINT        NOT NULL,          -- id no serviço de Cadastro
    veiculo_id     BIGINT        NOT NULL,          -- id no serviço de Cadastro
    vaga_id        BIGINT        NOT NULL,          -- id no serviço de Vagas
    tipo_veiculo   VARCHAR(10)   NOT NULL CHECK (tipo_veiculo IN ('CARRO', 'MOTO')),
    data_reserva   TIMESTAMPTZ   NOT NULL,
    data_inicio    TIMESTAMPTZ   NOT NULL,
    data_fim       TIMESTAMPTZ   NOT NULL,
    valor          NUMERIC(10,2) NOT NULL CHECK (valor >= 0),
    status         VARCHAR(12)   NOT NULL CHECK (status IN ('PENDENTE', 'CONFIRMADA', 'CANCELADA', 'CONCLUIDA')),
    pagamento_id   VARCHAR(64),
    CHECK (data_fim > data_inicio),
    -- duas reservas ativas nunca se sobrepõem na mesma vaga (protege contra corrida entre requisições)
    CONSTRAINT ex_reserva_vaga_periodo EXCLUDE USING gist (
        vaga_id WITH =,
        tstzrange(data_inicio, data_fim) WITH &&
    ) WHERE (status IN ('PENDENTE', 'CONFIRMADA'))
);

CREATE INDEX IF NOT EXISTS ix_reservas_veiculo_status ON reservas (veiculo_id, status);
