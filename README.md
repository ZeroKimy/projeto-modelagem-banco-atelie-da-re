# 1. CENÁRIO

Este projeto de Modelagem e Banco de Dados tem como objetivo apresentar um negócio fictício, mas que poderá ser utilizado no futuro, tornando-se algo oficial

### QUAL É O NEGÓCIO?

Um Sistema Comercial, voltado à venda de produtos feitos com costura criativa. O nome fictício escolhido foi "Ateliê da Rê". O projeto foi pensado para minha mãe, que poderá utilizá-lo no futuro, quando se aposentar, para ter uma renda enquanto trabalha com algo que ama. O negócio envolve a produção e venda de produtos artesanais, como roupas e acessórios, necessaires, panos de prato, itens de decoração para o lar e até mesmo bonecos, como amigurumis.

### PROBLEMA A RESOLVER

Como mencionado anteriormente, a intenção é permitir que minha mãe tenha uma fonte de renda com algo que gosta: costurar e crochetar. Com isso em mente, o sistema foi planejado para ajudá-la a organizar e controlar suas atividades.
O projeto também considera a possibilidade de utilizar, futuramente, um site ou software, facilitando o acompanhamento das vendas, dos recursos utilizados na produção dos itens e da manutenção dos equipamentos.

### O QUE O SISTEMA PERMITE CONTROLAR?

Como se trata de um sistema tanto de vendas quanto de controle interno (recursos e máquinas utilizados na produção), ele permitirá:

- Registrar clientes e permitir que criem contas de usuário, para realizarem compras;
- Realizar vendas para clientes e controlar os status dessas vendas;
- Registrar os produtos disponíveis, controlar seus preços, quantidades e status, além dos insumos utilizados na fabricação;
- Controlar os insumos e demais recursos utilizados na fabricação dos produtos;
- Acompanhar os maquinários utilizados, incluindo estado de funcionamento e verificações.

### PRINCIPAIS ENTIDADES

As principais entidades no projeto serão: Cliente, Conta de usuário (refere-se a conta que o cliente cria, ao se registrar), Venda, Produto, Insumo e Maquinário. Elas se relacionam da seguinte forma:

- Cliente e Conta de Usuário (1:1): cada cliente possui uma conta de usuário, e cada conta pertence a um único cliente.
- Cliente e Venda (1:N): um cliente pode realizar várias vendas, mas cada venda pertence a um único cliente.
- Venda e Produto (N:N): uma venda pode conter vários produtos, e um mesmo produto pode aparecer em diferentes vendas.
- Produto e Insumo (N:N): um produto pode utilizar vários insumos em sua fabricação, e um mesmo insumo pode ser utilizado na fabricação de diferentes produtos.
- Insumo e Maquinário (N:N): uma máquina pode utilizar diferentes insumos, e um mesmo insumo pode ser utilizado por diferentes máquinas.

O projeto também utiliza todos os tipos de atributos solicitados. Alguns exemplos são:

- ATRIBUTO SIMPLES: Nome do cliente;
- ATRIBUTO COMPOSTO: Endereço;
- ATRIBUTO MULTIVALORADO: Telefone do cliente;
- ATRIBUTO DERIVADO: Idade do cliente;
- CHAVE PRIMÁRIA: ID do cliente.

# 2. MODELAGEM CONCEITUAL

O Modelo Conceitual ou DER, Diagrama de Entidade e Relacionamento, representa a estrutura do banco de dados por meio de entidades e atributos, além dos relacionamentos:

- CLIENTE — CONTA_DE_USUARIO: 1:1.
- CLIENTE — VENDA: 1:N.
- VENDA — PRODUTO: N:N.
- PRODUTO — INSUMO: N:N.
- INSUMO — MAQUINARIO: N:N.

Segue o arquivo Draw.io e uma imagem representando o DER: 

![Diagrama Entidade-Relacionamento](DIAGRAMAS/DER_Atelie_da_Re.drawio.png)
[Arquivo editável do DER](DIAGRAMAS/DER_Atelie_da_Re.drawio)

