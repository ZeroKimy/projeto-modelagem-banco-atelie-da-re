INSERT INTO cliente (
    nome,
    data_nascimento,
    cpf,
    email,
    logradouro,
    numero,
    complemento,
    bairro,
    cidade,
    estado,
    cep
)
SELECT
    'Cliente Ficticio ' || LPAD(n::TEXT, 3, '0'),

    DATE '1970-01-01' + ((n * 37) % 10000),

    LPAD((90000000000 + n)::TEXT, 11, '0'),

    'cliente' || LPAD(n::TEXT, 3, '0') || '@example.com',

    CASE (n % 5)
        WHEN 0 THEN 'Rua das Costuras'
        WHEN 1 THEN 'Avenida Central'
        WHEN 2 THEN 'Rua das Flores'
        WHEN 3 THEN 'Rua do Comercio'
        ELSE 'Travessa das Artes'
    END,

    n::TEXT,

    CASE
        WHEN n % 4 = 0 THEN NULL
        ELSE 'Casa ' || ((n % 50) + 1)::TEXT
    END,

    'Bairro ' || LPAD(((n - 1) % 15 + 1)::TEXT, 2, '0'),

    CASE (n % 5)
        WHEN 0 THEN 'Uberlandia'
        WHEN 1 THEN 'Franca'
        WHEN 2 THEN 'Campinas'
        WHEN 3 THEN 'Ribeirao Preto'
        ELSE 'Sao Paulo'
    END,

    CASE (n % 5)
        WHEN 0 THEN 'MG'
        ELSE 'SP'
    END,

    LPAD((90000000 + n)::TEXT, 8, '0')

FROM generate_series(1, 500) AS n

ON CONFLICT (cpf) DO NOTHING;




WITH dados AS (
    SELECT
        n,

        CASE (n % 5)
            WHEN 0 THEN 'Bolsas'
            WHEN 1 THEN 'Necessaires'
            WHEN 2 THEN 'Estojos'
            WHEN 3 THEN 'Carteiras'
            ELSE 'Decoracao'
        END AS categoria,

        CASE (n % 5)
            WHEN 0 THEN 'Bolsa artesanal'
            WHEN 1 THEN 'Necessaire artesanal'
            WHEN 2 THEN 'Estojo artesanal'
            WHEN 3 THEN 'Carteira artesanal'
            ELSE 'Peca decorativa artesanal'
        END AS tipo_produto

    FROM generate_series(1, 500) AS serie(n)
)

INSERT INTO produto (
    nome_produto,
    categoria_produto,
    descricao,
    preco_venda,
    status_produto,
    quantidade_disponivel
)
SELECT
    tipo_produto || ' modelo ' || LPAD(n::TEXT, 3, '0'),

    categoria,

    'Produto de costura criativa, confeccionado artesanalmente. Modelo de referencia '
        || LPAD(n::TEXT, 3, '0') || '.',

    (25 + ((n * 17) % 176) +
        ((n * 13) % 100)::NUMERIC / 100)::DECIMAL(10,2),

    CASE
        WHEN n % 10 = 0 THEN 'ESGOTADO'
        ELSE 'DISPONIVEL'
    END,

    CASE
        WHEN n % 10 = 0 THEN 0
        ELSE ((n * 7) % 25) + 1
    END

FROM dados d

WHERE NOT EXISTS (
    SELECT 1
    FROM produto p
    WHERE p.nome_produto =
        d.tipo_produto || ' modelo ' || LPAD(d.n::TEXT, 3, '0')
);




WITH dados AS (
    SELECT
        n,

        CASE (n % 5)
            WHEN 0 THEN 'TECIDOS'
            WHEN 1 THEN 'LINHAS'
            WHEN 2 THEN 'ZIPERES'
            WHEN 3 THEN 'BOTOES'
            ELSE 'AVIAMENTOS'
        END AS categoria,

        CASE (n % 5)
            WHEN 0 THEN 'Tecido de algodao'
            WHEN 1 THEN 'Cone de linha poliester'
            WHEN 2 THEN 'Ziper de nylon'
            WHEN 3 THEN 'Botao decorativo'
            ELSE 'Fita para costura'
        END AS nome_base,

        CASE (n % 5)
            WHEN 0 THEN 'METRO'
            WHEN 1 THEN 'CONE'
            WHEN 2 THEN 'UNIDADE'
            WHEN 3 THEN 'UNIDADE'
            ELSE 'METRO'
        END AS unidade

    FROM generate_series(1, 500) AS serie(n)
)

INSERT INTO insumo (
    nome_insumo,
    categoria_insumo,
    quantidade_atual,
    quantidade_minima,
    unidade_medida,
    custo_unitario,
    observacoes_insumo
)

