# Banco de dados para gerenciamento de vacinações

## 1. Introdução

Este projeto é o trabalho final da disciplina de Banco de Dados da Universidade Federal do Rio de Janeiro (UFRJ), ministrada pelo professor Sergio Palma. O trabalho aborda o registro de aplicações de vacinas e a rastreabilidade entre a dose aplicada e sua origem.

O banco relacional `VacinacaoDB` vincula cada vacinação ao paciente, ao profissional que realizou a aplicação e à ampola utilizada. A ligação da ampola ao lote, à vacina e ao fabricante permite investigar aplicações após o vencimento do lote e contabilizar doses aplicadas por ampola.

## 2. Objetivos

O objetivo geral é desenvolver um banco de dados relacional para gerenciar vacinações e consultar os dados associados às aplicações. O projeto aplica modelagem relacional, normalização até a Terceira Forma Normal (3FN), integridade de entidade e referencial e programação em T-SQL. Os exercícios incluem consultas, transações, restrições, visões, procedimentos armazenados, gatilhos, cursores e versionamento temporal.

## 3. Tecnologias e ambiente de desenvolvimento

| Tecnologia | Uso no projeto |
| --- | --- |
| Microsoft SQL Server 2022 | Sistema gerenciador do banco de dados relacional. |
| T-SQL | Definição do esquema, manipulação dos dados e implementação dos exercícios. |
| Docker | Execução do SQL Server em um contêiner no macOS. |
| macOS | Sistema operacional do ambiente de desenvolvimento. |
| Visual Studio Code e extensão MSSQL | Edição dos arquivos SQL, conexão com o servidor e execução dos scripts. |
| Git e GitHub | Versionamento e armazenamento do projeto. |
| CSV | Registro tabular dos dados exportados das sete tabelas principais. |

## 4. Requisitos do trabalho

A ordem abaixo segue os 16 requisitos informados para o trabalho. O repositório não contém um arquivo com o enunciado original. O atendimento é avaliado pelos scripts e artefatos versionados.

