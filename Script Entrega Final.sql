CREATE DATABASE Gestion_del_personal;

CREATE TABLE EMPLEADO (
    EmpID INT PRIMARY KEY,
    Nombre VARCHAR(45),
    Apellido VARCHAR(45),
    Edad INT,
    Fecha_de_inicio DATE,
    Estado_Empleado_ID INT,
    Tipo_Empleado_ID INT,
    Desempeño_ID INT,
    Sector_ID INT
);

CREATE TABLE HISTORIA_SALARIAL (
    Registro_ID INT PRIMARY KEY AUTO_INCREMENT,
    EmpID INT,
    Fecha_Cambio DATE,
    Salario_Anterior INT,
    Salario_Nuevo INT,
	FOREIGN KEY (EmpID) REFERENCES Empleado(EmpID)
);
INSERT INTO EMPLEADO (EmpID, Nombre, Apellido, Edad, Fecha_de_inicio, Estado_Empleado_ID, Tipo_Empleado_ID, Desempeño_ID, Sector_ID) VALUES
(1, 'Pablo', 'Hernandez', 25, '2020-04-30', 1, 1, 1, 1),
(2, 'Pedro', 'Jimenez', 30, '2022-01-20', 1, 1, 2, 2),
(3, 'Ezequiel', 'Barrera', 23, '2022-04-23', 1, 3, 1, 1),
(4, 'Lucas', 'Gonzalez', 38, '2022-06-16', 3, 1, 4, 2),
(5, 'Manuel', 'Fernandez', 25, '2022-02-23', 1, 2, 3, 3),
(6, 'Lara', 'Lase', 27, '2022-08-13', 1, 2, 2, 2),
(7, 'Camila', 'Centurion', 46, '2022-11-04', 1, 1, 1, 3),
(8, 'Sofia', 'Bogado', 46, '2023-08-06', 2, 2, 3, 3),
(9, 'Julian', 'Cialceta', 24, '2020-08-06', 1, 3, 1, 5),
(10, 'Julieta', 'Lopez', 24, '2022-07-21', 1, 1, 2, 4),
(11, 'Roman', 'Sosa', 46, '2020-10-18', 1, 3, 1, 2),
(12, 'Guadalupe', 'Vera', 62, '2020-09-11', 1, 2, 1, 4),
(13, 'Lucia', 'Gonzalez', 33, '2020-12-31', 1, 1, 2, 1),
(14, 'Luciano', 'Trota', 30, '2019-02-01', 4, 1, 1, 3),
(15, 'Maria', 'Rios', 30, '2021-06-10', 1, 1, 4, 5),
(16, 'Karen', 'Mazola', 64, '2021-02-20', 1, 1, 2, 1),
(17, 'Victoria', 'Reyes', 30, '2020-09-07', 1, 3, 1, 3),
(18, 'Luis', 'Bolaños', 60, '2020-09-15', 1, 2, 2, 2),
(19, 'Juan', 'Barbuto', 19, '2021-02-25', 4, 2, 1, 5),
(20, 'Leonel', 'Carreras', 59, '2024-07-20', 1, 1, 1, 3);

INSERT INTO HISTORIA_SALARIAL (Registro_ID, EmpID, Fecha_Cambio, Salario_Anterior, Salario_Nuevo)
VALUES
(1, 1, '2021-04-30', 55000, 60000),
(2, 3, '2023-04-23', 50000, 55000),
(3, 5, '2022-02-23', 58000, 62000),
(4, 6, '2023-08-13', 62000, 68000),
(5, 7, '2023-11-04', 54000, 59000),
(6, 9, '2021-08-06', 48000, 53000),
(7, 10, '2023-07-21', 65000, 70000),
(8, 11, '2021-10-18', 72000, 78000),
(9, 12, '2021-09-11', 68000, 73000),
(10, 13, '2021-12-31', 60000, 65000),
(11, 16, '2022-02-20', 85000, 90000),
(12, 17, '2021-09-07', 52000, 57000),
(13, 18, '2021-09-15', 70000, 75000),
(14, 20, '2025-07-20', 68000, 73000);

CREATE TABLE ESTADO_EMPLEADO (
    Estado_Empleado_ID INT PRIMARY KEY,
    Estado_Empleado VARCHAR(45),
    Motivo_General VARCHAR(45),
    Impacto_Retencion VARCHAR(45)
);


INSERT INTO ESTADO_EMPLEADO (Estado_Empleado_ID, Estado_Empleado, Motivo_General, Impacto_Retencion) 
VALUES
(1, 'Activo', 'Activo', 'Retenido'),
(2, 'Despido voluntario', 'No Activo', 'Churn'),
(3, 'Despedido con causa', 'No Activo', 'Churn'),
(4, 'Permiso de ausencia', 'Activo', 'Temporal');