# 3. MODELAGEM LÓGICA

O Modelo Lógico apresenta a organização do banco de dados em tabelas relacionais, definindo seus atributos, tipos de dados e chaves:

### Tabela: CLIENTE

| CAMPO | TIPO DE DADO | RESTRIÇÃO |
|---|---|---|
| id_cliente | INT | PK |
| nome | VARCHAR(120) | NOT NULL |
| data_nascimento | DATE | NOT NULL |
| cpf | VARCHAR(11) | NOT NULL, UNIQUE |
| email | VARCHAR(150) | NULL (opcional) |
| logradouro | VARCHAR(150) | NOT NULL |
| numero | VARCHAR(20) | NOT NULL |
| complemento | VARCHAR(80) | NULL (opcional) |
| bairro | VARCHAR(80) | NOT NULL |
| cidade | VARCHAR(80) | NOT NULL |
| estado | VARCHAR(2) | NOT NULL |
| cep | VARCHAR(8) | NOT NULL |

### TABELA: PRODUTO

| CAMPO | TIPO DE DADO | RESTRIÇÃO |
|---|---|---|
| id_produto | INT | PK |
| nome_produto | VARCHAR(120) | NOT NULL |
| categoria_produto | VARCHAR(120) | NOT NULL |
| descricao | TEXT | NULL (opcional) |
| preco_venda | DECIMAL(10,2) | NOT NULL |
| status_produto | VARCHAR(30) | NOT NULL |
| quantidade_disponivel | INT | NOT NULL |

### TABELA: INSUMO

| CAMPO | TIPO DE DADO | RESTRIÇÃO |
|---|---|---|
| id_insumo | INT | PK |
| nome_insumo | VARCHAR(120) | NOT NULL |
| categoria_insumo | VARCHAR(120) | NOT NULL |
| quantidade_atual | DECIMAL(10,2) | NOT NULL |
| quantidade_minima | DECIMAL(10,2) | NOT NULL |
| unidade_medida | VARCHAR(30) | NOT NULL |
| custo_unitario | DECIMAL(10,2) | NOT NULL |
| observacoes_insumo | TEXT | NULL (opcional) |

### TABELA: MAQUINARIO

| CAMPO | TIPO DE DADO | RESTRIÇÃO |
|---|---|---|
| id_maquinario | INT | PK |
| nome_maquina | VARCHAR(120) | NOT NULL |
| tipo_maquina | VARCHAR(120) | NOT NULL |
| marca | VARCHAR(150) | NOT NULL |
| modelo | VARCHAR(120) | NOT NULL |
| numero_serie | VARCHAR(120) | NOT NULL UNIQUE |
| data_aquisicao | DATE | NOT NULL |
| observacoes_maquina | TEXT | NULL (opcional) |
| data_ultima_verificacao | DATE | NULL (opcional) |
| status_funcionamento | VARCHAR(30) | NOT NULL |

### TABELA: CONTA_DE_USUARIO

| CAMPO | TIPO DE DADO | RESTRIÇÃO |
|---|---|---|
| id_conta | INT | PK |
| nome_usuario  | VARCHAR(120) | NOT NULL UNIQUE |
| senha_hash | TEXT | NOT NULL |
| data_criacao | TIMESTAMP | NOT NULL, DEFAULT CURRENT_TIMESTAMP |
| status_conta | VARCHAR(30) | NOT NULL |
| id_cliente | INT | FK, NOT NULL, UNIQUE |

- O campo id_cliente é uma FK com restrição UNIQUE. Isso garante que uma conta pertença a apenas um cliente e que um cliente não tenha duas contas. Entretanto, a estrutura não obriga o banco a criar uma conta para absolutamente todo cliente que venha a ser cadastrado no futuro. Os 500 clientes atuais possuem suas respectivas contas, mas a participação obrigatória de todos os clientes não é garantida apenas pela FK.

### TABELA: VENDA