| Nº | Requisito | Implementação e atendimento |
| --- | --- | --- |
| 1 | Modelar em 3FN e apresentar o modelo entidade-relacionamento e o diagrama gerado a partir do SQL Server. | **Parcial.** [02](02_criacao_tabelas.sql) define o esquema e [03](03_validacao_modelo.sql) consulta tabelas e chaves estrangeiras. As duas imagens mostram o mesmo esquema físico. A seção 5 descreve o modelo e as cardinalidades, e o repositório não contém um diagrama conceitual separado. |
| 2 | Carregar, importar e exportar pelo menos cinco registros por tabela, com identificação das tabelas e cardinalidades. | **Parcial.** [04](04_carga_dados.sql) insere pessoas e vacinadores diretamente em SQL. [05](05_exportacao_dados.sql) disponibiliza as consultas para exportação. Cada CSV contém ao menos cinco registros, e as cardinalidades estão na seção 5. Os scripts versionados não importam os CSVs nem preenchem as outras cinco tabelas. |
| 3 | Identificar pacientes vacinados por todos os fabricantes com `NOT EXISTS`. | **Integral.** [06](06_consulta_not_exists.sql) usa dois `NOT EXISTS` para selecionar pessoas para as quais não existe fabricante sem uma aplicação correspondente. Com `Fabricante` vazio, a condição é verdadeira para todas as pessoas cadastradas. |
| 4 | Demonstrar transações com `COMMIT` e `ROLLBACK`. | **Parcial.** [07](07_transacoes.sql) atualiza a quantidade do lote 1 para 55 e confirma a alteração com `COMMIT`. A demonstração de `ROLLBACK` está ausente. |
| 5 | Demonstrar violação de chave estrangeira ao cadastrar vacina com fabricante inexistente. | **Integral.** [08](08_violacao_chave_estrangeira.sql) tenta inserir uma vacina com `idFabricante = 999`. A inserção deve falhar se esse identificador estiver ausente. |
| 6 | Criar uma visão de lotes vencidos. | **Integral.** [09](09_view_lotes_vencidos.sql) cria `vw_LotesVencidos`, que seleciona lotes com validade anterior à data atual do servidor. |
| 7 | Identificar pacientes que receberam vacinas vencidas, com fabricante e código do lote. | **Integral.** [10](10_procedure_vacinas_vencidas.sql) cria `sp_PacientesVacinasVencidas`, que compara a data da aplicação com a validade do lote. O fabricante pode aparecer como `NULL`. |
| 8 | Atualizar automaticamente a data da vacinação após inserção. | **Integral.** [11](11_trigger_vacinacao.sql) cria `trg_DataVacinacao` com `AFTER INSERT`. O gatilho usa a tabela lógica `inserted` para substituir a data informada por `GETDATE()` em todas as linhas inseridas. |
| 9 | Consultar com `UNION` os lotes a vencer e os vencidos em janelas de 30 dias. | **Integral.** [12](12_union_lotes.sql) reúne os lotes de hoje até 30 dias à frente e os lotes de até 30 dias atrás até ontem. |
| 10 | Demonstrar `FULL JOIN` com `NULL` dos dois lados. | **Integral com os dados de demonstração.** [13](13_full_join.sql) insere a GSK sem vacina associada e executa a junção. `Vacina.csv` contém uma vacina com `idFabricante` nulo, necessária para demonstrar o lado em que o fabricante aparece como `NULL`. |
| 11 | Impedir lotes com quantidade superior a 100 e demonstrar a violação. | **Integral.** [02](02_criacao_tabelas.sql) cria `CK_Lote_Quantidade`, que aceita valores de 1 a 100. [14](14_check_quantidade_lote.sql) tenta cadastrar um lote com 150 unidades para demonstrar a violação. |
| 12 | Criar uma tabela temporária global de fabricantes. | **Integral.** [15](15_tabela_temporaria_global.sql) recria `##Fabricantes` a partir de `Fabricante` e consulta o resultado. |
| 13 | Exibir datas de vacinação, pacientes, lotes e fabricantes por cursor. | **Integral.** [16](16_cursor_vacinacoes.sql) percorre as aplicações em ordem de data e imprime essas informações. |
| 14 | Identificar por cursor vacinadores que também receberam vacina, com tipo, fabricante e validade. | **Integral.** [17](17_cursor_vacinadores.sql) vincula a pessoa do vacinador às aplicações em que ela figura como paciente e imprime os dados da vacina e do lote. |
| 15 | Criar tabela temporal, inserir em momentos distintos, atualizar e consultar por intervalo. | **Integral.** [18](18_tabela_temporal.sql) cria `FabricanteTemporal` com histórico em `dbo.FabricanteHistorico`, intercala inserções e atualização com esperas de cinco segundos e consulta a janela dos últimos dez minutos em UTC. |
| 16 | Identificar ampolas com menos de dez doses aplicadas e calcular doses não utilizadas. | **Integral.** [19](19_controle_perdas.sql) conta as aplicações por ampola, incluindo ampolas sem aplicações, e subtrai a contagem da capacidade de referência de dez doses. |

## 5. Modelagem do banco de dados

| Entidade | Finalidade | Chave primária | Chaves estrangeiras |
| --- | --- | --- | --- |
| `Pessoa` | Identifica pessoas que podem receber vacinas. Registra `nome`, `CPF` único e `dataNascimento`. | `idPessoa` | — |
| `Vacinador` | Representa o papel profissional de uma pessoa e registra seu `registroProfissional` único. | `idPessoa` | `idPessoa` → `Pessoa.idPessoa` |
| `Fabricante` | Cadastra o `nome` do fabricante. | `idFabricante` | — |
| `Vacina` | Cadastra o `nome` e o `tipo` da vacina. | `idVacina` | `idFabricante` → `Fabricante.idFabricante`, opcional |
| `Lote` | Registra `codigo`, `dataValidade` e `quantidade` de um lote de vacina. | `idLote` | `idVacina` → `Vacina.idVacina` |
| `Ampola` | Identifica uma ampola do lote e registra `codigo`, `quantidadeDoses` e `dataDescarte`, que é opcional. | `idAmpola` | `idLote` → `Lote.idLote` |
| `Vacinacao` | Registra uma aplicação e sua `dataVacinacao`, vinculando paciente, vacinador e ampola. | `idVacinacao` | `idPessoa` → `Pessoa.idPessoa`, `idVacinador` → `Vacinador.idPessoa`, `idAmpola` → `Ampola.idAmpola` |