ALTER TABLE EMPLEADO
ADD CONSTRAINT FK_Empleado_Estado FOREIGN KEY (Estado_Empleado_ID) REFERENCES Estado_Empleado(Estado_Empleado_ID);

CREATE TABLE TIPO_EMPLEADO (
    Tipo_Empleado_ID INT PRIMARY KEY,
    Tipo_Empleado VARCHAR(45),
    Costo_Asociado VARCHAR(45),
    Nivel_Compromiso VARCHAR(45),
    Estabilidad VARCHAR(45)
);

INSERT INTO TIPO_EMPLEADO (Tipo_Empleado_ID, Tipo_Empleado, Costo_Asociado, Nivel_Compromiso, Estabilidad) 
VALUES
(1, 'Tiempo Parcial', 'Variable', 'Medio', 'Permanente' ),
(2, 'Contrato', 'Variable', 'Bajo', 'Temportal'),
(3, 'Tiempo completo', 'Fijo', 'Alto', 'Permanente');

ALTER TABLE EMPLEADO ADD CONSTRAINT FK_Estado_Empleado
FOREIGN KEY (Estado_Empleado_ID)
REFERENCES Estado_Empleado(Estado_Empleado_ID);


CREATE TABLE DESEMPEÑO (
    Desempeño_ID INT PRIMARY KEY,
    Desempeño VARCHAR(45),
    Categoria VARCHAR(45),
    Accion_RRHH VARCHAR(45)
);

INSERT INTO DESEMPEÑO (Desempeño_ID, Desempeño, Categoria, Accion_RRHH) 
VALUES
(1, 'Cumple totalmente', 'Alto', 'Retener'),
(2, 'Necesita mejorar', 'Medio', 'Capacitar'),
(3, 'Supera las expectativas', 'Alto', 'Retener'),
(4, 'Plan de mejora de desempeño', 'Bajo', 'Supervisar');

ALTER TABLE EMPLEADO
ADD CONSTRAINT FK_Empleado_Desempeño
FOREIGN KEY (Desempeño_ID)
REFERENCES DESEMPEÑO(Desempeño_ID);

CREATE TABLE SECTOR (
    Sector_ID INT PRIMARY KEY,
    Sector VARCHAR(45),
    Tipo_de_Negocio VARCHAR(45),
    Importancia_Estrategica VARCHAR(45)
);

INSERT INTO SECTOR (Sector_ID, Sector, Tipo_de_Negocio, Importancia_Estrategica) 
VALUES
(1, 'Ventas', 'Operacional', 'Alta'),
(2, 'Produccion', 'Operacional', 'Alta'),
(3, 'IT/IS', 'Corporativo', 'Media'),
(4, 'Oficina Ejecutiva', 'Corporativo', 'Alta'),
(5, 'Administracion', 'Corporativo', 'Media');

ALTER TABLE EMPLEADO
ADD CONSTRAINT FK_Empleado_Sector
FOREIGN KEY (Sector_ID)
REFERENCES Sector(Sector_ID);

CREATE TABLE CAPACITACION (
    Capacitacion_ID INT PRIMARY KEY,
    Nombre_Capacitacion VARCHAR(45),
    Duracion_Horas INT,
    Tipo_Habilidad_Asociada VARCHAR(45)
);
INSERT INTO CAPACITACION (Capacitacion_ID, Nombre_Capacitacion, Duracion_Horas, Tipo_Habilidad_Asociada) 
VALUES
(101, 'Liderazgo y Gestión de Equipos', 16, 'Blanda'),
(102, 'Bases de Datos SQL', 24, 'Tecnica'),
(103, 'Negociación Avanzada', 8, 'Blanda'),
(104, 'Manejo de Python', 30, 'Tecnica'),
(105, 'Protocolo Corporativo', 10, 'Blanda');



CREATE TABLE EMPLEADO_CAPACITACION (
    EmpID INT,
    Capacitacion_ID INT,
    Fecha_de_Asistencia DATE,
    CONSTRAINT PK_Empleado_Capacitacion PRIMARY KEY (EmpID, Capacitacion_ID),
	CONSTRAINT FK_EmpID FOREIGN KEY (EmpID) REFERENCES Empleado(EmpID),
    CONSTRAINT FK_CapacitacionID FOREIGN KEY (Capacitacion_ID) REFERENCES Capacitacion(Capacitacion_ID)
);

INSERT INTO EMPLEADO_CAPACITACION (EmpID, Capacitacion_ID, Fecha_de_Asistencia) VALUES
(2, 102, '2023-06-05'),
(4, 104, '2024-03-01'),
(5, 101, '2024-05-16'),
(6, 101, '2025-03-07'),
(8, 103, '2024-09-20'),
(14, 102, '2020-05-10'),
(15, 104, '2022-08-06'),
(19, 103, '2023-03-04');

