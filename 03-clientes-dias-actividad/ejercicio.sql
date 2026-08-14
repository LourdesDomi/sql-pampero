SELECT c.NombreEmpresa,
	   MIN(p.FechaPedido) as PrimerPedido,
	   MAX(p.FechaPedido) as UltimoPedido, 
	   DATEDIFF(DAY,MIN(p.FechaPedido),MAX(p.FechaPedido)) AS DiasActividad
FROM Clientes c
JOIN Pedidos p
	ON c.IDCliente = p.IDCliente
GROUP BY c.IDCliente, c.NombreEmpresa
HAVING COUNT(*) > 1
ORDER BY DiasActividad DESC;