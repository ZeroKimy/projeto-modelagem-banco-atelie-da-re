WITH contagens AS (
    SELECT 'CLIENTE' AS tabela, COUNT(*) AS quantidade FROM cliente
    UNION ALL
    SELECT 'CONTA_DE_USUARIO', COUNT(*) FROM conta_de_usuario
    UNION ALL
    SELECT 'VENDA', COUNT(*) FROM venda
    UNION ALL
    SELECT 'PRODUTO', COUNT(*) FROM produto
    UNION ALL
    SELECT 'INSUMO', COUNT(*) FROM insumo
    UNION ALL
    SELECT 'MAQUINARIO', COUNT(*) FROM maquinario
    UNION ALL
    SELECT 'CLIENTE_TELEFONE', COUNT(*) FROM cliente_telefone
    UNION ALL
    SELECT 'VENDA_PRODUTO', COUNT(*) FROM venda_produto
    UNION ALL
    SELECT 'PRODUTO_INSUMO', COUNT(*) FROM produto_insumo
    UNION ALL
    SELECT 'INSUMO_MAQUINARIO', COUNT(*) FROM insumo_maquinario
),
resultado AS (
    SELECT tabela, quantidade, 0 AS ordem
    FROM contagens

    UNION ALL

    SELECT 'TOTAL GERAL', SUM(quantidade), 1
    FROM contagens
)
SELECT tabela, quantidade
FROM resultado
ORDER BY ordem, tabela;