SELECT
    nome_base || ' modelo ' || LPAD(n::TEXT, 3, '0'),

    categoria,

    ((n * 7) % 100 + 1)::DECIMAL(10,2),

    ((n % 5) + 1)::DECIMAL(10,2),

    unidade,

    CASE (n % 5)
        WHEN 0 THEN (18.00 + ((n * 7) % 350) / 100.0)
        WHEN 1 THEN (7.50 + ((n * 11) % 1000) / 100.0)
        WHEN 2 THEN (1.50 + ((n * 5) % 450) / 100.0)
        WHEN 3 THEN (0.20 + ((n * 3) % 180) / 100.0)
        ELSE (2.50 + ((n * 13) % 1000) / 100.0)
    END::DECIMAL(10,2),

    'Insumo ficticio para producao de costura criativa.'

FROM dados d

WHERE NOT EXISTS (
    SELECT 1
    FROM insumo i
    WHERE i.nome_insumo =
        d.nome_base || ' modelo ' || LPAD(d.n::TEXT, 3, '0')
);




WITH dados AS (
    SELECT
        n,

        CASE (n % 5)
            WHEN 0 THEN 'MAQUINA DE COSTURA RETA'
            WHEN 1 THEN 'OVERLOQUE'
            WHEN 2 THEN 'GALONEIRA'
            WHEN 3 THEN 'BORDADORA'
            ELSE 'MAQUINA DE COSTURA PORTATIL'
        END AS tipo,

        CASE (n % 5)
            WHEN 0 THEN 'Maquina de costura reta'
            WHEN 1 THEN 'Overloque'
            WHEN 2 THEN 'Galoneira'
            WHEN 3 THEN 'Bordadeira'
            ELSE 'Maquina portatil'
        END AS nome,

        CASE (n % 5)
            WHEN 0 THEN 'Singer'
            WHEN 1 THEN 'Brother'
            WHEN 2 THEN 'Janome'
            WHEN 3 THEN 'Elgin'
            ELSE 'Juki'
        END AS marca,

        DATE '2018-01-01' + ((n * 3) % 2500) AS aquisicao

    FROM generate_series(1, 500) AS serie(n)
)

INSERT INTO maquinario (
    nome_maquina,
    tipo_maquina,
    marca,
    modelo,
    numero_serie,
    data_aquisicao,
    observacoes_maquina,
    data_ultima_verificacao,
    status_funcionamento
)

SELECT
    nome || ' ' || LPAD(n::TEXT, 3, '0'),

    tipo,

    marca,

    'Modelo ' || LPAD(((n - 1) % 30 + 1)::TEXT, 3, '0'),

    'MAQ-' || LPAD(n::TEXT, 5, '0'),

    aquisicao,

    CASE
        WHEN n % 4 = 0 THEN NULL
        ELSE 'Equipamento ficticio para producao artesanal.'
    END,

    CASE
        WHEN n % 4 = 0 THEN NULL
        ELSE aquisicao + ((n % 180) + 1)
    END,

    CASE (n % 3)
        WHEN 0 THEN 'FUNCIONANDO'
        WHEN 1 THEN 'EM MANUTENÇÃO'
        ELSE 'INATIVA'
    END

FROM dados d

WHERE NOT EXISTS (
    SELECT 1
    FROM maquinario m
    WHERE m.numero_serie = 'MAQ-' || LPAD(d.n::TEXT, 5, '0')
);


INSERT INTO conta_de_usuario (
    nome_usuario,
    senha_hash,
    status_conta,
    id_cliente
)
SELECT
    'usuario_' || LPAD(c.id_cliente::TEXT, 3, '0'),
    'HASH_FICTICIO_SEM_USO_' || LPAD(c.id_cliente::TEXT, 3, '0'),
    CASE (c.id_cliente % 3)
        WHEN 0 THEN 'ATIVA'
        WHEN 1 THEN 'PENDENTE'
        ELSE 'DESATIVADA'
    END,
    c.id_cliente
FROM cliente c
WHERE NOT EXISTS (
    SELECT 1
    FROM conta_de_usuario ca
    WHERE ca.id_cliente = c.id_cliente
)
ON CONFLICT DO NOTHING;




