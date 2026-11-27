SELECT
    c.id_cliente,
    c.nome,
    COUNT(v.id_venda) AS total_vendas,
    MAX(v.data_venda) AS venda_mais_recente
FROM cliente c
JOIN venda v
    ON c.id_cliente = v.id_cliente
WHERE v.status_venda <> 'CANCELADA'
GROUP BY
    c.id_cliente,
    c.nome
ORDER BY
    total_vendas DESC,
    venda_mais_recente DESC
LIMIT 20;