USE EmpresaDB;

-- 1. Salario promedio de todos los empleados.
SELECT AVG(Salario) AS SalarioPromedio
FROM Empleado;

-- 2. Salario más alto y más bajo de la empresa.
SELECT MAX(Salario) AS SalarioMaximo, MIN(Salario) AS SalarioMinimo
FROM Empleado;

-- 3. Total de empleados registrados.
SELECT COUNT(*) AS TotalEmpleados
FROM Empleado;

-- 4. Suma de los salarios de la empresa.
SELECT SUM(Salario) AS TotalSalarios
FROM Empleado;

-- 5. Edad promedio de los empleados.
SELECT AVG(Edad) AS EdadPromedio
FROM Empleado;

-- 6. Cantidad de empleados por departamento.
SELECT DeptID, COUNT(*) AS CantidadEmpleados
FROM Empleado
GROUP BY DeptID;

-- 7. Salario promedio por departamento.
SELECT DeptID, AVG(Salario) AS SalarioPromedio
FROM Empleado
GROUP BY DeptID;

-- 8. Departamentos con más de 3 empleados.
SELECT DeptID, COUNT(*) AS CantidadEmpleados
FROM Empleado
GROUP BY DeptID
HAVING COUNT(*) > 3;

-- 9. Departamentos con salario promedio superior a $4.000.000.
SELECT DeptID, AVG(Salario) AS SalarioPromedio
FROM Empleado
GROUP BY DeptID
HAVING AVG(Salario) > 4000000;

-- 10. Salario más alto de cada departamento.
SELECT DeptID, MAX(Salario) AS SalarioMaximo
FROM Empleado
GROUP BY DeptID;

-- 11. Nombre, apellido y departamento de cada empleado.
SELECT e.Nombre, e.Apellido, d.NombreDepto
FROM Empleado e
INNER JOIN Departamento d ON e.DeptID = d.DeptID;

-- 12. Empleados del departamento de Tecnología.
SELECT e.Nombre, e.Apellido, d.NombreDepto
FROM Empleado e
INNER JOIN Departamento d ON e.DeptID = d.DeptID
WHERE d.NombreDepto = 'Tecnologia';

-- 13. Nombre de cada departamento y cantidad de empleados.
SELECT d.NombreDepto, COUNT(e.EmpID) AS CantidadEmpleados
FROM Departamento d
LEFT JOIN Empleado e ON d.DeptID = e.DeptID
GROUP BY d.DeptID, d.NombreDepto;

-- 14. Empleados que trabajan en el edificio principal.
SELECT e.Nombre, e.Apellido, d.NombreDepto, d.Ubicacion
FROM Empleado e
INNER JOIN Departamento d ON e.DeptID = d.DeptID
WHERE d.Ubicacion LIKE '%Edificio principal%';

-- 15. Empleados por departamento y salario de mayor a menor.
SELECT d.NombreDepto, CONCAT(e.Nombre, ' ', e.Apellido) AS NombreCompleto,
       e.Salario
FROM Empleado e
INNER JOIN Departamento d ON e.DeptID = d.DeptID
ORDER BY d.NombreDepto DESC, e.Salario DESC;

-- 16. Empleados que ganan más que el promedio de la empresa.
SELECT Nombre, Apellido, Salario
FROM Empleado
WHERE Salario > (SELECT AVG(Salario) FROM Empleado);

-- 17. Empleados con el salario más alto de la empresa.
SELECT Nombre, Apellido, Salario
FROM Empleado
WHERE Salario = (SELECT MAX(Salario) FROM Empleado);

-- 18. Empleados que ganan más que el promedio de su departamento.
SELECT e.Nombre, e.Apellido, e.DeptID, e.Salario
FROM Empleado e
WHERE e.Salario > (
    SELECT AVG(Salario)
    FROM Empleado
    WHERE DeptID = e.DeptID
);

-- 19. Departamentos con la mayor cantidad de empleados.
SELECT d.NombreDepto, COUNT(e.EmpID) AS CantidadEmpleados
FROM Departamento d
INNER JOIN Empleado e ON d.DeptID = e.DeptID
GROUP BY d.DeptID, d.NombreDepto
HAVING COUNT(e.EmpID) = (
    SELECT MAX(Cantidad)
    FROM (
        SELECT COUNT(*) AS Cantidad
        FROM Empleado
        GROUP BY DeptID
    ) AS Totales
);
