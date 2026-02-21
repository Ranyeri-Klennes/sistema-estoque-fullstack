# 🔋 Sistema de Estoque - Arquitetura Full-Stack

Um projeto completo de gerenciamento de estoque demonstrando a integração ponta a ponta entre Banco de Dados, Backend, Automação e Frontend Mobile.

## 🏗️ Arquitetura do Sistema
O projeto foi construído separando as responsabilidades em 4 camadas principais:
1. **Banco de Dados (PostgreSQL):** Armazenamento persistente e seguro.
2. **API REST (Node.js + Express + TypeScript):** O "cérebro" do sistema, controlando as regras de negócio e o CRUD (Create, Read, Update, Delete).
3. **Automação Externa (Python):** Script que simula a integração com sistemas de terceiros, lendo um arquivo `.csv` e populando o banco via requisições POST.
4. **Frontend / Mobile (Flutter):** Interface moderna e reativa para o usuário final consumir a API e gerenciar o estoque em tempo real.

## 🚀 Tecnologias Utilizadas
* **Backend:** Node.js, TypeScript, Express, CORS, pg (node-postgres).
* **Frontend:** Flutter, HTTP.
* **Database:** PostgreSQL.
* **Scripting:** Python, Requests.

## ⚙️ Como executar o projeto

### 1. Banco de Dados
Crie um banco chamado `estoque_moura` no PostgreSQL e execute o script:
```sql
CREATE TABLE produtos (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    quantidade INTEGER NOT NULL DEFAULT 0
);