# Banco-App-no_controle
# No Controle — Banco de Dados

Banco de dados relacional desenvolvido para o projeto **No Controle**, um sistema de controle financeiro pessoal que permite organizar orçamentos, categorias e despesas dos usuários.

## 🎯 Objetivo

Estruturar e armazenar as informações necessárias para o funcionamento do sistema, garantindo organização, integridade e consistência dos dados.

O banco foi desenvolvido considerando a relação entre os dados, a facilidade de manutenção e a integração com a aplicação.

## 🛠️ Tecnologias utilizadas

- **MySQL 8.0** — Sistema de gerenciamento de banco de dados relacional.
- **SQL** — Linguagem utilizada para criação, manipulação e consulta dos dados.

## 🗂️ Estrutura do banco de dados

O banco utiliza cinco tabelas principais:

| Tabela | Descrição |
|---|---|
| `usuarios` | Armazena os dados cadastrais dos usuários. |
| `registro_login` | Registra as tentativas de login, incluindo data, horário e resultado. |
| `orcamentos` | Armazena os orçamentos vinculados aos usuários. |
| `categorias` | Organiza os orçamentos em categorias de despesas. |
| `entradas` | Armazena os valores e informações das despesas. |

## 🔗 Relacionamentos

As tabelas possuem relacionamentos definidos por chaves estrangeiras (*Foreign Keys*), garantindo a associação entre os registros.

- Um usuário pode possuir vários registros de tentativa de login.
- Um usuário pode possuir vários orçamentos.
- Um orçamento pode possuir várias categorias.
- Uma categoria pode possuir várias entradas.

### Integridade dos dados

Foram utilizadas regras para preservar a consistência das informações:

- **PRIMARY KEY:** identifica exclusivamente cada registro.
- **FOREIGN KEY:** estabelece relacionamentos entre tabelas.
- **UNIQUE:** impede valores duplicados em campos ou combinações específicas.
- **NOT NULL:** determina campos de preenchimento obrigatório.
- **DEFAULT:** define valores padrão.
- **CHECK:** estabelece condições que os dados precisam respeitar.
- **ON DELETE CASCADE:** exclui registros dependentes quando o registro principal é removido.
- **ON DELETE SET NULL:** mantém o registro relacionado, mas define a referência como nula quando o usuário é excluído.

## 📊 Consultas SQL

O projeto também contempla consultas para demonstrar a recuperação e análise dos dados, utilizando:

- `SELECT`, `WHERE` e `ORDER BY`;
- `IN` e `BETWEEN`;
- `COUNT`, `SUM`, `AVG`, `MAX` e `MIN`;
- `GROUP BY` e `HAVING`;
- `INNER JOIN`.

Essas operações permitem filtrar registros, realizar cálculos, agrupar informações e consultar dados relacionados entre diferentes tabelas.

## ⚙️ Como executar

1. Instale o MySQL 8.0 ou uma versão compatível.
2. Abra o MySQL Workbench.
3. Abra o arquivo SQL do projeto.
4. Execute o script para criar o banco, suas tabelas e inserir os dados de exemplo.
5. Execute as consultas disponíveis para explorar as informações armazenadas.

## 📌 Observações

Este repositório contém a estrutura e os scripts SQL referentes ao banco de dados do projeto No Controle.

O banco foi desenvolvido como parte de um projeto acadêmico em equipe, com foco na modelagem relacional, integridade dos dados e organização da estrutura para integração com a aplicação.

---

**Projeto:** No Controle  
**Área:** Banco de Dados  
**Tecnologia principal:** MySQL
