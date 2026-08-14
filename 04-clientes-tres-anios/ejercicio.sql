SELECT c.IDCliente, c.NombreEmpresa,
	   COUNT(DISTINCT YEAR(p.FechaPedido)) as CantidadAnios
FROM Clientes c
JOIN Pedidos p
	ON c.IDCliente = p.IDCliente
GROUP BY c.IDCliente, c.NombreEmpresa
HAVING COUNT(DISTINCT YEAR(p.FechaPedido)) >= 3
ORDER BY CantidadAnios DESC;