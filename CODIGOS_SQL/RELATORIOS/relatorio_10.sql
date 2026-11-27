SELECT
    i.id_insumo,
    i.nome_insumo,
    i.quantidade_atual,
    i.quantidade_minima,
    i.unidade_medida,
    COUNT(DISTINCT m.id_maquinario) AS total_maquinarios
FROM insumo i
JOIN insumo_maquinario im
    ON i.id_insumo = im.id_insumo
JOIN maquinario m
    ON im.id_maquinario = m.id_maquinario
WHERE i.categoria_insumo = 'LINHAS'
GROUP BY
    i.id_insumo,
    i.nome_insumo,
    i.quantidade_atual,
    i.quantidade_minima,
    i.unidade_medida
ORDER BY
    i.quantidade_atual ASC,
    i.nome_insumo
LIMIT 20;