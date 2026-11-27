SELECT
    m.id_maquinario,
    m.nome_maquina,
    m.marca,
    m.modelo,
    m.status_funcionamento,
    m.data_ultima_verificacao,
    i.nome_insumo
FROM maquinario m
JOIN insumo_maquinario im
    ON m.id_maquinario = im.id_maquinario
JOIN insumo i
    ON im.id_insumo = i.id_insumo
WHERE m.status_funcionamento = 'EM MANUTENÇÃO'
ORDER BY m.data_ultima_verificacao DESC NULLS LAST
LIMIT 20;