CREATE TABLE Evaluacion_Desempeño (
    Evaluacion_ID INT PRIMARY KEY,
    EmpID INT NOT NULL,
    Puntuacion_General DECIMAL(4,2),
  Comentarios_Evaluador VARCHAR(255)
  );
  
  INSERT INTO evaluacion_desempeño (Evaluacion_ID, EmpID, Puntuacion_General, Comentarios_Evaluador)
VALUES
(1, 2, 7.20, 'Cumple con los objetivos. Necesita mejorar la comunicación en equipo.'),
(2, 4, 6.50, 'Requiere capacitación en habilidades técnicas específicas.'),
(3, 5, 8.90, 'Muy buen trabajo. Aportes significativos a los proyectos.'),
(4, 6, 7.80, 'Desempeño sólido. Oportunidad de desarrollo en liderazgo.'),
(5, 8, 6.00, 'Bajo desempeño. Se ha iniciado un plan de mejora.'),
(6, 14, 8.10, 'Contribución valiosa. Podría asumir más responsabilidades.'),
(7, 15, 7.50, 'Estable y confiable. Cumple con todos los plazos.'),
(8, 19, 6.90, 'Necesita atención en la gestión del tiempo.');

ALTER TABLE evaluacion_desempeño
ADD CONSTRAINT fk_empleado
FOREIGN KEY (EmpID) REFERENCES Empleado(EmpID);

CREATE TABLE Beneficios (
    Beneficio_ID INT PRIMARY KEY,
    EmpID INT NOT NULL,
    Tipo_Beneficio VARCHAR(45),
    Fecha_Inscripcion DATE,
    Estado_Beneficio VARCHAR(45)
    );
    
INSERT INTO Beneficios (Beneficio_ID, EmpID, Tipo_Beneficio, Fecha_Inscripcion, Estado_Beneficio)
VALUES
(1, 1, 'Seguro de Salud', '2020-05-05', 'Activo'),
(2, 1, 'Plan de Pensiones', '2020-05-10', 'Activo'),
(3, 2, 'Seguro de Salud', '2022-02-01', 'Activo'),
(4, 3, 'Seguro de Salud', '2022-05-04', 'Activo'),
(5, 3, 'Plan de Pensiones', '2022-05-15', 'Activo'),
(6, 4, 'Bonificación Anual', '2023-06-16', 'Activo'),
(7, 5, 'Seguro de Salud', '2022-03-04', 'Activo'),
(8, 6, 'Plan de Pensiones', '2022-09-01', 'Activo'),
(9, 7, 'Seguro de Salud', '2022-11-28', 'Activo'),
(10, 8, 'Bonificación Anual', '2024-08-06', 'Activo'),
(11, 9, 'Seguro de Salud', '2020-06-20', 'Activo'),
(12, 10, 'Plan de Pensiones', '2020-08-21', 'Activo'),
(13, 11, 'Bonificación Anual', '2021-10-18', 'Activo'),
(14, 12, 'Seguro de Salud', '2020-09-30', 'Activo');

ALTER TABLE Beneficios
ADD CONSTRAINT fk_beneficios_empleado
FOREIGN KEY (EmpID) REFERENCES Empleado(EmpID)    
;



CREATE VIEW Vista_Personal_Basica AS
SELECT
    a.EmpID,
    a.Nombre,
    a.Apellido,
    a.Fecha_de_inicio,
    b.Estado_Empleado AS Estado_Actual,
    c.Tipo_Empleado AS Tipo_Contrato
FROM
    Empleado a
JOIN
    Estado_Empleado b ON a.Estado_Empleado_ID = b.Estado_Empleado_ID
JOIN
    Tipo_Empleado c ON a.Tipo_Empleado_ID = c.Tipo_Empleado_ID;
    
CREATE VIEW Vista_Empleados_Desempeño AS
SELECT
    a.EmpID,
    a.Nombre,
    a.Apellido,
    a.Fecha_de_inicio,
    a.Edad,
    b.Desempeño,
    b.Categoria,
    b.Accion_RRHH
FROM
    Empleado a
JOIN
    Desempeño b ON a.Desempeño_ID = b.Desempeño_ID;
    
    
    CREATE VIEW vista_analisis_antiguedad_salario AS
SELECT
    a.Nombre,
    a.Apellido,
    a.Edad,
    a.Fecha_De_Inicio,
    TIMESTAMPDIFF(YEAR, a.Fecha_De_Inicio, CURDATE()) AS Antiguedad_Anios,
    HS.Salario_Nuevo AS Salario_Actual
FROM
    EMPLEADO AS a
JOIN
    HISTORIA_SALARIAL AS HS ON a.EmpID = HS.EmpID
WHERE
    HS.Registro_ID IN (
        SELECT MAX(Registro_ID)
        FROM HISTORIA_SALARIAL
        GROUP BY EmpID
    );
    
