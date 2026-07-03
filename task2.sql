-- 2. Inserción de datos:


-- Inserción: Docentes

INSERT INTO docentes (     
    nombre_completo,  
    correo_institucional,
    departamento_academico,
    anios_experiencia
) VALUES
('Javier Ariza','javierariza@test.com','algebra',5),
('Javier Combita','javiercombita@test.com','fundamentos',3),
('Abraham','abraham@test.com','calculo',2);


-- Inserción: Estudiantes

INSERT INTO estudiantes (       
    nombre_completo,   
    correo_electronico,  
    genero,              
    identificacion,      
    carrera,
    fecha_nacimiento,
    fecha_ingreso
) VALUES
('Yamit Garcia', 'yamitgc@test.com', 'Masculino', '12345678', 'Ingeniero Sistemas', '2008-07-15', '2026-01-07'),
('Saeb Garcia', 'saeb@test.com', 'Masculino', '22334455', 'Ingeniero Software', '2006-05-10', '2026-01-07'),
('Laura Jiménez', 'laurajimenez@test.com', 'Femenino', '33445566', 'Administración de Empresas', '2004-09-22', '2026-01-07'),
('Camila Rueda', 'camilarueda@test.com', 'Femenino', '44556677', 'Economía', '2005-03-11', '2026-01-07'),
('Andrés Peña', 'andrespena@test.com', 'Masculino', '55667788', 'Ingeniero Sistemas', '2006-12-01', '2026-01-07');


-- Inserción: Cursos

INSERT INTO cursos (
    nombre,
    codigo,
    creditos,
    semestre,
    id_docente
) VALUES
('fundamentos', 'Fun-101', 5, 1, 2),
('algebra',     'Alg-201', 4, 2, 1),
('calculo',     'Cal-202', 8, 3, 3),
('Etica',       'Etc-102', 2, 1, 3);


-- Inserción: Inscripciones entre cursos y estudiantes

INSERT INTO inscripciones (
    id_estudiante,
    id_curso,
    fecha_inscripcion,
    calificacion_final
) VALUES
    (1, 1, '2026-01-10', 4.5),
    (1, 2, '2026-01-10', 3.8),
    (2, 1, '2026-01-11', 4.0),
    (2, 3, '2026-01-11', 3.2),
    (3, 1, '2026-01-12', 4.7),
    (4, 2, '2026-01-12', 2.9),
    (4, 4, '2026-01-13', 3.5),
    (5, 3, '2026-01-13', 4.2);