| CAMPO | TIPO DE DADO | RESTRIÇÃO |
|---|---|---|
| id_venda | INT | PK |
| id_cliente | INT | FK, NOT NULL |
| status_venda | VARCHAR(30) | NOT NULL |
| data_venda | DATE | NOT NULL |
| forma_pagamento | VARCHAR(50) | NOT NULL |
| observacoes_venda | TEXT | NULL (opcional) |
| desconto | DECIMAL(10,2) | NOT NULL, DEFAULT 0 |

### TABELA: CLIENTE_TELEFONE

| CAMPO | TIPO DE DADO | RESTRIÇÃO |
|---|---|---|
| id_cliente | INT | PK composta, FK, NOT NULL |
| telefone | VARCHAR(20) | PK composta, NOT NULL |

### TABELA: VENDA_PRODUTO

| CAMPO | TIPO DE DADO | RESTRIÇÃO |
|---|---|---|
| id_venda_produto | INT | PK |
| id_venda | INT | FK, NOT NULL |
| id_produto | INT | FK, NOT NULL |
| quantidade | INT | NOT NULL |
| preco_unitario | DECIMAL(10,2) | NOT NULL |
Restrição adicional: UNIQUE (id_venda, id_produto).

### TABELA: PRODUTO_INSUMO

| CAMPO | TIPO DE DADO | RESTRIÇÃO |
|---|---|---|
| id_produto_insumo | INT | PK |
| id_produto | INT | FK, NOT NULL |
| id_insumo | INT | FK, NOT NULL |
| quantidade_utilizada | DECIMAL(10,2) | NOT NULL |
Restrição adicional: UNIQUE (id_produto, id_insumo).

### TABELA: INSUMO_MAQUINARIO

| CAMPO | TIPO DE DADO | RESTRIÇÃO |
|---|---|---|
| id_insumo_maquinario | INT | PK |
| id_insumo | INT | FK, NOT NULL |
| id_maquinario | INT | FK, NOT NULL |
Restrição adicional: UNIQUE (id_insumo, id_maquinario).

![Modelagem Lógica](DIAGRAMAS/Modelo_Logico_Atelie_da_Re.drawio.png)
[Arquivo editável da Modelagem Lógica](DIAGRAMAS/Modelo_Logico_Atelie_da_Re.drawio)

# 4. MODELAGEM FÍSICA

A modelagem física do banco de dados foi realizada utilizando a plataforma Supabase, com a linguagem SQL. Foram criadas dez tabelas, seguindo a estrutura definida anteriormente no Modelo Lógico, incluindo seus campos, tipos de dados, chaves e restrições, além de respeitar as relações.
Abaixo, é possível encontrar seções que apresentam imagens dos comandos SQL utilizados para a criação das tabelas e a estrutura delas no Supabase, além do arquivo editável .sql.

<details>
<summary>Comandos SQL para criação das tabelas</summary>

![CRIAÇÃO DAS TABELAS - Parte 1](PRINTS/Criação%20das%20Tabelas/criacao_tabelas%2001.png)
![CRIAÇÃO DAS TABELAS - Parte 2](PRINTS/Criação%20das%20Tabelas/criacao_tabelas%2002.png)
![CRIAÇÃO DAS TABELAS - Parte 3](PRINTS/Criação%20das%20Tabelas/criacao_tabelas%2003.png)
![CRIAÇÃO DAS TABELAS - Parte 4](PRINTS/Criação%20das%20Tabelas/criacao_tabelas%2004.png)
![CRIAÇÃO DAS TABELAS - Parte 5](PRINTS/Criação%20das%20Tabelas/criacao_tabelas%2005.png)
![CRIAÇÃO DAS TABELAS - Parte 6](PRINTS/Criação%20das%20Tabelas/criacao_tabelas%2006.png)
![CRIAÇÃO DAS TABELAS - Parte 7](PRINTS/Criação%20das%20Tabelas/criacao_tabelas%2007.png)

</details>

<details>
<summary>Estrutura da tabela CLIENTE</summary>

