USE veterinaria_m;

INSERT INTO dueno (cedula, nombre_completo, telefono, direccion) VALUES
('1001', 'Carlos Pérez', '3001111111', 'Calle 1 # 10-20'),
('1002', 'María Gómez', '3002222222', 'Carrera 5 # 15-30'),
('1003', 'Luis Rodríguez', '3003333333', 'Avenida 10 # 20-40'),
('1004', 'Ana Martínez', '3004444444', 'Calle 8 # 12-15'),
('1005', 'Pedro Sánchez', '3005555555', 'Carrera 12 # 8-50');

INSERT INTO mascota (nombre, especie, raza, edad, sexo, vacunada, cedula_dueno) VALUES
('Luna', 'perro', 'labrador', 3, 'hembra', 1, '1001'),
('Max', 'gato', 'siamés', 2, 'macho', 1, '1001'),
('Bella', 'perro', 'bulldog', 4, 'hembra', 0, '1002'),
('Rocky', 'perro', 'pastor alemán', 5, 'macho', 1, '1002'),
('Simba', 'gato', 'persa', 1, 'macho', 0, '1003'),
('Nala', 'conejo', 'enano', 2, 'hembra', 1, '1003'),
('Toby', 'perro', 'beagle', 3, 'macho', 0, '1004'),
('Coco', 'loro', 'amazona', 6, 'hembra', 0, '1004'),
('Duke', 'perro', 'doberman', 7, 'macho', 1, '1005'),
('Mia', 'gato', 'ragdoll', 2, 'hembra', 1, '1005');

INSERT INTO servicio (nombre, descripcion, precio_base) VALUES
('Baño', 'Limpieza completa del pelaje y uñas', 35000.00),
('Corte de uñas', 'Corte y limado de uñas de mascotas', 15000.00),
('Consulta médica', 'Revisión general con el veterinario', 60000.00),
('Desparasitación', 'Aplicación de antiparasitario interno y externo', 45000.00),
('Vacunación', 'Aplicación de vacuna según especie y edad', 80000.00);

INSERT INTO visita (id_mascota, id_servicio, fecha) VALUES
(1, 3, '2025-06-01 09:00:00'),
(2, 1, '2025-06-02 10:00:00'),
(3, 2, '2025-06-03 11:00:00'),
(4, 3, '2025-06-04 15:00:00'),
(5, 4, '2025-06-05 09:30:00'),
(6, 1, '2025-06-06 14:00:00'),
(7, 5, '2025-06-07 08:00:00'),
(8, 3, '2025-06-08 16:30:00'),
(9, 4, '2025-06-09 10:30:00'),
(10, 1, '2025-06-10 13:00:00');

INSERT INTO tratamiento (id_visita, nombre, observaciones) VALUES
(1, 'Antibiótico', 'Administrar cada 12 horas por 7 días'),
(4, 'Antiinflamatorio', 'Aplicar una vez al día después de la comida'),
(5, 'Shampoo medicado', 'Usar dos veces por semana durante un mes'),
(7, 'Analgésico', 'Solo si presenta dolor leve'),
(9, 'Suplemento vitamínico', 'Una cápsula diaria con el desayuno');
