SELECT
    p.id_produto,
    p.nome_produto,
    p.quantidade_disponivel,
    p.status_produto,
    i.nome_insumo,
    pi.quantidade_utilizada
FROM produto p
JOIN produto_insumo pi
    ON p.id_produto = pi.id_produto
JOIN insumo i
    ON pi.id_insumo = i.id_insumo
WHERE p.quantidade_disponivel <= 5
ORDER BY p.quantidade_disponivel ASC, p.nome_produto
LIMIT 20;