![CLIENTE - Parte 1](PRINTS/Estrutura%20das%20Tabelas/DATA/estrutura_tabela_cliente%2001.png)
![CLIENTE - Parte 2](PRINTS/Estrutura%20das%20Tabelas/DATA/estrutura_tabela_cliente%2002.png)
![CLIENTE - Parte 3](PRINTS/Estrutura%20das%20Tabelas/DATA/estrutura_tabela_cliente%2003.png)
![CLIENTE - Definition](PRINTS/Estrutura%20das%20Tabelas/DEFINITION/sql_definition_of_cliente.png)

</details>

<details>
<summary>Estrutura da tabela PRODUTO</summary>

![PRODUTO - Parte 1](PRINTS/Estrutura%20das%20Tabelas/DATA/estrutura_tabela_produto%2001.png)
![PRODUTO - Parte 2](PRINTS/Estrutura%20das%20Tabelas/DATA/estrutura_tabela_produto%2002.png)
![PRODUTO - Definition](PRINTS/Estrutura%20das%20Tabelas/DEFINITION/sql_definition_of_produto.png)

</details>

<details>
<summary>Estrutura da tabela INSUMO</summary>

![INSUMO - Parte 1](PRINTS/Estrutura%20das%20Tabelas/DATA/estrutura_tabela_insumo%2001.png)
![INSUMO - Parte 2](PRINTS/Estrutura%20das%20Tabelas/DATA/estrutura_tabela_insumo%2002.png)
![INSUMO - Definition](PRINTS/Estrutura%20das%20Tabelas/DEFINITION/sql_definition_of_insumo.png)

</details>

<details>
<summary>Estrutura da tabela MAQUINARIO</summary>

![MAQUINARIO - Parte 1](PRINTS/Estrutura%20das%20Tabelas/DATA/estrutura_tabela_maquinario%2001.png)
![MAQUINARIO - Parte 2](PRINTS/Estrutura%20das%20Tabelas/DATA/estrutura_tabela_maquinario%2002.png)
![MAQUINARIO - Definition](PRINTS/Estrutura%20das%20Tabelas/DEFINITION/sql_definition_of_maquinario.png)

</details>

<details>
<summary>Estrutura da tabela CONTA_DE_USUARIO</summary>

![CONTA_DE_USUARIO](PRINTS/Estrutura%20das%20Tabelas/DATA/estrutura_tabela_conta_de_usuario%2001.png)
![CONTA_DE_USUARIO - Definition](PRINTS/Estrutura%20das%20Tabelas/DEFINITION/sql_definition_of_conta_de_usuario.png)

</details>

<details>
<summary>Estrutura da tabela VENDA</summary>

![VENDA - Parte 1](PRINTS/Estrutura%20das%20Tabelas/DATA/estrutura_tabela_venda%2001.png)
![VENDA - Parte 2](PRINTS/Estrutura%20das%20Tabelas/DATA/estrutura_tabela_venda%2002.png)
![VENDA - Definition](PRINTS/Estrutura%20das%20Tabelas/DEFINITION/sql_definition_of_venda.png)

</details>

<details>
<summary>Estrutura da tabela CLIENTE_TELEFONE</summary>

![CLIENTE_TELEFONE](PRINTS/Estrutura%20das%20Tabelas/DATA/estrutura_tabela_cliente_telefone%2001.png)
![CLIENTE_TELEFONE - Definition](PRINTS/Estrutura%20das%20Tabelas/DEFINITION/sql_definition_of_cliente_telefone.png)

</details>

<details>
<summary>Estrutura da tabela VENDA_PRODUTO</summary>

![VENDA_PRODUTO](PRINTS/Estrutura%20das%20Tabelas/DATA/estrutura_tabela_venda_produto%2001.png)
![VENDA_PRODUTO - Definition](PRINTS/Estrutura%20das%20Tabelas/DEFINITION/sql_definition_of_venda_produto.png)

</details>

<details>
<summary>Estrutura da tabela PRODUTO_INSUMO</summary>

![PRODUTO_INSUMO](PRINTS/Estrutura%20das%20Tabelas/DATA/estrutura_tabela_produto_insumo%2001.png)
![PRODUTO_INSUMO - Definition](PRINTS/Estrutura%20das%20Tabelas/DEFINITION/sql_definition_of_produto_insumo.png)

