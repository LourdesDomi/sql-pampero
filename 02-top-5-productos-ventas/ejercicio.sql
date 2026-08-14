SELECT TOP 5 p.NombreProducto, SUM(dp.Cantidad * dp.PrecioUnitario * (1 - dp.Descuento)) AS ImporteTotal
FROM Productos p
JOIN [Detalles Pedido] dp
	ON p.IDProducto = dp.IDProducto
GROUP BY p.IDProducto, p.NombreProducto
ORDER BY ImporteTotal DESC;