CREATE VIEW vista_capacitacion_por_sector AS
SELECT
    a.Nombre,
    a.Apellido,
    b.Sector,
    c.Nombre_Capacitacion,
    c.Duracion_Horas,
    c.Tipo_Habilidad_Asociada,
    ac.Fecha_de_Asistencia
FROM
    EMPLEADO AS a
JOIN
    EMPLEADO_CAPACITACION AS ac ON a.EmpID = ac.EmpID
JOIN
    CAPACITACION AS c ON ac.Capacitacion_ID = c.Capacitacion_ID
JOIN
    SECTOR AS b ON a.Sector_ID = b.Sector_ID;    
    
    
CREATE VIEW vista_desempeno_por_sector AS
SELECT
    a.Nombre,
    a.Apellido,
    b.Sector,
    c.Desempeño,
    c.Categoria,
    c.Accion_RRHH
FROM
    EMPLEADO AS a
JOIN
    DESEMPEÑO AS c ON a.Desempeño_ID = c.Desempeño_ID
JOIN
    SECTOR AS b ON a.Sector_ID = b.Sector_ID;    
    
    
        
    DELIMITER //

CREATE FUNCTION calcular_antiguedad(fecha_inicio DATE)
RETURNS INT
DETERMINISTIC
BEGIN
    DECLARE antiguedad INT;
    SET antiguedad = TIMESTAMPDIFF(YEAR, fecha_inicio, CURDATE());
    RETURN antiguedad;
END//

DELIMITER ;

DELIMITER //


DELIMITER //

CREATE FUNCTION obtener_promedio_salario_sector(p_sector_id INT)
RETURNS DECIMAL(10, 2)
READS SQL DATA
BEGIN
    DECLARE promedio_salario DECIMAL(10, 2);

    SELECT AVG(HS.Salario_Nuevo)
    INTO promedio_salario
    FROM EMPLEADO AS E
    JOIN HISTORIA_SALARIAL AS HS ON E.EmpID = HS.EmpID
    WHERE E.Sector_ID = p_sector_id
    AND HS.Registro_ID IN (
        SELECT MAX(Registro_ID)
        FROM HISTORIA_SALARIAL
        GROUP BY EmpID
    );
    
    RETURN IFNULL(promedio_salario, 0.00);
END//

DELIMITER ;

DELIMITER //



CREATE PROCEDURE actualizar_salario_empleado(
    IN p_emp_id INT,
    IN p_nuevo_salario INT
)
BEGIN
    DECLARE v_salario_anterior INT;
    
    SELECT Salario_Nuevo INTO v_salario_anterior
    FROM Historia_Salarial
    WHERE EmpID = p_emp_id
    ORDER BY Fecha_Cambio DESC
    LIMIT 1;

   
    IF v_salario_anterior IS NOT NULL THEN
        INSERT INTO Historia_Salarial (EmpID, Fecha_Cambio, Salario_Anterior, Salario_Nuevo)
        VALUES (p_emp_id, CURDATE(), v_salario_anterior, p_nuevo_salario);
    ELSE
        
        INSERT INTO Historia_Salarial (EmpID, Fecha_Cambio, Salario_Nuevo)
        VALUES (p_emp_id, CURDATE(), p_nuevo_salario);
    END IF;

   
    COMMIT;

END//

DELIMITER ;

DELIMITER $$

CREATE PROCEDURE registrar_asistencia_capacitacion(
    IN p_emp_id INT,
    IN p_capacitacion_id INT
)
BEGIN
   
    INSERT INTO EMPLEADO_CAPACITACION (EmpID, Capacitacion_ID, Fecha_de_Asistencia)
    VALUES (p_emp_id, p_capacitacion_id, CURDATE());

    SELECT 'Registro de asistencia completado con éxito.' AS Mensaje;
END$$

DELIMITER ;



DELIMITER //

CREATE TRIGGER insertar_salario_inicial
AFTER INSERT ON Empleado
FOR EACH ROW
BEGIN
    INSERT INTO Historia_Salarial (EmpID, Fecha_Cambio, Salario_Anterior, Salario_Nuevo)
    VALUES (NEW.EmpID, CURDATE(), 0, 0);
END //

DELIMITER ;


DELIMITER $$

CREATE TRIGGER validar_salario_historial
BEFORE INSERT ON HISTORIA_SALARIAL
FOR EACH ROW
BEGIN
    
    IF NEW.Salario_Anterior IS NULL OR NEW.Salario_Nuevo IS NULL THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El salario anterior y el nuevo no pueden ser nulos.';
    END IF;
    
    IF NEW.Salario_Nuevo <= NEW.Salario_Anterior THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El nuevo salario debe ser mayor que el salario anterior.';
    END IF;
END$$

DELIMITER ;