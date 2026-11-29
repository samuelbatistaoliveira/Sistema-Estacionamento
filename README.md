# Sistema de Estacionamento

> Projeto acadêmico da disciplina de **Projeto de Arquitetura de Sistemas** — Ciência da Computação, UNIFOR.

## Acesso ao Sistema na Nuvem

**[Acessar o Sistema de Estacionamento](https://sistema-estacionamento.chilecentral.cloudapp.azure.com/)**

A aplicação está hospedada no Microsoft Azure e possui acesso público via HTTPS, sem exigência de usuário e senha. A disponibilidade depende de a máquina virtual estar em execução. Utilize exclusivamente dados fictícios.

## Sobre o Projeto

O Sistema de Estacionamento tem como objetivo gerenciar clientes, veículos, vagas, reservas, movimentações e pagamentos de um estacionamento.

Inicialmente desenvolvido utilizando uma arquitetura monolítica em Java, o projeto evoluiu para uma arquitetura de microsserviços, distribuindo as responsabilidades entre seis serviços independentes, desenvolvidos em três linguagens de programação.

A comunicação entre os serviços ocorre por meio de APIs REST, e cada microsserviço possui seu próprio banco de dados, proporcionando maior independência, modularidade e facilidade de manutenção.

## Arquitetura de Microsserviços

O sistema é composto por seis microsserviços integrados a uma interface web.

| Microsserviço | Responsabilidade | Tecnologia | Banco de Dados | Porta |
|---|---|---|---|---|
| Clientes e Veículos | Cadastro e consulta de clientes e veículos | Java / Spring Boot | MySQL | 8081 |
| Vagas | Gerenciamento, ocupação e liberação de vagas | Java / Spring Boot | MySQL | 8082 |
| Tarifação | Consulta e cálculo de tarifas | Python / FastAPI | MySQL | 8000 |
| Pagamentos | Processamento simulado e registro de pagamentos | Python / FastAPI | MySQL | 8001 |
| Reservas | Criação, confirmação e cancelamento de reservas | C# / ASP.NET Core | PostgreSQL | 8083 |
| Movimentação | Controle de entrada e saída de veículos | C# / ASP.NET Core | PostgreSQL | 8084 |

### Diagrama de Arquitetura

![Diagrama de Arquitetura de Microsserviços](docs/DIAGRAMA-ARQUITETURA-MICROSSERVICOS.png)

## Tecnologias Utilizadas

### Backend

- Java 21
- Spring Boot
- Spring Data JPA
- Python 3.13
- FastAPI
- SQLAlchemy
- Uvicorn
- C#
- .NET 10
- ASP.NET Core
- Entity Framework Core

### Frontend

- HTML5
- CSS3
- JavaScript
- Fetch API
- Nginx (servidor web e proxy reverso no Docker)

### Banco de Dados

- MySQL
- PostgreSQL

### Ferramentas

- Git e GitHub
- Docker e Docker Compose
- Visual Studio Code
- IntelliJ IDEA
- MySQL Workbench
- Swagger

## Funcionalidades

- Cadastro e atualização de clientes.
- Cadastro e consulta de veículos.
- Cadastro e gerenciamento de vagas.
- Consulta de vagas disponíveis.
- Cálculo de tarifas conforme o tipo de veículo e o tempo de permanência.
- Registro de pagamentos via PIX, cartão e dinheiro.
- Criação, confirmação e cancelamento de reservas.
- Registro de entrada e saída de veículos.
- Ocupação e liberação automática de vagas.
- Identificação de reservas vinculadas aos veículos.
- Cobrança de tempo excedente ao período reservado.
- Consulta de pagamentos e histórico de movimentações.
- Interface web integrada aos seis microsserviços.

## Estrutura do Projeto

```text
Sistema-Estacionamento/
├── docs/
├── frontend/
│   ├── index.html
│   ├── Dockerfile
│   ├── .dockerignore
│   └── nginx.conf
├── microsservicos/
│   ├── clientes-veiculos-service/
│   ├── vagas-service/
│   ├── tarifacao-service/
│   ├── pagamentos-service/
│   ├── reservas-service/
│   ├── movimentacao-service/
│   ├── banco-reservas/
│   └── banco-movimentacao/
├── .env.example
├── docker-compose.yml
├── .gitignore
└── README.md
```

## Bancos de Dados

Cada microsserviço possui seu próprio banco de dados, seguindo o padrão Database per Service.

| Microsserviço | Banco de Dados | SGBD |
|---|---|---|
| Clientes e Veículos | clientes_db | MySQL |
| Vagas | vagas_db | MySQL |
| Tarifação | estacionamento_tarifacao | MySQL |
| Pagamentos | estacionamento_pagamentos | MySQL |
| Reservas | reservas_db | PostgreSQL |
| Movimentação | movimentacao_db | PostgreSQL |

A comunicação entre os microsserviços ocorre por meio de requisições HTTP, sem acesso direto às tabelas pertencentes aos demais serviços.

## Endpoints das APIs

### Clientes e Veículos

| Método | Endpoint | Descrição |
|---|---|---|
| GET | /clientes | Lista os clientes |
| GET | /clientes/{id} | Consulta um cliente |
| POST | /clientes | Cadastra um cliente |
| PUT | /clientes/{id} | Atualiza um cliente |
| GET | /clientes/{id}/veiculos | Lista os veículos de um cliente |
| POST | /veiculos | Cadastra um veículo |
| GET | /veiculos/{id} | Consulta um veículo |
| GET | /veiculos/placa/{placa} | Consulta um veículo pela placa |

### Vagas

| Método | Endpoint | Descrição |
|---|---|---|
| GET | /vagas | Lista as vagas |
| GET | /vagas/{id} | Consulta uma vaga |
| GET | /vagas/disponiveis | Lista as vagas disponíveis |
| POST | /vagas | Cadastra uma vaga |
| PUT | /vagas/{id}/ocupar | Ocupa uma vaga |
| PUT | /vagas/{id}/liberar | Libera uma vaga |

### Tarifação

| Método | Endpoint | Descrição |
|---|---|---|
| GET | / | Verifica o funcionamento do serviço |
| GET | /tarifas | Consulta as tarifas cadastradas |
| POST | /tarifas/calcular | Calcula o valor da permanência |

### Pagamentos

| Método | Endpoint | Descrição |
|---|---|---|
| GET | / | Verifica o funcionamento do serviço |
| GET | /pagamentos | Lista os pagamentos |
| GET | /pagamentos/{id} | Consulta um pagamento |
| POST | /pagamentos | Processa e registra um pagamento simulado |

### Reservas

| Método | Endpoint | Descrição |
|---|---|---|
| GET | /reservas | Lista as reservas |
| GET | /reservas/{id} | Consulta uma reserva |
| GET | /reservas/vigentes | Lista as reservas vigentes |
| POST | /reservas | Cria uma reserva |
| PUT | /reservas/{id}/confirmar | Confirma uma reserva mediante pagamento |
| PUT | /reservas/{id}/cancelar | Cancela uma reserva |
| PUT | /reservas/{id}/concluir | Conclui uma reserva |

### Movimentação

| Método | Endpoint | Descrição |
|---|---|---|
| GET | /movimentacoes | Lista as movimentações |
| GET | /movimentacoes/{id} | Consulta uma movimentação |
| POST | /movimentacoes/entrada | Registra a entrada de um veículo |
| POST | /movimentacoes/saida | Registra a saída de um veículo |

## Comunicação entre Microsserviços

Os microsserviços comunicam-se por meio de APIs REST utilizando HTTP e JSON.

O fluxo de estacionamento envolve:

1. Consulta do veículo cadastrado.
2. Verificação de reservas vinculadas ao veículo.
3. Identificação e ocupação de uma vaga disponível.
4. Registro da entrada do veículo.
5. Registro da saída e cálculo do tempo de permanência.
6. Cálculo da tarifa, quando aplicável.
7. Processamento simulado do pagamento.
8. Finalização da movimentação e liberação da vaga.

O fluxo de reservas também utiliza os serviços de Clientes e Veículos, Vagas, Tarifação e Pagamentos para validar os dados, calcular o valor e confirmar a reserva.

## Princípios Arquiteturais

- **Separação de responsabilidades:** cada microsserviço é responsável por um domínio específico.
- **Baixo acoplamento:** comunicação entre serviços por meio de contratos HTTP.
- **Alta coesão:** funcionalidades relacionadas são agrupadas no mesmo serviço.
- **Database per Service:** cada microsserviço possui seu próprio banco de dados.
- **Heterogeneidade tecnológica:** utilização de diferentes linguagens e tecnologias em uma mesma arquitetura.
- **Modularidade:** organização dos serviços em componentes independentes.

## Como Executar com Docker Compose (recomendado)

### Pré-requisitos

- Git
- Docker com Docker Compose v2 (Docker Desktop no Windows, ou Docker Engine com o plugin Compose no Linux).
- Espaço em disco e memória suficientes para as imagens e os 13 containers.

Não é necessário instalar Java, Python, .NET ou os bancos de dados diretamente no computador para esta modalidade.

### 1. Clonar o repositório

```bash
git clone https://github.com/samuelbatistaoliveira/Sistema-Estacionamento.git
cd Sistema-Estacionamento
```

### 2. Configurar as credenciais

Na raiz do projeto, crie o arquivo `.env` a partir de `.env.example`. Execute apenas se ainda não existir um `.env`.

Windows (PowerShell):

```powershell
Copy-Item .env.example .env
```

Linux:

```bash
cp .env.example .env
```

Substitua os dez valores `ALTERAR` por senhas fortes, aleatórias e distintas. Recomenda-se utilizar senhas hexadecimais de 48 caracteres para evitar problemas de interpretação nos arquivos de configuração.

| Variáveis | Finalidade |
|---|---|
| `MYSQL_TARIFACAO_ROOT_PASSWORD`, `MYSQL_TARIFACAO_PASSWORD` | Banco de Tarifação |
| `MYSQL_PAGAMENTOS_ROOT_PASSWORD`, `MYSQL_PAGAMENTOS_PASSWORD` | Banco de Pagamentos |
| `MYSQL_CLIENTES_ROOT_PASSWORD`, `MYSQL_CLIENTES_PASSWORD` | Banco de Clientes e Veículos |
| `MYSQL_VAGAS_ROOT_PASSWORD`, `MYSQL_VAGAS_PASSWORD` | Banco de Vagas |
| `POSTGRES_RESERVAS_PASSWORD` | Banco de Reservas |
| `POSTGRES_MOVIMENTACAO_PASSWORD` | Banco de Movimentação |

Nunca envie o `.env` ou suas cópias ao GitHub. Em bancos já inicializados, alterar o `.env` não altera automaticamente as senhas armazenadas no banco: a rotação deve ser realizada também no SGBD.

### 3. Construir e iniciar o sistema

```bash
docker compose config --quiet
docker compose up -d --build
docker compose ps
```

O ambiente contém 13 containers: seis microsserviços, quatro bancos MySQL, dois bancos PostgreSQL e um frontend Nginx. Aguarde os seis bancos apresentarem `healthy` e os demais containers estarem em execução.

### 4. Acessar o sistema

Abra http://localhost:8090 no navegador. Clique em **Testar conexão** e confira os seis indicadores de disponibilidade.

O Nginx encaminha as requisições às APIs pela rede interna do Docker, utilizando os prefixos abaixo. Os endpoints descritos anteriormente são relativos ao respectivo prefixo.

| Microsserviço | Prefixo HTTP |
|---|---|
| Clientes e Veículos | `/api/clientes/` |
| Vagas | `/api/vagas/` |
| Tarifação | `/api/tarifacao/` |
| Pagamentos | `/api/pagamentos/` |
| Reservas | `/api/reservas/` |
| Movimentação | `/api/movimentacao/` |

Somente o frontend é publicado no host, em `127.0.0.1:8090`. As portas dos bancos e microsserviços permanecem internas à rede Docker. No ambiente Azure, um Nginx adicional no host disponibiliza o frontend por HTTPS com controle de acesso.

### 5. Gerenciar o ambiente

| Comando | Finalidade |
|---|---|
| `docker compose ps` | Consultar o estado dos containers |
| `docker compose logs --tail=100` | Consultar logs recentes |
| `docker compose stop` | Parar os containers |
| `docker compose start` | Iniciar os containers existentes |
| `docker compose up -d --build` | Reconstruir e atualizar o ambiente |
| `docker compose down` | Remover containers e rede, preservando volumes nomeados |

### Persistência dos dados

Cada banco possui um volume nomeado independente: `dados-clientes`, `dados-vagas`, `dados-tarifacao`, `dados-pagamentos`, `dados-reservas` e `dados-movimentacao`.

Os scripts de inicialização dos bancos são executados na primeira inicialização de volumes vazios. Os serviços Java gerenciam suas tabelas por meio do Hibernate. Os healthchecks MySQL utilizam os usuários de aplicação; os PostgreSQL utilizam `pg_isready` para verificar disponibilidade.

**Atenção:** não utilize `docker compose down -v` caso deseje preservar os dados. Esse comando remove os volumes do projeto. Volumes persistentes não substituem backups.

## Como Executar Manualmente (alternativa para desenvolvimento)

### Pré-requisitos

- Git
- Java JDK 21
- Python 3.13
- .NET SDK 10
- MySQL
- Docker
- Docker Compose

### 1. Clonar o repositório

```bash
git clone https://github.com/samuelbatistaoliveira/Sistema-Estacionamento.git
cd Sistema-Estacionamento
```

### 2. Configurar os bancos MySQL

Crie os seguintes bancos de dados:

```sql
CREATE DATABASE IF NOT EXISTS clientes_db;
CREATE DATABASE IF NOT EXISTS vagas_db;
CREATE DATABASE IF NOT EXISTS estacionamento_tarifacao;
CREATE DATABASE IF NOT EXISTS estacionamento_pagamentos;
```

Configure usuários e permissões independentes para cada banco.

Execute os arquivos `schema.sql` dos microsserviços de Tarifação e Pagamentos para criar suas tabelas.

As credenciais devem ser configuradas localmente, sem serem enviadas ao repositório.

### 3. Configurar os bancos PostgreSQL

Na raiz do projeto, execute:

```bash
docker compose -f microsservicos/banco-reservas/docker-compose.yml up -d
docker compose -f microsservicos/banco-movimentacao/docker-compose.yml up -d
```

### 4. Executar o microsserviço de Tarifação

```bash
cd microsservicos/tarifacao-service
pip install -r requirements.txt
```

Crie o arquivo `.env` com base no `.env.example` e configure as credenciais do banco.

```bash
python -m uvicorn main:app --port 8000
```

Documentação da API:

http://localhost:8000/docs

### 5. Executar o microsserviço de Pagamentos

Em outro terminal, a partir da raiz:

```bash
cd microsservicos/pagamentos-service
pip install -r requirements.txt
```

Crie o arquivo `.env` com base no `.env.example` e configure as credenciais do banco.

```bash
python -m uvicorn main:app --port 8001
```

Documentação da API:

http://localhost:8001/docs

### 6. Executar o microsserviço de Clientes e Veículos

Em outro terminal, a partir da raiz:

```bash
cd microsservicos/clientes-veiculos-service
```

Configure as variáveis de ambiente `DB_URL`, `DB_USER` e `DB_PASSWORD`.

No Windows:

```powershell
.\mvnw.cmd spring-boot:run
```

No Linux:

```bash
./mvnw spring-boot:run
```

Endereço: http://localhost:8081

### 7. Executar o microsserviço de Vagas

Em outro terminal, a partir da raiz:

```bash
cd microsservicos/vagas-service
```

Configure as variáveis de ambiente `DB_URL`, `DB_USER`, `DB_PASSWORD` e `CLIENTES_URL`.

No Windows:

```powershell
.\mvnw.cmd spring-boot:run
```

No Linux:

```bash
./mvnw spring-boot:run
```

Endereço: http://localhost:8082

### 8. Executar o microsserviço de Reservas

Em outro terminal, a partir da raiz:

```bash
dotnet run --project microsservicos/reservas-service/src/ReservasService/ReservasService.csproj
```

Endereço: http://localhost:8083

### 9. Executar o microsserviço de Movimentação

Em outro terminal, a partir da raiz:

```bash
dotnet run --project microsservicos/movimentacao-service/src/MovimentacaoService/MovimentacaoService.csproj
```

Endereço: http://localhost:8084

### 10. Executar o Frontend

Na raiz do projeto, execute:

```bash
python -m http.server 5500 --bind localhost --directory frontend
```

Acesse:

http://localhost:5500

Para o funcionamento completo do sistema, os seis microsserviços e seus respectivos bancos de dados devem estar em execução.

## Deploy na Nuvem — Microsoft Azure

O deploy foi realizado em 29/11/2026 utilizando uma máquina virtual Azure for Students.

| Componente | Configuração |
|---|---|
| Provedor | Microsoft Azure |
| Região | Chile Central |
| Máquina virtual | Standard_B2as_v2 — 2 vCPUs, 8 GiB de RAM |
| Sistema operacional | Ubuntu Server 24.04 LTS |
| Orquestração | Docker Compose — 13 containers |
| Proxy reverso | Nginx no host e Nginx no container frontend |
| Certificado TLS | Let's Encrypt, emitido com Certbot |
| Controle de acesso | Público via HTTPS, sem autenticação |
| Persistência | Seis volumes independentes para os bancos de dados |

### Arquitetura de implantação

```mermaid
flowchart TD
    U[Navegador] -->|HTTPS 443| N[Nginx na VM Azure]
    N -->|127.0.0.1:8090| F[Frontend Nginx no Docker]
    F --> C[Clientes e Veículos]
    F --> V[Vagas]
    F --> T[Tarifação]
    F --> P[Pagamentos]
    F --> R[Reservas]
    F --> M[Movimentação]
    C --> BC[(MySQL Clientes)]
    V --> BV[(MySQL Vagas)]
    T --> BT[(MySQL Tarifação)]
    P --> BP[(MySQL Pagamentos)]
    R --> BR[(PostgreSQL Reservas)]
    M --> BM[(PostgreSQL Movimentação)]
```

O diagrama acima representa a implantação e o acesso externo. A comunicação entre os microsserviços está detalhada no diagrama de arquitetura apresentado anteriormente.

### Segurança e acesso

- Porta 80: redirecionamento para HTTPS e validação do certificado pelo Let's Encrypt.
- Porta 443: acesso público via HTTPS, sem usuário e senha.
- Porta 22: administração remota por SSH.
- Portas dos bancos e microsserviços não publicadas diretamente na internet.
- Credenciais dos bancos configuradas em arquivo `.env` local à VM, fora do Git.
- Renovação automática do certificado agendada pelo Certbot (temporizador habilitado e ativo); simulação de renovação e script de recarregamento do Nginx testados com sucesso.

O certificado foi emitido em 29/11/2026, com validade inicial até 27/02/2027. A demonstração utiliza exclusivamente dados fictícios e pagamentos simulados.

## Testes e Validação

Foram realizados testes locais envolvendo:

- Comunicação entre os seis microsserviços.
- Persistência nos bancos de dados.
- Cadastro de clientes, veículos e vagas.
- Cálculo de tarifas.
- Registro de pagamentos.
- Criação e confirmação de reservas.
- Prevenção de reservas conflitantes.
- Cancelamento de reservas.
- Entrada e saída de veículos.
- Ocupação e liberação automática de vagas.
- Cobrança de tempo excedente.
- Prevenção de cobranças duplicadas por referência.
- Integração com o frontend.
- Inicialização dos 13 containers e verificação de saúde dos seis bancos.
- Persistência dos registros após recriação dos containers e rotação das dez credenciais.
- Validação do acesso administrativo dos quatro bancos MySQL.
- Correção da apresentação de horários dos pagamentos (UTC na API e horário local no navegador).
- Validação de mensagens de erro e recuperação após cálculo válido de tarifa.

### Testes funcionais na nuvem

Em 29/11/2026, foram concluídos os 12 cenários planejados de validação funcional pelo frontend hospedado no Azure.

| Nº | Cenário | Resultado |
|---|---|---|
| 1 | Conexão com os seis microsserviços | Aprovado |
| 2 | Cadastro de cliente | Aprovado |
| 3 | Cadastro e consulta de veículo | Aprovado |
| 4 | Cadastro de vagas para carro e moto | Aprovado |
| 5 | Cálculo de tarifas: carro 90 min, moto 90 min e carro 30 min | Aprovado |
| 6 | Entrada de veículo e ocupação automática da vaga | Aprovado |
| 7 | Saída de veículo e cálculo da permanência | Aprovado |
| 8 | Registro de pagamento simulado via PIX | Aprovado |
| 9 | Liberação automática da vaga | Aprovado |
| 10 | Criação de reserva com cálculo de tarifa | Aprovado |
| 11 | Confirmação de reserva mediante pagamento simulado | Aprovado |
| 12 | Entrada e saída com reserva, sem cobrança adicional dentro do período contratado | Aprovado |

**Resultado: 12/12 cenários funcionais aprovados.** Ao final, a reserva estava concluída, as duas vagas estavam livres e havia dois pagamentos simulados aprovados de R$ 5,00 cada. Os testes também confirmaram a apresentação do horário local dos pagamentos no navegador.

Foram validados ainda o redirecionamento HTTP para HTTPS (301), o acesso externo pelo navegador e, após a remoção da autenticação HTTP Basic, o acesso público via HTTPS (200 OK). Esses resultados não equivalem a testes de carga, auditoria de segurança ou certificação para produção.

## Status do Projeto

- [x] Desenvolvimento dos seis microsserviços.
- [x] Configuração dos seis bancos de dados independentes.
- [x] Comunicação entre os microsserviços.
- [x] Integração com o frontend.
- [x] Testes locais de integração.
- [x] Atualização do diagrama de arquitetura.
- [x] Containerização dos seis microsserviços e do frontend.
- [x] Orquestração local com Docker Compose e Nginx.
- [x] Validação da persistência após recriação dos containers.
- [x] Deploy na nuvem — Microsoft Azure.
- [x] Validação do sistema em ambiente de nuvem — 12/12 cenários funcionais.
- [x] Configuração de HTTPS e acesso público no proxy reverso.
- [x] Validação da simulação de renovação do certificado e do script de recarregamento do Nginx.

## Limitações

O processamento de pagamentos é simulado, sem integração com instituições financeiras.

O cancelamento de reservas confirmadas não realiza estorno automático.

As APIs não possuem autenticação própria de usuários. No ambiente Azure, o frontend e as rotas das APIs acessíveis pelo proxy Nginx estão disponíveis publicamente via HTTPS, sem autenticação. Qualquer visitante pode consultar ou alterar dados pelas operações disponíveis. A demonstração deve utilizar somente dados fictícios; o ambiente não é adequado para produção.

O projeto possui finalidade acadêmica e não está preparado para utilização em produção sem a implementação de mecanismos adicionais de segurança.

## Autores

| Integrante | Linguagem | Microsserviços |
|---|---|---|
| Samuel Batista Oliveira | Python | Tarifação e Pagamentos |
| Pedro Lucas de Oliveira Duarte | Java | Clientes e Veículos e Vagas |
| José Valter Alves de Lima Junior | C# | Reservas e Movimentação |

---

**Universidade de Fortaleza — UNIFOR**

**Curso:** Ciência da Computação

**Disciplina:** Projeto de Arquitetura de Sistemas

**Professor:** Ronaldo Pinheiro