</details>

<details>
<summary>Estrutura da tabela INSUMO_MAQUINARIO</summary>

![INSUMO_MAQUINARIO](PRINTS/Estrutura%20das%20Tabelas/DATA/estrutura_tabela_insumo_maquinario%2001.png)
![INSUMO_MAQUINARIO - Definition](PRINTS/Estrutura%20das%20Tabelas/DEFINITION/sql_definition_of_insumo_maquinario.png)

</details>

[Arquivo editável da Modelagem Física SQL - CRIAÇÃO DE TABELAS](CODIGOS_SQL/criacao_tabelas.sql)

# 5. DADOS

Para mostrar o funcionamento do banco de dados, as tabelas foram preenchidas com dados genéricos fictícios, fornecidos com ajuda da IA ChatGPT para facilitar o preenchimento das tabelas, seguindo o requisito mínimo de 500 registros. Os dados são coerentes com o cenário sendo trabalhado.
Abaixo,  estão disponibilizados: quantidade de registros em Markdown, imagens do supabase mostrando os códigos utilizados para inserção dos dados, o arquivo .sql que contém os códigos de inserção, Imagens mostrando a quantidade de registros cadastrados em cada tabela, incluindo o total geral e o arquivo .sql que contém o código para conferir o total de dados.

- OBSERVAÇÃO: Os valores de senha_hash são marcadores fictícios de teste, não hashes válidos nem uma implementação real de autenticação.

| TABELA | REGISTROS |
|---|---|
| CLIENTE | 500 |
| CONTA_DE_USUARIO | 500 |
| VENDA	| 750 |
| PRODUTO | 500 |
| INSUMO | 500 |
| MAQUINARIO | 500 |
| CLIENTE_TELEFONE | 650 |
| VENDA_PRODUTO	| 1.500 |
| PRODUTO_INSUMO | 1.500 |
| INSUMO_MAQUINARIO	| 1.500 |
| TOTAL GERAL | 8.400 |

<details>
<summary>Códigos para Inserção de Dados</summary>

![INSERCAO_DADOS - Parte 1](PRINTS/Inserção%20dos%20Dados/insercao_dados%2001.png)
![INSERCAO_DADOS - Parte 2](PRINTS/Inserção%20dos%20Dados/insercao_dados%2002.png)
![INSERCAO_DADOS - Parte 3](PRINTS/Inserção%20dos%20Dados/insercao_dados%2003.png)
![INSERCAO_DADOS - Parte 4](PRINTS/Inserção%20dos%20Dados/insercao_dados%2004.png)
![INSERCAO_DADOS - Parte 5](PRINTS/Inserção%20dos%20Dados/insercao_dados%2005.png)
![INSERCAO_DADOS - Parte 6](PRINTS/Inserção%20dos%20Dados/insercao_dados%2006.png)
![INSERCAO_DADOS - Parte 7](PRINTS/Inserção%20dos%20Dados/insercao_dados%2007.png)
![INSERCAO_DADOS - Parte 8](PRINTS/Inserção%20dos%20Dados/insercao_dados%2008.png)
![INSERCAO_DADOS - Parte 9](PRINTS/Inserção%20dos%20Dados/insercao_dados%2009.png)
![INSERCAO_DADOS - Parte 10](PRINTS/Inserção%20dos%20Dados/insercao_dados%2010.png)
![INSERCAO_DADOS - Parte 11](PRINTS/Inserção%20dos%20Dados/insercao_dados%2011.png)
![INSERCAO_DADOS - Parte 12](PRINTS/Inserção%20dos%20Dados/insercao_dados%2012.png)
![INSERCAO_DADOS - Parte 13](PRINTS/Inserção%20dos%20Dados/insercao_dados%2013.png)
![INSERCAO_DADOS - Parte 14](PRINTS/Inserção%20dos%20Dados/insercao_dados%2014.png)
![INSERCAO_DADOS - Parte 15](PRINTS/Inserção%20dos%20Dados/insercao_dados%2015.png)
![INSERCAO_DADOS - Parte 16](PRINTS/Inserção%20dos%20Dados/insercao_dados%2016.png)
![INSERCAO_DADOS - Parte 17](PRINTS/Inserção%20dos%20Dados/insercao_dados%2017.png)
![INSERCAO_DADOS - Parte 18](PRINTS/Inserção%20dos%20Dados/insercao_dados%2018.png)
![INSERCAO_DADOS - Parte 19](PRINTS/Inserção%20dos%20Dados/insercao_dados%2019.png)
![INSERCAO_DADOS - Parte 20](PRINTS/Inserção%20dos%20Dados/insercao_dados%2020.png)
![INSERCAO_DADOS - Parte 21](PRINTS/Inserção%20dos%20Dados/insercao_dados%2021.png)
![INSERCAO_DADOS - Parte 22](PRINTS/Inserção%20dos%20Dados/insercao_dados%2022.png)
![INSERCAO_DADOS - Parte 23](PRINTS/Inserção%20dos%20Dados/insercao_dados%2023.png)
![INSERCAO_DADOS - Parte 24](PRINTS/Inserção%20dos%20Dados/insercao_dados%2024.png)

