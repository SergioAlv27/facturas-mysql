USE supermercado_db;

START TRANSACTION;

-- factura_001.txt
INSERT INTO sucursal (id_sucursal, nombre, direccion, cif, telefono) VALUES (1, 'SUPERMERCADOS EL AHORRO', 'Av. Principal #123 - Madrid', 'B12345678', '910123456');
INSERT INTO empleado (codigo_empleado, nombre) VALUES ('015', 'Juan Pérez');
INSERT INTO producto (id_producto, descripcion) VALUES (1, 'Pasta Spaghetti 500g');
INSERT INTO producto (id_producto, descripcion) VALUES (2, 'Café Molido 250g');
INSERT INTO producto (id_producto, descripcion) VALUES (3, 'Arroz Redondo 1kg');
INSERT INTO producto (id_producto, descripcion) VALUES (4, 'Aceite de Oliva 1L');
INSERT INTO producto (id_producto, descripcion) VALUES (5, 'Sal Fina 1kg');
INSERT INTO producto (id_producto, descripcion) VALUES (6, 'Manzana Golden (kg)');
INSERT INTO ticket (num_ticket, fecha, hora, id_sucursal, codigo_empleado, subtotal, iva_porcentaje, iva_importe, total) VALUES ('20010001', '2025-09-11', '17:01', 1, '015', 25.42, 21.0, 5.34, 30.76);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010001', 1, 2.0, 1.7);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010001', 2, 1.0, 3.8);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010001', 3, 2.0, 2.3);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010001', 4, 2.0, 13.0);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010001', 5, 3.0, 1.5);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010001', 6, 2.5, 3.12);
INSERT INTO pago (num_ticket, forma_pago, autorizacion, importe) VALUES ('20010001', 'TARJETA', '741486', 30.76);

-- factura_002.txt
INSERT INTO empleado (codigo_empleado, nombre) VALUES ('033', 'Laura García');
INSERT INTO producto (id_producto, descripcion) VALUES (7, 'Pechuga de Pollo (kg)');
INSERT INTO producto (id_producto, descripcion) VALUES (8, 'Cebolla (kg)');
INSERT INTO producto (id_producto, descripcion) VALUES (9, 'Huevos Camperos 12u');
INSERT INTO producto (id_producto, descripcion) VALUES (10, 'Pimiento Rojo (kg)');
INSERT INTO producto (id_producto, descripcion) VALUES (11, 'Queso Manchego 250g');
INSERT INTO ticket (num_ticket, fecha, hora, id_sucursal, codigo_empleado, subtotal, iva_porcentaje, iva_importe, total) VALUES ('20010002', '2025-09-12', '18:26', 1, '033', 28.1, 21.0, 5.9, 34.0);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010002', 6, 0.5, 0.62);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010002', 7, 1.0, 6.2);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010002', 5, 2.0, 1.0);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010002', 8, 1.25, 1.38);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010002', 9, 1.0, 3.1);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010002', 10, 1.5, 3.6);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010002', 11, 2.0, 8.4);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010002', 2, 1.0, 3.8);
INSERT INTO pago (num_ticket, forma_pago, autorizacion, importe) VALUES ('20010002', 'EFECTIVO', NULL, 34.0);

-- factura_003.txt
INSERT INTO empleado (codigo_empleado, nombre) VALUES ('011', 'Carlos Ruiz');
INSERT INTO producto (id_producto, descripcion) VALUES (12, 'Leche Entera 1L');
INSERT INTO producto (id_producto, descripcion) VALUES (13, 'Tomate Triturado 400g');
INSERT INTO ticket (num_ticket, fecha, hora, id_sucursal, codigo_empleado, subtotal, iva_porcentaje, iva_importe, total) VALUES ('20010003', '2025-09-13', '10:15', 1, '011', 22.3, 21.0, 4.68, 26.98);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010003', 8, 2.0, 2.2);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010003', 9, 1.0, 3.1);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010003', 1, 3.0, 2.55);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010003', 11, 2.0, 8.4);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010003', 5, 1.0, 0.5);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010003', 12, 3.0, 2.85);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010003', 13, 3.0, 2.7);
INSERT INTO pago (num_ticket, forma_pago, autorizacion, importe) VALUES ('20010003', 'EFECTIVO', NULL, 26.98);

