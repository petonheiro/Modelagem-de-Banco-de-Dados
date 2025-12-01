# Sistema de Gestão para a ONG Esperança - Implementação SQL

Este repositório contém os scripts SQL para a criação e manipulação do banco de dados do Sistema de Gestão da ONG Esperança, conforme especificado nas Experiências Práticas 2 e 3.

## Estrutura do Repositório

| Arquivo | Descrição |
| :--- | :--- |
| `01_ddl_create_tables.sql` | **DDL (Data Definition Language):** Contém as instruções `CREATE TABLE` para todas as 9 tabelas, incluindo chaves primárias, chaves estrangeiras, tipos de dados e as regras de Integridade Referencial (`ON DELETE RESTRICT/CASCADE`, `ON UPDATE CASCADE`). |
| `02_dml_insert_data.sql` | **DML (Data Manipulation Language) - INSERT:** Contém comandos `INSERT` para popular as tabelas principais com dados de exemplo realistas. |
| `03_dml_select_queries.sql` | **DML (Data Manipulation Language) - SELECT:** Contém 5 consultas `SELECT` complexas, utilizando `JOIN`, `WHERE`, `GROUP BY`, `ORDER BY` e `LIMIT`, para extrair informações relevantes do sistema. |
| `04_dml_update_delete.sql` | **DML (Data Manipulation Language) - UPDATE/DELETE:** Contém 3 comandos `UPDATE` e 3 comandos `DELETE` com condições, demonstrando a manipulação de dados e o respeito às regras de integridade referencial. |

## Instruções de Execução

O banco de dados foi modelado para o ambiente **MySQL**.

Para executar os scripts e simular o funcionamento do sistema, siga os passos abaixo:

1.  **Crie o Banco de Dados:**
    ```sql
    CREATE DATABASE ong_esperanca;
    USE ong_esperanca;
    ```

2.  **Crie as Tabelas (DDL):**
    Execute o script de criação de tabelas.
    ```sql
    SOURCE 01_ddl_create_tables.sql;
    ```

3.  **Popule as Tabelas (DML - INSERT):**
    Execute o script de inserção de dados.
    ```sql
    SOURCE 02_dml_insert_data.sql;
    ```

4.  **Execute as Consultas (DML - SELECT):**
    Execute o script de consultas para visualizar os relatórios.
    ```sql
    SOURCE 03_dml_select_queries.sql;
    ```

5.  **Manipule os Dados (DML - UPDATE/DELETE):**
    Execute o script de modificação de dados. **Atenção:** Este script altera e exclui dados, demonstrando as regras de integridade.
    ```sql
    SOURCE 04_dml_update_delete.sql;
    ```

## Regras de Integridade Referencial Destacadas

O modelo utiliza as seguintes regras para garantir a consistência dos dados:

-   **ON DELETE RESTRICT:** Impede a exclusão de um registro pai (ex: Doador) se houver registros filhos (ex: Doações) dependentes.
-   **ON DELETE CASCADE:** Garante que, ao excluir uma Doação ou Distribuição, todos os itens associados a ela nas tabelas `ITEM_DOADO` e `ITEM_DISTRIBUIDO` sejam automaticamente excluídos.
-   **ON UPDATE CASCADE:** Permite a atualização das chaves primárias, propagando a mudança para as chaves estrangeiras.
