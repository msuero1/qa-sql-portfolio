-- Consulta para obtener los clientes activos ordenados por nombre
SELECT id_cliente, nombre, correo
FROM clientes
WHERE estado = 'Activo'
ORDER BY nombre ASC;
