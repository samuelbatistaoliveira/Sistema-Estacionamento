# Banco de Reservas

Banco PostgreSQL **exclusivo do `reservas-service`**. Nenhum outro serviço o acessa: o `movimentacao-service` consulta e conclui reservas pela API HTTP do `reservas-service`.

Tabela: `reservas`. O esquema fica em [`init.sql`](init.sql) e é aplicado na primeira subida do container (os serviços não criam tabelas sozinhos).

Regra garantida pelo próprio banco: duas reservas `PENDENTE`/`CONFIRMADA` nunca se sobrepõem na mesma vaga (`EXCLUDE USING gist`).

## Subir

```
docker compose up -d
```

Conexão padrão: `Host=localhost;Port=5433;Database=reservas_db;Username=reservas;Password=reservas`.
Em outros ambientes, sobrescreva com `ConnectionStrings__Reservas`.

Para recriar do zero (apaga os dados): `docker compose down -v`.
