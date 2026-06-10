
CREATE TABLE Empleado(
  Num_seguro_social VARCHAR2(20) NOT NULL,
  Nombre            VARCHAR2(50) NOT NULL,
  Titulo            VARCHAR2(30) NOT NULL,
  Supervisor_SSN    VARCHAR2(20),
  Es_investigador   CHAR(1) DEFAULT 'N' NOT NULL,
  CONSTRAINT PK_empleado
      PRIMARY KEY (Num_seguro_social),
  CONSTRAINT FK_supervisor_SSN
      FOREIGN KEY (Supervisor_SSN)
      REFERENCES Empleado(Num_seguro_social),
  CONSTRAINT CK_Investigador
      CHECK (Es_investigador IN ('N','S'))
);

 CREATE INDEX IDX_supervisores
 ON Empleado(Num_seguro_social,Nombre,Supervisor_SSN);
 
 CREATE INDEX IDX_investigadores
 ON Empleado(Num_seguro_social,Nombre,Es_investigador);
 
 CREATE SYNONYM employee FOR Empleado;
  SELECT * FROM employee;
  
  CREATE PUBLIC SYNONYM Empleado_grupo_8 FOR Empleado;
  SELECT * FROM Empleado_grupo_8;
  
  CREATE OR REPLACE VIEW VW_Investigadores AS
  SELECT
  E.Num_seguro_social,
  E.Nombre,
  S.Nombre AS Nombre_Supervisor
  FROM Empleado E
  LEFT JOIN Empleado S ON S.Num_seguro_social = E.Supervisor_SSN
  WHERE E.Es_investigador = 'S';
  
  

CREATE TABLE Proyecto(
  Codigo_proyecto        VARCHAR2(20)  NOT NULL,
  Nombre_Proyecto        VARCHAR2(100) NOT NULL,
  Investigador_Lider_SSN VARCHAR2(20)  NOT NULL,
  CONSTRAINT PK_PROYECTO
      PRIMARY KEY (Codigo_proyecto),
  CONSTRAINT FK_INVESTIGADOR_LIDER
      FOREIGN KEY (Investigador_Lider_SSN)
      REFERENCES Empleado(Num_seguro_social)
);

