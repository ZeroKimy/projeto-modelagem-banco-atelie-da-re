SELECT
    i.id_insumo,
    i.nome_insumo,
    i.categoria_insumo,
    i.unidade_medida,
    COUNT(DISTINCT p.id_produto) AS total_produtos,
    SUM(pi.quantidade_utilizada) AS consumo_total
FROM insumo i
JOIN produto_insumo pi
    ON i.id_insumo = pi.id_insumo
JOIN produto p
    ON pi.id_produto = p.id_produto
WHERE i.categoria_insumo = 'TECIDOS'
GROUP BY
    i.id_insumo,
    i.nome_insumo,
    i.categoria_insumo,
    i.unidade_medida
ORDER BY
    total_produtos DESC,
    consumo_total DESC
LIMIT 20;