-- factura_004.txt
INSERT INTO empleado (codigo_empleado, nombre) VALUES ('028', 'Ana Fernández');
INSERT INTO producto (id_producto, descripcion) VALUES (14, 'Galletas María 200g');
INSERT INTO producto (id_producto, descripcion) VALUES (15, 'Banana (kg)');
INSERT INTO ticket (num_ticket, fecha, hora, id_sucursal, codigo_empleado, subtotal, iva_porcentaje, iva_importe, total) VALUES ('20010004', '2025-09-14', '10:29', 1, '028', 18.1, 21.0, 3.8, 21.9);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010004', 14, 2.0, 1.6);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010004', 3, 3.0, 3.45);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010004', 15, 1.0, 1.75);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010004', 9, 1.0, 3.1);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010004', 4, 1.0, 6.5);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010004', 1, 2.0, 1.7);
INSERT INTO pago (num_ticket, forma_pago, autorizacion, importe) VALUES ('20010004', 'TARJETA', '257572', 21.9);

-- factura_005.txt
INSERT INTO empleado (codigo_empleado, nombre) VALUES ('019', 'Sofía Martínez');
INSERT INTO producto (id_producto, descripcion) VALUES (16, 'Azúcar 1kg');
INSERT INTO producto (id_producto, descripcion) VALUES (17, 'Pan Baguette 250g');
INSERT INTO producto (id_producto, descripcion) VALUES (18, 'Mantequilla 250g');
INSERT INTO producto (id_producto, descripcion) VALUES (19, 'Yogur Natural 125g');
INSERT INTO ticket (num_ticket, fecha, hora, id_sucursal, codigo_empleado, subtotal, iva_porcentaje, iva_importe, total) VALUES ('20010005', '2025-09-15', '13:37', 1, '019', 32.75, 21.0, 6.88, 39.63);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010005', 13, 2.0, 1.8);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010005', 9, 1.0, 3.1);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010005', 16, 1.0, 1.1);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010005', 10, 2.5, 6.0);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010005', 17, 2.0, 1.4);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010005', 14, 1.0, 0.8);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010005', 18, 3.0, 4.8);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010005', 2, 3.0, 11.4);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010005', 19, 1.0, 0.45);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010005', 12, 2.0, 1.9);
INSERT INTO pago (num_ticket, forma_pago, autorizacion, importe) VALUES ('20010005', 'TARJETA', '114488', 39.63);

-- factura_006.txt
INSERT INTO empleado (codigo_empleado, nombre) VALUES ('042', 'Diego Gómez');
INSERT INTO ticket (num_ticket, fecha, hora, id_sucursal, codigo_empleado, subtotal, iva_porcentaje, iva_importe, total) VALUES ('20010006', '2025-09-16', '17:35', 1, '042', 34.25, 21.0, 7.19, 41.44);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010006', 5, 2.0, 1.0);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010006', 15, 1.0, 1.75);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010006', 3, 1.0, 1.15);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010006', 2, 1.0, 3.8);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010006', 11, 1.0, 4.2);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010006', 4, 2.0, 13.0);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010006', 6, 1.0, 1.25);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010006', 12, 3.0, 2.85);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010006', 19, 1.0, 0.45);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010006', 10, 2.0, 4.8);
INSERT INTO pago (num_ticket, forma_pago, autorizacion, importe) VALUES ('20010006', 'TARJETA', '253659', 41.44);

-- factura_007.txt
INSERT INTO empleado (codigo_empleado, nombre) VALUES ('024', 'Marta López');
INSERT INTO ticket (num_ticket, fecha, hora, id_sucursal, codigo_empleado, subtotal, iva_porcentaje, iva_importe, total) VALUES ('20010007', '2025-09-17', '10:57', 1, '024', 29.1, 21.0, 6.11, 35.21);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010007', 9, 2.0, 6.2);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010007', 11, 1.0, 4.2);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010007', 4, 1.0, 6.5);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010007', 7, 1.0, 6.2);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010007', 16, 1.0, 1.1);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010007', 12, 2.0, 1.9);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010007', 14, 2.0, 1.6);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010007', 5, 1.0, 0.5);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010007', 19, 2.0, 0.9);
INSERT INTO pago (num_ticket, forma_pago, autorizacion, importe) VALUES ('20010007', 'TARJETA', '286629', 35.21);

-- factura_008.txt
INSERT INTO ticket (num_ticket, fecha, hora, id_sucursal, codigo_empleado, subtotal, iva_porcentaje, iva_importe, total) VALUES ('20010008', '2025-09-18', '19:12', 1, '015', 38.15, 21.0, 8.01, 46.16);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010008', 5, 2.0, 1.0);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010008', 7, 2.5, 15.5);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010008', 10, 1.0, 2.4);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010008', 13, 3.0, 2.7);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010008', 11, 3.0, 12.6);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010008', 12, 3.0, 2.85);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010008', 8, 1.0, 1.1);
INSERT INTO pago (num_ticket, forma_pago, autorizacion, importe) VALUES ('20010008', 'TARJETA', '656754', 46.16);