| Relacionamento | Cardinalidade |
| --- | --- |
| `Pessoa` → `Vacinador` | Uma pessoa pode ter zero ou um registro de vacinador. Cada vacinador representa exatamente uma pessoa. |
| `Fabricante` → `Vacina` | Um fabricante pode ter zero ou várias vacinas. Uma vacina pode ter zero ou um fabricante. |
| `Vacina` → `Lote` | Uma vacina pode ter zero ou vários lotes. Cada lote pertence a uma vacina. |
| `Lote` → `Ampola` | Um lote pode ter zero ou várias ampolas. Cada ampola pertence a um lote. |
| `Pessoa`, `Vacinador` e `Ampola` → `Vacinacao` | Cada pessoa, vacinador ou ampola pode constar em zero ou várias aplicações. Cada aplicação exige um paciente, um vacinador e uma ampola. |

No modelo implementado, os atributos são escalares e as chaves candidatas são simples, o que evita dependências parciais. Os atributos descritivos ficam na entidade à qual pertencem, evitando dependências transitivas nas relações dadas as dependências representadas pelo esquema. Por exemplo, `Vacinacao` armazena a referência à ampola, e a validade do lote e o nome do fabricante são obtidos pelas respectivas relações. A chave compartilhada entre `Pessoa` e `Vacinador` mantém os dados pessoais em um único cadastro.

## 6. Diagramas

**Esquema relacional de `VacinacaoDB`.** A imagem apresenta as sete tabelas principais do esquema `dbo`, com colunas, tipos e ligações por chaves estrangeiras.

![Esquema relacional de VacinacaoDB](./schema-VacinacaoDB.png)

**Segunda captura do esquema.** A imagem apresenta as mesmas tabelas e relações, com destaque visual para `Fabricante`, entidade ligada a `Vacina` por `idFabricante`.

![Esquema relacional com destaque para Fabricante](./schema-VacinacaoDB1.png)

## 7. Estrutura do repositório

Os scripts, os CSVs e os diagramas estão na raiz. A tabela segue a numeração dos scripts. A seção 8 indica as dependências de dados e a preparação necessária antes das demonstrações.

| Arquivo SQL | Finalidade | Requisito |
| --- | --- | --- |
| [01_criacao_banco.sql](01_criacao_banco.sql) | Cria `VacinacaoDB` e verifica o banco ativo. | Preparação |
| [02_criacao_tabelas.sql](02_criacao_tabelas.sql) | Cria as sete tabelas, as chaves e a restrição de quantidade. | 1 e 11 |
| [03_validacao_modelo.sql](03_validacao_modelo.sql) | Lista tabelas e chaves estrangeiras pelos catálogos do SQL Server. | 1 e 2 |
| [04_carga_dados.sql](04_carga_dados.sql) | Insere dados fictícios em `Pessoa` e `Vacinador`. | 2 |
| [05_exportacao_dados.sql](05_exportacao_dados.sql) | Consulta as sete tabelas para exportação pelo cliente SQL. | 2 |
| [06_consulta_not_exists.sql](06_consulta_not_exists.sql) | Consulta pacientes vacinados por todos os fabricantes. | 3 |
| [07_transacoes.sql](07_transacoes.sql) | Atualiza a quantidade do lote 1 em uma transação confirmada. | 4 |
| [08_violacao_chave_estrangeira.sql](08_violacao_chave_estrangeira.sql) | Tenta cadastrar vacina com referência a fabricante inexistente. | 5 |
| [09_view_lotes_vencidos.sql](09_view_lotes_vencidos.sql) | Cria e consulta a visão de lotes vencidos. | 6 |
| [10_procedure_vacinas_vencidas.sql](10_procedure_vacinas_vencidas.sql) | Cria e executa o procedimento de aplicações após o vencimento do lote. | 7 |
| [11_trigger_vacinacao.sql](11_trigger_vacinacao.sql) | Cria o gatilho de data de vacinação e tenta inserir uma aplicação de demonstração. | 8 |
| [12_union_lotes.sql](12_union_lotes.sql) | Une as consultas de vencimento em duas janelas de 30 dias. | 9 |
| [13_full_join.sql](13_full_join.sql) | Insere a GSK e consulta fabricantes e vacinas com `FULL JOIN`. | 10 |
| [14_check_quantidade_lote.sql](14_check_quantidade_lote.sql) | Tenta inserir um lote com 150 unidades para demonstrar a violação do `CHECK`. | 11 |
| [15_tabela_temporaria_global.sql](15_tabela_temporaria_global.sql) | Recria e consulta `##Fabricantes`. | 12 |
| [16_cursor_vacinacoes.sql](16_cursor_vacinacoes.sql) | Imprime os dados das aplicações por cursor. | 13 |
| [17_cursor_vacinadores.sql](17_cursor_vacinadores.sql) | Imprime por cursor as aplicações recebidas por vacinadores. | 14 |
| [18_tabela_temporal.sql](18_tabela_temporal.sql) | Demonstra criação, alterações e consulta do histórico temporal. | 15 |
| [19_controle_perdas.sql](19_controle_perdas.sql) | Calcula doses aplicadas e doses não utilizadas por ampola. | 16 |

