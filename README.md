# 📦 Sistema de Gestão de Estoque

## 🎯 O Projeto
Uma arquitetura Full-Stack completa desenvolvida para o gerenciamento e controle de estoque. O sistema resolve o problema de comunicação entre interfaces modernas e sistemas legados, permitindo a leitura de dados em massa e a atualização em tempo real para o usuário final.

## 🛠️ Arquitetura e Tecnologias
O projeto foi desenhado em 4 camadas independentes:
* **Banco de Dados:** PostgreSQL (Modelagem relacional para garantia de integridade).
* **Back-end / API:** Node.js + Express + TypeScript (API RESTful responsável pelo CRUD e regras de negócio).
* **Integração / RPA:** Python (Script de automação que lê planilhas `.csv` e faz chamadas HTTP automatizadas para popular o banco via API).
* **Front-end / Mobile:** Flutter + Dart (Interface responsiva utilizando Material 3, consumindo os endpoints da API em tempo real).

## 🚀 Como Executar Localmente

### Pré-requisitos
* Node.js, Python, Flutter SDK e PostgreSQL instalados.

### 1. Banco de Dados
Crie um banco chamado `estoque_moura` no PostgreSQL e execute o script de criação da tabela `produtos` (campos: `id`, `nome`, `quantidade`).

### 2. Back-end (API)
Navegue até a pasta da API, instale as dependências e inicie o servidor:
`npm install`
`npm run dev` (A API rodará na porta 3000)

### 3. Automação (Python)
Com a API rodando, ative seu ambiente virtual (se houver), instale a biblioteca `requests` e rode o script para popular o banco:
`pip install requests`
`python importar.py`

### 4. Front-end (Flutter)
Navegue até a pasta `app_estoque`, instale as dependências e rode no navegador ou emulador:
`flutter pub get`
`flutter run -d chrome`


<img width="678" height="719" alt="image" src="https://github.com/user-attachments/assets/9f0df65d-2711-49f1-a559-20b1c2d2fe13" />