CREATE INDEX IDX_PROY_LIDER
  ON PROYECTO (Investigador_Lider_SSN);
  
  CREATE INDEX IDX_PROY_NOMBRE
  ON PROYECTO (Nombre_Proyecto);
  
  CREATE SEQUENCE seq_proyecto
  START WITH 1
  INCREMENT BY 1;
  
  CREATE SYNONYM PROYECT FOR Proyecto;
  SELECT * FROM PROYECT;
  
  CREATE PUBLIC SYNONYM Proyecto_G8 FOR SYSTEM.Proyecto;
  SELECT * FROM Proyecto_G8;
  
  CREATE OR REPLACE VIEW VW_Proyectos_Lider AS 
  SELECT 
  P.Codigo_proyecto,
  P.Nombre_proyecto,
  E.Nombre AS Lider,
  E.Titulo AS Titulo
  FROM Proyecto P
  JOIN Empleado E ON E.Num_seguro_social = P.Investigador_Lider_SSN;
  
  
  
  
  
  INSERT INTO Empleado (Num_seguro_social, Nombre, Titulo, Supervisor_SSN, Es_investigador)
  VALUES ('400321243', 'Juan', 'Director General', NULL, 'S');
  
   INSERT INTO Empleado (Num_seguro_social, Nombre, Titulo, Supervisor_SSN, Es_investigador)
  VALUES ('503027470', 'Enmanuel', 'Programador Junior', '400321243', 'N');
  
   INSERT INTO Empleado (Num_seguro_social, Nombre, Titulo, Supervisor_SSN, Es_investigador)
  VALUES ('204032321', 'Pedro', 'Contabilidad', '400321243', 'N');
  
   INSERT INTO Empleado (Num_seguro_social, Nombre, Titulo, Supervisor_SSN, Es_investigador)
  VALUES ('909343123', 'Fram', 'Gestor de negocios', NULL, 'S');
  
   INSERT INTO Empleado (Num_seguro_social, Nombre, Titulo, Supervisor_SSN, Es_investigador)
  VALUES ('605454345', 'Hector', 'Desarrollador', '909343123', 'N');
  
  INSERT INTO Empleado (Num_seguro_social, Nombre, Titulo, Supervisor_SSN, Es_investigador)
  VALUES ('403843455', 'Marco', 'Recursos Humanos', NULL, 'S');
  
   INSERT INTO Empleado (Num_seguro_social, Nombre, Titulo, Supervisor_SSN, Es_investigador)
  VALUES ('543425454', 'Jose', 'Servicio al cliente', '400321243', 'N');
  
   INSERT INTO Empleado (Num_seguro_social, Nombre, Titulo, Supervisor_SSN, Es_investigador)
  VALUES ('123342421', 'Maria', 'Analista', '400321243', 'N');
  
   INSERT INTO Empleado (Num_seguro_social, Nombre, Titulo, Supervisor_SSN, Es_investigador)
  VALUES ('543656723', 'Perla', 'Vendedor', NULL, 'S');
  
   INSERT INTO Empleado (Num_seguro_social, Nombre, Titulo, Supervisor_SSN, Es_investigador)
  VALUES ('654564345', 'Daniel', 'Coordinador', '909343123', 'N');
  
  SELECT * FROM Empleado
  ORDER BY Nombre ASC;
  
  UPDATE Empleado
  SET Titulo = 'Programador Senior'
  WHERE num_seguro_social = '503027470';
  
  UPDATE Empleado
  SET Nombre = 'Albert'
  WHERE num_seguro_social = '909343123';
  
  UPDATE Empleado
  SET Nombre = 'Jose'
  WHERE num_seguro_social = '605454345';
  
  DELETE FROM Empleado
  WHERE num_seguro_social = '605454345';
  
  DELETE FROM Empleado
  WHERE num_seguro_social = '909343123';
  
  DELETE FROM Empleado
  WHERE num_seguro_social = '204032321';
  
  
  select * from Empleado;
  
  
  INSERT INTO Proyecto (Codigo_proyecto, Nombre_Proyecto, Investigador_Lider_SSN)
  VALUES ('PRJ' || TO_CHAR(seq_proyecto.NEXTVAL), 'Proyecto Alpha', '400321243');
  
  INSERT INTO Proyecto (Codigo_proyecto, Nombre_Proyecto, Investigador_Lider_SSN)
  VALUES ( 'PRJ' || TO_CHAR(seq_proyecto.NEXTVAL), 'Proyecto App Medico', '909343123');
  
  INSERT INTO Proyecto (Codigo_proyecto, Nombre_Proyecto, Investigador_Lider_SSN)
  VALUES ( 'PRJ' || TO_CHAR(seq_proyecto.NEXTVAL), 'Proyecto Edificios', '909343123');
  
  INSERT INTO Proyecto (Codigo_proyecto, Nombre_Proyecto, Investigador_Lider_SSN)
  VALUES ( 'PRJ' || TO_CHAR(seq_proyecto.NEXTVAL), 'Proyecto negocio', '400321243');
  
  INSERT INTO Proyecto (Codigo_proyecto, Nombre_Proyecto, Investigador_Lider_SSN)
  VALUES ( 'PRJ' || TO_CHAR(seq_proyecto.NEXTVAL), 'Proyecto restaurante', '400321243');
  
  INSERT INTO Proyecto (Codigo_proyecto, Nombre_Proyecto, Investigador_Lider_SSN)
  VALUES ('PRJ' || TO_CHAR(seq_proyecto.NEXTVAL), 'Sistema contabilidad', '400321243');
  
  INSERT INTO Proyecto (Codigo_proyecto, Nombre_Proyecto, Investigador_Lider_SSN)
  VALUES ( 'PRJ' || TO_CHAR(seq_proyecto.NEXTVAL), 'Proyecto Gestion de empleados', '909343123');
  
  INSERT INTO Proyecto (Codigo_proyecto, Nombre_Proyecto, Investigador_Lider_SSN)
  VALUES ( 'PRJ' || TO_CHAR(seq_proyecto.NEXTVAL), 'Proyecto Facturacion', '909343123');
  
  INSERT INTO Proyecto (Codigo_proyecto, Nombre_Proyecto, Investigador_Lider_SSN)
  VALUES ( 'PRJ' || TO_CHAR(seq_proyecto.NEXTVAL), 'Proyecto Gestion de mercancias', '400321243');
  
  INSERT INTO Proyecto (Codigo_proyecto, Nombre_Proyecto, Investigador_Lider_SSN)
  VALUES ( 'PRJ' || TO_CHAR(seq_proyecto.NEXTVAL), 'Proyecto Gestion de datos', '400321243');
  
  SELECT * FROM Proyecto 
  ORDER BY Nombre_Proyecto DESC;
  
  UPDATE Proyecto
  SET Nombre_Proyecto = 'Proyecto de app web'
  WHERE Codigo_proyecto = 'PRJ2';
  
  UPDATE Proyecto
  SET Nombre_Proyecto = 'Proyecto Alpha Fase 2'
  WHERE Codigo_proyecto = 'PRJ6';
  
  UPDATE Proyecto
  SET Investigador_Lider_SSN = '400321243'
  WHERE Codigo_proyecto = 'PRJ3';
  
  DELETE  FROM Proyecto
  WHERE Codigo_Proyecto = 'PRJ1';
  
  DELETE  FROM Proyecto
  WHERE Codigo_Proyecto = 'PRJ5';
  
  DELETE  FROM Proyecto
  WHERE Codigo_Proyecto = 'PRJ4';
  
  
  COMMIT;
  
  
  SELECT * FROM empleado;
  
  SELECT Nombre, Titulo, Supervisor_SSN 
  FROM Empleado;
  
  SELECT Nombre, Titulo, Es_investigador FROM Empleado
  Where Es_investigador = 'S'
  ORDER BY Nombre ASC;
  
  SELECT Nombre_Proyecto, Investigador_Lider_SSN  FROM Proyecto
  WHERE Investigador_Lider_SSN = '909343123'
  ORDER BY Nombre_Proyecto DESC;
  
  
  CREATE TABLE TEMA (
	TEMA_ID NUMBER (10)
	CONSTRAINT TEMA_ID_PK PRIMARY KEY
	,NOMBRE_TEMA VARCHAR2(80)
	CONSTRAINT NOMBRE_TEMA_NN NOT NULL	
);
	
