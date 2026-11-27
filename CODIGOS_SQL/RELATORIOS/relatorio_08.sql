SELECT
    c.id_cliente,
    c.nome,
    ca.id_conta,
    ca.nome_usuario,
    ca.status_conta,
    ca.data_criacao
FROM cliente c
JOIN conta_de_usuario ca
    ON c.id_cliente = ca.id_cliente
WHERE ca.status_conta = 'ATIVA'
ORDER BY c.id_cliente ASC
LIMIT 20;