</details>

[Arquivo editável da Modelagem Física SQL - INSERÇÃO DOS DADOS](CODIGOS_SQL/insercao_dados.sql)

<details>
<summary>Quantidade de dados</summary>

![QUANTIDADE_DADOS - Parte 1](PRINTS/Quantidade%20total%20dos%20Dados/quantidade_dados%2001.png)
![QUANTIDADE_DADOS - Parte 2](PRINTS/Quantidade%20total%20dos%20Dados/quantidade_dados%2002.png)
![QUANTIDADE_DADOS - Parte 3](PRINTS/Quantidade%20total%20dos%20Dados/quantidade_dados%2003.png)

</details>

[Arquivo editável da Modelagem Física SQL - QUANTIDADE TOTAL DOS DADOS](CODIGOS_SQL/quantidade_dados.sql)

# 6. CRUD — INSERT, SELECT, UPDATE E DELETE

O CRUD representa quatro operações básicas utilizadas para manipular informações em um banco de dados: inserir, consultar, atualizar e excluir registros.
A tabela PRODUTO foi utilizada para demonstrar o funcionamento dessas quatro operações, diretamente no Supabase. Assim, é possível verificar como o sistema permite cadastrar novos produtos, consultar suas informações, modificar seus dados e realizar sua exclusão.

- Originalmente havia 500 produtos registrados. Durante um primeiro teste, foi criado o registro 501, mas então foi excluído para que possamos repetir as operações do começo, assim gerando o registro 502.

A seguir, estão imagens mostrando os códigos INSERT, SELECT, UPDATE e DELETE utilizados no Supabase, além do arquivo .sql:

<details>
<summary>CRUD - Operações com um Produto</summary>

![CRUD - Insert](PRINTS/CRUD/crud_operacao_produto%2001.png)
![CRUD - Select](PRINTS/CRUD/crud_operacao_produto%2002.png)
![CRUD - Update](PRINTS/CRUD/crud_operacao_produto%2003.png)
![CRUD - Delete - Executando](PRINTS/CRUD/crud_operacao_produto%2004.png)
![CRUD - Delete - Executado; mostrando os 500 produtos originais](PRINTS/CRUD/crud_operacao_produto%2005.png)

</details>

[Arquivo editável da Modelagem Física SQL - CRUD](CODIGOS_SQL/crud.sql)

# 7. RELATÓRIOS

Foram realizadas dez consultas SQL no Supabase, com o objetivo de apresentar informações relevantes sobre o funcionamento do projeto. As consultas utilizam os comandos SELECT, WHERE, ORDER BY e JOIN, permitindo pesquisar, filtrar, organizar e relacionar informações armazenadas nas diferentes tabelas do banco de dados.
A seguir, estão os 10 relatórios, seus códigos e objetivos. Os relatórios foram feitos com ajuda da IA ChatGPT, para agilizar a criação dos códigos e revisar os resultados.

