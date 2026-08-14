SELECT
    c.NombreEmpresa,
    ISNULL(
        DATENAME(MONTH, MAX(p.FechaPedido)),
        'Sin Pedidos'
    ) AS MesUltimaOrden
FROM Clientes c
LEFT JOIN Pedidos p
    ON c.IDCliente = p.IDCliente
    AND YEAR(p.FechaPedido) = 2021
WHERE c.Pais = 'Francia'
GROUP BY c.IDCliente, c.NombreEmpresa
ORDER BY c.NombreEmpresa;