| CSV | Registros, excluído o cabeçalho |
| --- | ---: |
| [Pessoa.csv](Pessoa.csv) | 15 |
| [Vacinador.csv](Vacinador.csv) | 5 |
| [Fabricante.csv](Fabricante.csv) | 5 |
| [Vacina.csv](Vacina.csv) | 6 |
| [Lote.csv](Lote.csv) | 6 |
| [Ampola.csv](Ampola.csv) | 10 |
| [Vacinacao.csv](Vacinacao.csv) | 39 |

Os CSVs reproduzem as colunas das tabelas correspondentes. As imagens [schema-VacinacaoDB.png](schema-VacinacaoDB.png) e [schema-VacinacaoDB1.png](schema-VacinacaoDB1.png) documentam o esquema relacional mostrado na seção 6.

## 8. Como executar o projeto

### 8.1. Configurar o Docker e iniciar o SQL Server

Instale e inicie o Docker Desktop para macOS. Verifique se o Docker responde com `docker info`. Se já houver uma instância do SQL Server acessível na porta 1433, reutilize-a. Para criar uma instância de desenvolvimento, o exemplo abaixo usa SQL Server 2022 e um volume nomeado para persistir o banco. Defina `MSSQL_SA_PASSWORD` no ambiente do terminal com uma senha forte antes de executar.

```bash
docker run -d --name vacina-sql \
  -e ACCEPT_EULA=Y -e MSSQL_PID=Developer -e MSSQL_SA_PASSWORD \
  -p 127.0.0.1:1433:1433 \
  -v vacina-sql-data:/var/opt/mssql \
  mcr.microsoft.com/mssql/server:2022-latest

docker logs -f vacina-sql
```

Aguarde a mensagem de que o SQL Server está pronto para conexões. Use `Ctrl+C` para sair do acompanhamento dos logs.