-- factura_009.txt
INSERT INTO producto (id_producto, descripcion) VALUES (20, 'Refresco Cola 2L');
INSERT INTO ticket (num_ticket, fecha, hora, id_sucursal, codigo_empleado, subtotal, iva_porcentaje, iva_importe, total) VALUES ('20010009', '2025-09-19', '13:36', 1, '033', 31.25, 21.0, 6.56, 37.81);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010009', 1, 3.0, 2.55);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010009', 20, 3.0, 3.9);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010009', 15, 2.0, 3.5);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010009', 7, 0.5, 3.1);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010009', 12, 3.0, 2.85);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010009', 8, 0.5, 0.55);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010009', 16, 1.0, 1.1);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010009', 3, 2.0, 2.3);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010009', 17, 3.0, 2.1);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010009', 9, 3.0, 9.3);
INSERT INTO pago (num_ticket, forma_pago, autorizacion, importe) VALUES ('20010009', 'TARJETA', '388285', 37.81);

-- factura_010.txt
INSERT INTO ticket (num_ticket, fecha, hora, id_sucursal, codigo_empleado, subtotal, iva_porcentaje, iva_importe, total) VALUES ('20010010', '2025-09-20', '17:58', 1, '011', 22.15, 21.0, 4.65, 26.8);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010010', 16, 1.0, 1.1);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010010', 1, 2.0, 1.7);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010010', 18, 2.0, 3.2);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010010', 4, 1.0, 6.5);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010010', 8, 1.0, 1.1);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010010', 2, 2.0, 7.6);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010010', 19, 1.0, 0.45);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010010', 5, 1.0, 0.5);
INSERT INTO pago (num_ticket, forma_pago, autorizacion, importe) VALUES ('20010010', 'TARJETA', '132091', 26.8);

-- factura_011.txt
INSERT INTO ticket (num_ticket, fecha, hora, id_sucursal, codigo_empleado, subtotal, iva_porcentaje, iva_importe, total) VALUES ('20010011', '2025-09-21', '11:53', 1, '028', 40.0, 21.0, 8.4, 48.4);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010011', 16, 3.0, 3.3);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010011', 14, 2.0, 1.6);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010011', 9, 2.0, 6.2);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010011', 4, 1.0, 6.5);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010011', 2, 3.0, 11.4);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010011', 11, 2.0, 8.4);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010011', 20, 2.0, 2.6);
INSERT INTO pago (num_ticket, forma_pago, autorizacion, importe) VALUES ('20010011', 'TARJETA', '539623', 48.4);

-- factura_012.txt
INSERT INTO ticket (num_ticket, fecha, hora, id_sucursal, codigo_empleado, subtotal, iva_porcentaje, iva_importe, total) VALUES ('20010012', '2025-09-22', '13:25', 1, '019', 14.2, 21.0, 2.98, 17.18);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010012', 20, 1.0, 1.3);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010012', 1, 1.0, 0.85);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010012', 19, 1.0, 0.45);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010012', 13, 3.0, 2.7);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010012', 5, 1.0, 0.5);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010012', 11, 2.0, 8.4);
INSERT INTO pago (num_ticket, forma_pago, autorizacion, importe) VALUES ('20010012', 'EFECTIVO', NULL, 17.18);

-- factura_013.txt
INSERT INTO ticket (num_ticket, fecha, hora, id_sucursal, codigo_empleado, subtotal, iva_porcentaje, iva_importe, total) VALUES ('20010013', '2025-09-23', '16:10', 1, '042', 28.05, 21.0, 5.89, 33.94);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010013', 19, 3.0, 1.35);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010013', 11, 3.0, 12.6);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010013', 14, 2.0, 1.6);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010013', 20, 1.0, 1.3);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010013', 3, 3.0, 3.45);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010013', 7, 1.25, 7.75);
INSERT INTO pago (num_ticket, forma_pago, autorizacion, importe) VALUES ('20010013', 'TARJETA', '997874', 33.94);

-- factura_014.txt
INSERT INTO ticket (num_ticket, fecha, hora, id_sucursal, codigo_empleado, subtotal, iva_porcentaje, iva_importe, total) VALUES ('20010014', '2025-09-24', '11:21', 1, '024', 27.76, 21.0, 5.83, 33.59);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010014', 3, 2.0, 2.3);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010014', 15, 2.0, 3.5);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010014', 7, 1.0, 6.2);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010014', 5, 2.0, 1.0);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010014', 17, 2.0, 1.4);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010014', 16, 2.0, 2.2);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010014', 4, 1.0, 6.5);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010014', 6, 1.25, 1.56);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010014', 1, 3.0, 2.55);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010014', 8, 0.5, 0.55);
INSERT INTO pago (num_ticket, forma_pago, autorizacion, importe) VALUES ('20010014', 'EFECTIVO', NULL, 33.59);

