SELECT
    p.id_produto,
    p.nome_produto,
    p.categoria_produto,
    SUM(vp.quantidade) AS unidades_vendidas,
    SUM(vp.quantidade * vp.preco_unitario) AS valor_arrecadado
FROM produto p
JOIN venda_produto vp
    ON p.id_produto = vp.id_produto
JOIN venda v
    ON vp.id_venda = v.id_venda
WHERE v.status_venda <> 'CANCELADA'
GROUP BY
    p.id_produto,
    p.nome_produto,
    p.categoria_produto
ORDER BY
    unidades_vendidas DESC,
    valor_arrecadado DESC
LIMIT 20;