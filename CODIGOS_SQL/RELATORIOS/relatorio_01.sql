SELECT
    v.id_venda,
    c.nome,
    v.data_venda,
    v.status_venda,
    v.forma_pagamento,
    v.desconto
FROM venda v
JOIN cliente c
    ON v.id_cliente = c.id_cliente
WHERE v.status_venda <> 'CANCELADA'
ORDER BY v.data_venda DESC, v.id_venda
LIMIT 20;