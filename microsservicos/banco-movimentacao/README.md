# Banco de Movimentação

Banco PostgreSQL **exclusivo do `movimentacao-service`**.

Tabela: `movimentacoes`. O esquema fica em [`init.sql`](init.sql) e é aplicado na primeira subida do container. `reserva_id` é só uma referência lógica a uma reserva do `reservas-service` (outro banco, portanto sem chave estrangeira).

Regra garantida pelo próprio banco: um veículo só tem uma movimentação `ABERTA` por vez (índice único parcial).

## Subir

```
docker compose up -d
```

Conexão padrão: `Host=localhost;Port=5434;Database=movimentacao_db;Username=movimentacao;Password=movimentacao`.
Em outros ambientes, sobrescreva com `ConnectionStrings__Movimentacao`.

Para recriar do zero (apaga os dados): `docker compose down -v`.