Em Apple Silicon, pode-se acrescentar `--platform linux/amd64` ao comando `docker run` para solicitar a execução por emulação. A Microsoft dá suporte à imagem em hosts Linux x86-64 e não dá suporte à emulação. Se a instância emulada não iniciar, use uma instância SQL Server em um host x86-64 e informe seu endereço no VS Code. [Documentação do SQL Server em Docker](https://learn.microsoft.com/en-us/sql/linux/install-upgrade/quickstart-install-docker?view=sql-server-linux-ver16)

### 8.2. Conectar pelo Visual Studio Code

Instale a extensão **SQL Server (MSSQL)**, abra um arquivo `.sql` e mantenha o foco no editor. Pressione `⌘⇧P`, execute **MS SQL: Connect** e crie ou selecione um perfil com estes dados.

| Campo | Valor |
| --- | --- |
| Server | `127.0.0.1,1433` para o contêiner local |
| Database | `master` na criação inicial |
| Authentication Type | SQL Login |
| User name | `sa` |
| Password | Senha definida para a instância |
| Trust Server Certificate | `True` para o ambiente local com certificado autoassinado |

### 8.3. Criar o banco, carregar os dados e executar os exercícios

1. Execute [01_criacao_banco.sql](01_criacao_banco.sql) em uma instância com permissão para criar bancos. Confirme que a consulta final indica `VacinacaoDB`.
2. Execute [02_criacao_tabelas.sql](02_criacao_tabelas.sql) e [03_validacao_modelo.sql](03_validacao_modelo.sql) para criar e inspecionar o esquema. Execute [04_carga_dados.sql](04_carga_dados.sql) uma vez, em um banco novo. Ele pressupõe que as primeiras pessoas recebam os identificadores de 1 a 5.
3. Para reproduzir o conjunto de demonstração, complete a carga manualmente a partir dos CSVs, na ordem `Fabricante` → `Vacina` → `Lote` → `Ampola` → `Vacinacao`. Prepare os `INSERT` com listas explícitas de colunas e preserve as referências entre os arquivos. Para manter os IDs dos CSVs nas colunas `IDENTITY`, use `SET IDENTITY_INSERT dbo.<Tabela> ON` e, após as inserções da tabela, volte a `OFF` na mesma sessão. Converta os marcadores `NULL` em nulos SQL. A carga de `Vacinacao` deve preceder a criação do gatilho para preservar as datas das aplicações fornecidas.
4. Execute [05_exportacao_dados.sql](05_exportacao_dados.sql) para consultar os dados. Se desejar gerar novos CSVs, salve cada resultado pelo cliente SQL. O script contém apenas consultas.
5. Execute os scripts `06` a `19` individualmente em ordem numérica. O exemplo do script `11` requer a pessoa 15, o vacinador 1 e a ampola 8. Os resultados da visão e da consulta com `UNION` dependem da data do servidor, e as saídas dos cursores aparecem em **Messages** no VS Code.

### 8.4. Erros esperados e reexecução

- **Script 08.** A violação de `FK_Vacina_Fabricante` é intencional quando o fabricante 999 não existe. Execute o arquivo isoladamente e prossiga depois de verificar a mensagem.
- **Script 14.** A inserção de `LOTTESTE` com quantidade 150 deve falhar por violação de `CK_Lote_Quantidade`. Confirme que a vacina de ID 1 existe para isolar o teste da restrição de quantidade. Execute o arquivo isoladamente e prossiga depois de verificar a mensagem.
- **Scripts 01, 02, 09, 10, 11 e 18.** Os comandos `CREATE` pressupõem que os objetos ainda não existam. Para consultar uma visão, executar um procedimento já criado ou inspecionar o histórico, rode apenas o trecho de consulta correspondente.
- **Scripts 04, 07, 11, 13 e 18.** A carga inicial pode violar chaves únicas se repetida. O script 07 confirma a alteração da quantidade do lote 1. O teste do gatilho insere uma aplicação a cada execução bem-sucedida e pode alterar a contagem do script 19. O script 13 pode duplicar o cadastro de GSK. O script 18 usa identificadores fixos no exemplo temporal.
- **Script 15.** O script exclui uma tabela anterior com o nome `##Fabricantes` antes de recriá-la. Como o nome é global, execute a demonstração em uma instância em que outras sessões possam dispensar essa tabela.

## 9. Decisões de implementação

- **Cadastro único de pessoa.** O vacinador estende o cadastro de `Pessoa` pela chave compartilhada `idPessoa`. A mesma pessoa pode figurar como paciente numa aplicação e como profissional responsável em outra.
- **Carga e exportação.** A carga versionada usa `INSERT` para pessoas e vacinadores. As consultas do script 05 preparam os resultados para exportação pelo cliente, e os sete CSVs registram o conjunto de dados disponibilizado.
- **Fabricante para o `FULL JOIN`.** O script 13 cadastra a GSK para demonstrar um fabricante sem vacina. O script não inclui a exclusão posterior. Se a inclusão for utilizada apenas na demonstração, remova manualmente o registro recém-inserido antes de repetir o exercício ou a consulta do script 06, que considera todos os fabricantes cadastrados.
- **Histórico temporal.** O versionamento do sistema armazena as versões anteriores de `FabricanteTemporal` em `dbo.FabricanteHistorico`. A demonstração é independente da tabela operacional `Fabricante`.
- **Doses por ampola.** O cálculo do script 19 adota dez doses por ampola, independentemente de `quantidadeDoses`, e usa a quantidade de aplicações registradas. Como a consulta não verifica `dataDescarte`, o resultado representa doses não utilizadas segundo esse critério. A confirmação de perda depende do registro de descarte ou de outra evidência operacional.

## 10. Conclusão

O projeto aplica os conceitos da disciplina ao registro e à rastreabilidade das vacinações. A modelagem relaciona as aplicações aos pacientes, vacinadores e lotes, enquanto os exercícios exploram integridade referencial, consultas, automatização em T-SQL e preservação do histórico. A documentação identifica as etapas que precisam de preparação manual e as demonstrações que ainda estão incompletas.

## 11. Autoria

**Kelly Pinheiro Soares**

Universidade Federal do Rio de Janeiro (UFRJ)

Disciplina de Banco de Dados

Professor Sergio Palma

[Repositório no GitHub](https://github.com/Kellypsoares/vacina-bd-trabalho-final)