### Relatório 1 — Vendas por cliente

Consultar as vendas realizadas, mostrando quem foi o cliente, a data, o status e a forma de pagamento. Não inclui vendas canceladas.

[Arquivo editável da Modelagem Física SQL - RELATÓRIO 1](CODIGOS_SQL/RELATORIOS/relatorio_01.sql)

### Relatório 2 — Produtos com estoque baixo

Identificar produtos que possuem cinco unidades ou menos disponíveis e quais insumos são utilizados na fabricação deles.

[Arquivo editável da Modelagem Física SQL - RELATÓRIO 2](CODIGOS_SQL/RELATORIOS/relatorio_02.sql)

### Relatório 3 — Maquinários em manutenção

Identificar quais máquinas estão em manutenção e consultar os insumos associados a elas.

[Arquivo editável da Modelagem Física SQL - RELATÓRIO 3](CODIGOS_SQL/RELATORIOS/relatorio_03.sql)

### Relatório 4 — Valor total das vendas

Agora vamos aproveitar uma característica importante do modelo: valor_total é um atributo derivado. Como não fica armazenado diretamente na tabela VENDA, ele é calculado usando os produtos de cada venda.
Fórmula utilizada: Valor Total = Soma (Quantidade × Preço Unitário) − Desconto

[Arquivo editável da Modelagem Física SQL - RELATÓRIO 4](CODIGOS_SQL/RELATORIOS/relatorio_04.sql)

### Relatório 5 — Clientes com mais vendas

Descobrir quais clientes realizaram mais compras. Não inclui vendas canceladas.

[Arquivo editável da Modelagem Física SQL - RELATÓRIO 5](CODIGOS_SQL/RELATORIOS/relatorio_05.sql)

### Relatório 6 — Produtos mais vendidos

Descobrir quais produtos tiveram maior quantidade de unidades vendidas e quanto renderam.

[Arquivo editável da Modelagem Física SQL - RELATÓRIO 6](CODIGOS_SQL/RELATORIOS/relatorio_06.sql)

### Relatório 7 — Insumos utilizados na fabricação

Consultar os insumos da categoria TECIDOS, identificando quantos produtos utilizam cada um e a quantidade total consumida na fabricação. A quantidade total representa a soma das quantidades previstas para fabricar uma unidade de cada produto associado ao insumo, não o consumo real de uma produção já realizada.

[Arquivo editável da Modelagem Física SQL - RELATÓRIO 7](CODIGOS_SQL/RELATORIOS/relatorio_07.sql)

### Relatório 8 — Clientes com contas ativas

Consultar quais clientes possuem contas ativas no sistema.

[Arquivo editável da Modelagem Física SQL - RELATÓRIO 8](CODIGOS_SQL/RELATORIOS/relatorio_08.sql)

### Relatório 9 — Vendas por forma de pagamento

Descobrir quantas vendas foram registradas em cada forma de pagamento e qual o valor total dos produtos associados a elas. Esta consulta considera todas as vendas registradas, inclusive as canceladas.

[Arquivo editável da Modelagem Física SQL - RELATÓRIO 9](CODIGOS_SQL/RELATORIOS/relatorio_09.sql)

### Relatório 10 — Insumos utilizados pelos maquinários

Consultar os insumos da categoria LINHAS, verificando a quantidade disponível no estoque e quantos maquinários utilizam cada um.

[Arquivo editável da Modelagem Física SQL - RELATÓRIO 10](CODIGOS_SQL/RELATORIOS/relatorio_10.sql)

Com a conclusão deste projeto, foram realizadas as etapas de planejamento, modelagem e implementação do banco de dados do Ateliê da Rê. O trabalho permitiu aplicar os conhecimentos de Modelagem de Banco de Dados, utilizando SQL para a criação das tabelas, inserção de dados, operações CRUD e desenvolvimento de consultas.

Todos os arquivos, diagramas e registros da implementação estão organizados neste repositório.