-- factura_015.txt
INSERT INTO ticket (num_ticket, fecha, hora, id_sucursal, codigo_empleado, subtotal, iva_porcentaje, iva_importe, total) VALUES ('20010015', '2025-09-25', '15:58', 1, '015', 19.25, 21.0, 4.04, 23.29);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010015', 10, 1.0, 2.4);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010015', 17, 2.0, 1.4);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010015', 13, 3.0, 2.7);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010015', 14, 3.0, 2.4);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010015', 18, 1.0, 1.6);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010015', 8, 2.0, 2.2);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010015', 9, 1.0, 3.1);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010015', 5, 2.0, 1.0);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010015', 3, 1.0, 1.15);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010015', 20, 1.0, 1.3);
INSERT INTO pago (num_ticket, forma_pago, autorizacion, importe) VALUES ('20010015', 'TARJETA', '134875', 23.29);

-- factura_016.txt
INSERT INTO ticket (num_ticket, fecha, hora, id_sucursal, codigo_empleado, subtotal, iva_porcentaje, iva_importe, total) VALUES ('20010016', '2025-09-26', '10:34', 1, '033', 23.25, 21.0, 4.88, 28.13);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010016', 7, 1.0, 6.2);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010016', 11, 1.0, 4.2);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010016', 18, 2.0, 3.2);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010016', 14, 3.0, 2.4);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010016', 10, 1.0, 2.4);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010016', 17, 2.0, 1.4);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010016', 3, 3.0, 3.45);
INSERT INTO pago (num_ticket, forma_pago, autorizacion, importe) VALUES ('20010016', 'TARJETA', '819358', 28.13);

-- factura_017.txt
INSERT INTO ticket (num_ticket, fecha, hora, id_sucursal, codigo_empleado, subtotal, iva_porcentaje, iva_importe, total) VALUES ('20010017', '2025-09-27', '18:14', 1, '011', 23.73, 21.0, 4.98, 28.71);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010017', 3, 2.0, 2.3);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010017', 15, 0.5, 0.88);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010017', 8, 2.5, 2.75);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010017', 10, 1.0, 2.4);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010017', 9, 1.0, 3.1);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010017', 13, 1.0, 0.9);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010017', 2, 3.0, 11.4);
INSERT INTO pago (num_ticket, forma_pago, autorizacion, importe) VALUES ('20010017', 'TARJETA', '199052', 28.71);

-- factura_018.txt
INSERT INTO ticket (num_ticket, fecha, hora, id_sucursal, codigo_empleado, subtotal, iva_porcentaje, iva_importe, total) VALUES ('20010018', '2025-09-28', '14:51', 1, '028', 47.6, 21.0, 10.0, 57.6);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010018', 3, 2.0, 2.3);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010018', 4, 3.0, 19.5);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010018', 19, 2.0, 0.9);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010018', 14, 3.0, 2.4);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010018', 2, 1.0, 3.8);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010018', 7, 2.5, 15.5);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010018', 18, 2.0, 3.2);
INSERT INTO pago (num_ticket, forma_pago, autorizacion, importe) VALUES ('20010018', 'TARJETA', '643300', 57.6);

-- factura_019.txt
INSERT INTO ticket (num_ticket, fecha, hora, id_sucursal, codigo_empleado, subtotal, iva_porcentaje, iva_importe, total) VALUES ('20010019', '2025-09-29', '10:47', 1, '019', 36.52, 21.0, 7.67, 44.19);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010019', 2, 2.0, 7.6);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010019', 19, 2.0, 0.9);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010019', 16, 2.0, 2.2);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010019', 14, 3.0, 2.4);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010019', 6, 0.5, 0.62);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010019', 3, 1.0, 1.15);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010019', 8, 1.0, 1.1);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010019', 12, 3.0, 2.85);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010019', 9, 3.0, 9.3);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010019', 11, 2.0, 8.4);
INSERT INTO pago (num_ticket, forma_pago, autorizacion, importe) VALUES ('20010019', 'EFECTIVO', NULL, 44.19);

-- factura_020.txt
INSERT INTO ticket (num_ticket, fecha, hora, id_sucursal, codigo_empleado, subtotal, iva_porcentaje, iva_importe, total) VALUES ('20010020', '2025-09-30', '12:55', 1, '042', 38.0, 21.0, 7.98, 45.98);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010020', 7, 2.5, 15.5);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010020', 4, 1.0, 6.5);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010020', 17, 3.0, 2.1);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010020', 14, 2.0, 1.6);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010020', 13, 1.0, 0.9);
INSERT INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010020', 2, 3.0, 11.4);
INSERT INTO pago (num_ticket, forma_pago, autorizacion, importe) VALUES ('20010020', 'EFECTIVO', NULL, 45.98);


COMMIT;
