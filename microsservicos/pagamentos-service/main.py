from decimal import Decimal
from datetime import timezone

from fastapi import FastAPI, HTTPException
from pydantic import BaseModel, Field
from sqlalchemy import text
from sqlalchemy.exc import IntegrityError
from database import engine
from fastapi.middleware.cors import CORSMiddleware

app = FastAPI(title="Microsserviço de Pagamentos")

app.add_middleware(
    CORSMiddleware,
    allow_origins=[
        "http://localhost:5500",
        "http://127.0.0.1:5500"
    ],
    allow_credentials=False,
    allow_methods=["*"],
    allow_headers=["*"],
)

class CriarPagamento(BaseModel):
    origem: str
    referencia_id: int = Field(gt=0)
    valor: Decimal = Field(
        gt=0,
        max_digits=10,
        decimal_places=2
    )
    metodo: str

def formatar_pagamento(pagamento):
    dados = dict(pagamento)

    if dados.get("data_pagamento") is not None:
        dados["data_pagamento"] = dados["data_pagamento"].replace(
            tzinfo=timezone.utc
        )

    return dados

@app.get("/")
def inicio():
    return {
        "mensagem": "Microsserviço de Pagamentos funcionando!"
    }


@app.get("/pagamentos")
def listar_pagamentos():
    with engine.connect() as connection:
        resultado = connection.execute(
            text("SELECT * FROM pagamentos")
        ).mappings().all()

        return [formatar_pagamento(pagamento) for pagamento in resultado]


@app.get("/pagamentos/{id}")
def consultar_pagamento(id: int):
    with engine.connect() as connection:
        resultado = connection.execute(
            text("SELECT * FROM pagamentos WHERE id = :id"),
            {"id": id}
        ).mappings().first()

        if resultado is None:
            raise HTTPException(
                status_code=404,
                detail="Pagamento não encontrado"
            )

        return formatar_pagamento(resultado)


@app.post("/pagamentos", status_code=201)
def criar_pagamento(dados: CriarPagamento):
    origem = dados.origem.strip().upper()
    metodo = dados.metodo.strip().upper()

    if origem not in ["MOVIMENTACAO", "RESERVA"]:
        raise HTTPException(
            status_code=400,
            detail="Origem do pagamento inválida"
        )

    if metodo not in ["PIX", "CARTAO", "DINHEIRO"]:
        raise HTTPException(
            status_code=400,
            detail="Método de pagamento inválido"
        )

    try:
        with engine.begin() as connection:
            resultado = connection.execute(
                text("""
                    INSERT INTO pagamentos (
                        origem,
                        referencia_id,
                        valor,
                        metodo,
                        status,
                        data_pagamento
                    )
                    VALUES (
                        :origem,
                        :referencia_id,
                        :valor,
                        :metodo,
                        'APROVADO',
                        UTC_TIMESTAMP()
                    )
                """),
                {
                    "origem": origem,
                    "referencia_id": dados.referencia_id,
                    "valor": dados.valor,
                    "metodo": metodo
                }
            )

            pagamento_id = resultado.lastrowid

    except IntegrityError as erro:
        if erro.orig.args[0] == 1062:
            raise HTTPException(
                status_code=409,
                detail="Já existe um pagamento para essa referência"
            )
        raise

    return {
        "id": str(pagamento_id),
        "origem": origem,
        "referencia_id": dados.referencia_id,
        "valor": float(dados.valor),
        "metodo": metodo,
        "status": "APROVADO"
    }