CREATE SEQUENCE TEMA_ID_SEQ
START WITH 1
INCREMENT BY 1;

CREATE INDEX TEMA_NOMBRE_IDX
ON TEMA (NOMBRE_TEMA);

CREATE SYNONYM SUBJECT
FOR TEMA;

CREATE PUBLIC SYNONYM INITIATIVE
FOR TEMA;

CREATE VIEW TEMA_VIEW
AS SELECT TEMA_ID, NOMBRE_TEMA
FROM TEMA;

--SELECT * FROM TEMA_VIEW;

INSERT INTO TEMA (TEMA_ID, NOMBRE_TEMA) 
VALUES (TEMA_ID_SEQ.NEXTVAL, 'Inteligencia Artificial');

INSERT INTO TEMA (TEMA_ID, NOMBRE_TEMA) 
VALUES (TEMA_ID_SEQ.NEXTVAL, 'Sostenibilidad Ambiental');

INSERT INTO TEMA (TEMA_ID, NOMBRE_TEMA) 
VALUES (TEMA_ID_SEQ.NEXTVAL, 'Ciberseguridad');

INSERT INTO TEMA (TEMA_ID, NOMBRE_TEMA) 
VALUES (TEMA_ID_SEQ.NEXTVAL, 'Biotecnologia');

INSERT INTO TEMA (TEMA_ID, NOMBRE_TEMA) 
VALUES (TEMA_ID_SEQ.NEXTVAL, 'Redes de Alta Velocidad');

SELECT * FROM TEMA 
ORDER BY NOMBRE_TEMA ASC;

UPDATE TEMA 
SET NOMBRE_TEMA = 'IA y Machine Learning' 
WHERE TEMA_ID = 1;

UPDATE TEMA 
SET NOMBRE_TEMA = 'Ciberseguridad Ofensiva' 
WHERE TEMA_ID = 3;

UPDATE TEMA 
SET NOMBRE_TEMA = 'Biotecnologia Avanzada' 
WHERE TEMA_ID = 4;

DELETE FROM TEMA 
WHERE TEMA_ID = 1;

DELETE FROM TEMA 
WHERE TEMA_ID = 3;

DELETE FROM TEMA 
WHERE TEMA_ID = 4;


  
  



  
  
  
  
 
 