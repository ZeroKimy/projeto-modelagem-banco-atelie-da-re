SELECT
    v.forma_pagamento,
    COUNT(DISTINCT v.id_venda) AS total_vendas,
    SUM(vp.quantidade) AS unidades_vendidas,
    SUM(vp.quantidade * vp.preco_unitario) AS valor_itens
FROM venda v
JOIN venda_produto vp
    ON v.id_venda = vp.id_venda
WHERE v.forma_pagamento IS NOT NULL
GROUP BY v.forma_pagamento
ORDER BY valor_itens DESC;