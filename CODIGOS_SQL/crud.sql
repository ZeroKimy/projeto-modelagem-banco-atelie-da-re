INSERT INTO produto (
    nome_produto,
    categoria_produto,
    descricao,
    preco_venda,
    quantidade_disponivel,
    status_produto
)
SELECT
    'Produto Teste CRUD 2026-11-25',
    'TESTE',
    'Registro temporario para demonstrar operacoes CRUD.',
    29.90,
    10,
    'DISPONIVEL'
WHERE NOT EXISTS (
    SELECT 1
    FROM produto
    WHERE nome_produto = 'Produto Teste CRUD 2026-11-25'
)
RETURNING *;



SELECT *
FROM produto
WHERE nome_produto = 'Produto Teste CRUD 2026-11-25';



UPDATE produto
SET
    preco_venda = 34.90,
    quantidade_disponivel = 15
WHERE nome_produto = 'Produto Teste CRUD 2026-11-25'
RETURNING *;



DELETE FROM produto
WHERE nome_produto = 'Produto Teste CRUD 2026-11-25'
RETURNING *;



SELECT COUNT(*) AS total_produtos
FROM produto;