WITH dados AS (
    SELECT
        n,
        ((n - 1) % 500) + 1 AS id_cliente
    FROM generate_series(1, 750) AS serie(n)
)
INSERT INTO venda (
    id_cliente,
    status_venda,
    data_venda,
    forma_pagamento,
    observacoes_venda,
    desconto
)
SELECT
    c.id_cliente,
    CASE (d.n % 5)
        WHEN 0 THEN 'PENDENTE'
        WHEN 1 THEN 'EM PREPARAÇÃO'
        WHEN 2 THEN 'ENVIADA'
        WHEN 3 THEN 'CONCLUÍDA'
        ELSE 'CANCELADA'
    END,
    CURRENT_DATE - ((d.n * 7) % 730),
    CASE (d.n % 5)
        WHEN 0 THEN 'PIX'
        WHEN 1 THEN 'CARTAO DE CREDITO'
        WHEN 2 THEN 'CARTAO DE DEBITO'
        WHEN 3 THEN 'DINHEIRO'
        ELSE 'TRANSFERENCIA'
    END,
    'Venda ficticia para atividade - registro '
        || LPAD(d.n::TEXT, 4, '0'),
    CASE (d.n % 4)
        WHEN 0 THEN 0.00
        WHEN 1 THEN 5.00
        WHEN 2 THEN 10.00
        ELSE 15.00
    END
FROM dados d
JOIN cliente c
    ON c.id_cliente = d.id_cliente
WHERE NOT EXISTS (
    SELECT 1
    FROM venda v
    WHERE v.observacoes_venda =
        'Venda ficticia para atividade - registro '
        || LPAD(d.n::TEXT, 4, '0')
);




WITH telefones AS (
    SELECT
        c.id_cliente,
        LPAD(
            ((c.id_cliente - 1) * 2 + t.numero)::TEXT,
            11,
            '0'
        ) AS telefone
    FROM cliente c
    CROSS JOIN LATERAL generate_series(
        1,
        CASE
            WHEN c.id_cliente <= 150 THEN 2
            ELSE 1
        END
    ) AS t(numero)
)
INSERT INTO cliente_telefone (
    id_cliente,
    telefone
)
SELECT
    t.id_cliente,
    t.telefone
FROM telefones t
WHERE NOT EXISTS (
    SELECT 1
    FROM cliente_telefone ct
    WHERE ct.id_cliente = t.id_cliente
      AND ct.telefone = t.telefone
)
ON CONFLICT DO NOTHING;




WITH itens AS (
    SELECT
        n,
        ((n + 1) / 2)::INT AS id_venda,
        (((n * 37 - 1) % 500) + 1)::INT AS id_produto
    FROM generate_series(1, 1500) AS serie(n)
)
INSERT INTO venda_produto (
    id_venda,
    id_produto,
    quantidade,
    preco_unitario
)
SELECT
    i.id_venda,
    i.id_produto,
    (i.n % 4) + 1,
    p.preco_venda
FROM itens i
JOIN produto p
    ON p.id_produto = i.id_produto
WHERE NOT EXISTS (
    SELECT 1
    FROM venda_produto vp
    WHERE vp.id_venda = i.id_venda
      AND vp.id_produto = i.id_produto
)
ON CONFLICT (id_venda, id_produto) DO NOTHING;




WITH componentes AS (
    SELECT
        n,
        (((n - 1) / 3) + 1)::INT AS id_produto,
        (((n * 37 - 1) % 500) + 1)::INT AS id_insumo
    FROM generate_series(1, 1500) AS serie(n)
)
INSERT INTO produto_insumo (
    id_produto,
    id_insumo,
    quantidade_utilizada
)
SELECT
    c.id_produto,
    c.id_insumo,
    ((c.n % 20) + 1)::DECIMAL / 10
FROM componentes c
JOIN produto p
    ON p.id_produto = c.id_produto
JOIN insumo i
    ON i.id_insumo = c.id_insumo
WHERE NOT EXISTS (
    SELECT 1
    FROM produto_insumo pi
    WHERE pi.id_produto = c.id_produto
      AND pi.id_insumo = c.id_insumo
)
ON CONFLICT (id_produto, id_insumo) DO NOTHING;




WITH utilizacoes AS (
    SELECT
        n,
        (((n - 1) / 3) + 1)::INT AS id_maquinario,
        (((n * 37 - 1) % 500) + 1)::INT AS id_insumo
    FROM generate_series(1, 1500) AS serie(n)
)
INSERT INTO insumo_maquinario (
    id_insumo,
    id_maquinario
)
SELECT
    u.id_insumo,
    u.id_maquinario
FROM utilizacoes u
JOIN insumo i
    ON i.id_insumo = u.id_insumo
JOIN maquinario m
    ON m.id_maquinario = u.id_maquinario
WHERE NOT EXISTS (
    SELECT 1
    FROM insumo_maquinario im
    WHERE im.id_insumo = u.id_insumo
      AND im.id_maquinario = u.id_maquinario
)
ON CONFLICT (id_insumo, id_maquinario) DO NOTHING;