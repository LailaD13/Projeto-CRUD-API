# Cadastro de Clientes: Integração API REST + Banco de Dados

Projeto desenvolvido em um processo seletivo. Aplicação desktop que consome uma API REST para gerenciar o cadastro de clientes, com persistência em PostgreSQL.

## Tecnologias

- **Back-end:** Kotlin + Spring Boot (Spring Web, Spring Data JPA)
- **Banco de dados:** PostgreSQL
- **Front-end:** Lazarus / Free Pascal (aplicação desktop)
- **Ferramentas:** IntelliJ IDEA, Postman, DBeaver

## Arquitetura

O back-end segue a arquitetura em camadas:

- `entities`: entidade `Cliente`
- `repositories`: acesso ao banco (Spring Data JPA)
- `services`: regras de negócio
- `controllers`: endpoints REST

## Endpoints

| Método | Rota             | Descrição                |
|--------|------------------|--------------------------|
| GET    | `/clientes`      | Lista todos os clientes  |
| POST   | `/clientes`      | Cadastra um cliente      |
| PUT    | `/clientes/{id}` | Atualiza um cliente      |
| DELETE | `/clientes/{id}` | Remove um cliente        |

## Modelo de dados

Tabela `clientes`: `id`, `nome`, `cpf_cnpj`, `tipo`, `email`, `cidade`, `uf`, `limite_credito`, `ativo`, `data_cadastro`.

## Como rodar

1. Tenha o PostgreSQL rodando em `localhost:5432`.
2. Em `backend/src/main/resources/application.properties`, ajuste usuário e senha do banco. O Hibernate cria a tabela automaticamente (`ddl-auto=update`).
3. Execute a classe `DemoApplication` (a API sobe em `http://localhost:8080`).
4. Abra a pasta `frontend` no Lazarus, compile e execute o `project1`.

## Aprendizados

- Integração entre tecnologias diferentes (desktop em Pascal consumindo API em Kotlin)
- Arquitetura em camadas com Spring Boot
- Testes de endpoints com Postman
- Modelagem e persistência com PostgreSQL
