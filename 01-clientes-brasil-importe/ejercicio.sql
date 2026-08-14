SELECT c.NombreEmpresa, 
	   ISNULL(SUM(dp.Cantidad * dp.PrecioUnitario * (1 - dp.Descuento)), 0) as ImporteTotal
FROM Clientes c
LEFT JOIN Pedidos p
	ON c.IDCliente = p.IDCliente
LEFT JOIN [Detalles Pedido] dp
	ON p.IDPedido = dp.IDPedido
WHERE c.Pais = 'Brasil'
GROUP BY c.IDCliente, c.NombreEmpresa
ORDER BY ImporteTotal DESC;