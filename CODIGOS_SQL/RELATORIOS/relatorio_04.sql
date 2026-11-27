SELECT
    v.id_venda,
    c.nome,
    v.data_venda,
    SUM(vp.quantidade * vp.preco_unitario) AS subtotal,
    v.desconto,
    SUM(vp.quantidade * vp.preco_unitario)
        - v.desconto AS valor_total
FROM venda v
JOIN cliente c
    ON v.id_cliente = c.id_cliente
JOIN venda_produto vp
    ON v.id_venda = vp.id_venda
WHERE v.status_venda <> 'CANCELADA'
GROUP BY
    v.id_venda,
    c.nome,
    v.data_venda,
    v.desconto
ORDER BY valor_total DESC
LIMIT 20;