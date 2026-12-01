USE supermercado_db;

START TRANSACTION;

-- factura_001.txt
INSERT IGNORE INTO sucursal (nombre, direccion, cif, telefono) VALUES ('SUPERMERCADOS EL AHORRO', 'Av. Principal #123 - Madrid', 'B12345678', '910123456');
INSERT IGNORE INTO empleado (codigo_empleado, nombre) VALUES ('015', 'Juan Pérez');
INSERT IGNORE INTO producto (descripcion) VALUES ('Pasta Spaghetti 500g');
INSERT IGNORE INTO producto (descripcion) VALUES ('Café Molido 250g');
INSERT IGNORE INTO producto (descripcion) VALUES ('Arroz Redondo 1kg');
INSERT IGNORE INTO producto (descripcion) VALUES ('Aceite de Oliva 1L');
INSERT IGNORE INTO producto (descripcion) VALUES ('Sal Fina 1kg');
INSERT IGNORE INTO producto (descripcion) VALUES ('Manzana Golden (kg)');
INSERT IGNORE INTO ticket (num_ticket, fecha, hora, id_sucursal, codigo_empleado, subtotal, iva_porcentaje, iva_importe, total) VALUES ('20010001', '2025-09-11', '17:01', (SELECT id_sucursal FROM sucursal WHERE cif = 'B12345678'), '015', 25.42, 21.0, 5.34, 30.76);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010001', (SELECT id_producto FROM producto WHERE descripcion = 'Pasta Spaghetti 500g'), 2.0, 1.7);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010001', (SELECT id_producto FROM producto WHERE descripcion = 'Café Molido 250g'), 1.0, 3.8);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010001', (SELECT id_producto FROM producto WHERE descripcion = 'Arroz Redondo 1kg'), 2.0, 2.3);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010001', (SELECT id_producto FROM producto WHERE descripcion = 'Aceite de Oliva 1L'), 2.0, 13.0);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010001', (SELECT id_producto FROM producto WHERE descripcion = 'Sal Fina 1kg'), 3.0, 1.5);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010001', (SELECT id_producto FROM producto WHERE descripcion = 'Manzana Golden (kg)'), 2.5, 3.12);
INSERT IGNORE INTO pago (num_ticket, forma_pago, autorizacion, importe) VALUES ('20010001', 'TARJETA', '741486', 30.76);

-- factura_002.txt
INSERT IGNORE INTO empleado (codigo_empleado, nombre) VALUES ('033', 'Laura García');
INSERT IGNORE INTO producto (descripcion) VALUES ('Pechuga de Pollo (kg)');
INSERT IGNORE INTO producto (descripcion) VALUES ('Cebolla (kg)');
INSERT IGNORE INTO producto (descripcion) VALUES ('Huevos Camperos 12u');
INSERT IGNORE INTO producto (descripcion) VALUES ('Pimiento Rojo (kg)');
INSERT IGNORE INTO producto (descripcion) VALUES ('Queso Manchego 250g');
INSERT IGNORE INTO ticket (num_ticket, fecha, hora, id_sucursal, codigo_empleado, subtotal, iva_porcentaje, iva_importe, total) VALUES ('20010002', '2025-09-12', '18:26', (SELECT id_sucursal FROM sucursal WHERE cif = 'B12345678'), '033', 28.1, 21.0, 5.9, 34.0);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010002', (SELECT id_producto FROM producto WHERE descripcion = 'Manzana Golden (kg)'), 0.5, 0.62);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010002', (SELECT id_producto FROM producto WHERE descripcion = 'Pechuga de Pollo (kg)'), 1.0, 6.2);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010002', (SELECT id_producto FROM producto WHERE descripcion = 'Sal Fina 1kg'), 2.0, 1.0);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010002', (SELECT id_producto FROM producto WHERE descripcion = 'Cebolla (kg)'), 1.25, 1.38);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010002', (SELECT id_producto FROM producto WHERE descripcion = 'Huevos Camperos 12u'), 1.0, 3.1);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010002', (SELECT id_producto FROM producto WHERE descripcion = 'Pimiento Rojo (kg)'), 1.5, 3.6);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010002', (SELECT id_producto FROM producto WHERE descripcion = 'Queso Manchego 250g'), 2.0, 8.4);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010002', (SELECT id_producto FROM producto WHERE descripcion = 'Café Molido 250g'), 1.0, 3.8);
INSERT IGNORE INTO pago (num_ticket, forma_pago, autorizacion, importe) VALUES ('20010002', 'EFECTIVO', NULL, 34.0);

-- factura_003.txt
INSERT IGNORE INTO empleado (codigo_empleado, nombre) VALUES ('011', 'Carlos Ruiz');
INSERT IGNORE INTO producto (descripcion) VALUES ('Leche Entera 1L');
INSERT IGNORE INTO producto (descripcion) VALUES ('Tomate Triturado 400g');
INSERT IGNORE INTO ticket (num_ticket, fecha, hora, id_sucursal, codigo_empleado, subtotal, iva_porcentaje, iva_importe, total) VALUES ('20010003', '2025-09-13', '10:15', (SELECT id_sucursal FROM sucursal WHERE cif = 'B12345678'), '011', 22.3, 21.0, 4.68, 26.98);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010003', (SELECT id_producto FROM producto WHERE descripcion = 'Cebolla (kg)'), 2.0, 2.2);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010003', (SELECT id_producto FROM producto WHERE descripcion = 'Huevos Camperos 12u'), 1.0, 3.1);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010003', (SELECT id_producto FROM producto WHERE descripcion = 'Pasta Spaghetti 500g'), 3.0, 2.55);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010003', (SELECT id_producto FROM producto WHERE descripcion = 'Queso Manchego 250g'), 2.0, 8.4);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010003', (SELECT id_producto FROM producto WHERE descripcion = 'Sal Fina 1kg'), 1.0, 0.5);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010003', (SELECT id_producto FROM producto WHERE descripcion = 'Leche Entera 1L'), 3.0, 2.85);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010003', (SELECT id_producto FROM producto WHERE descripcion = 'Tomate Triturado 400g'), 3.0, 2.7);
INSERT IGNORE INTO pago (num_ticket, forma_pago, autorizacion, importe) VALUES ('20010003', 'EFECTIVO', NULL, 26.98);

-- factura_004.txt
INSERT IGNORE INTO empleado (codigo_empleado, nombre) VALUES ('028', 'Ana Fernández');
INSERT IGNORE INTO producto (descripcion) VALUES ('Galletas María 200g');
INSERT IGNORE INTO producto (descripcion) VALUES ('Banana (kg)');
INSERT IGNORE INTO ticket (num_ticket, fecha, hora, id_sucursal, codigo_empleado, subtotal, iva_porcentaje, iva_importe, total) VALUES ('20010004', '2025-09-14', '10:29', (SELECT id_sucursal FROM sucursal WHERE cif = 'B12345678'), '028', 18.1, 21.0, 3.8, 21.9);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010004', (SELECT id_producto FROM producto WHERE descripcion = 'Galletas María 200g'), 2.0, 1.6);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010004', (SELECT id_producto FROM producto WHERE descripcion = 'Arroz Redondo 1kg'), 3.0, 3.45);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010004', (SELECT id_producto FROM producto WHERE descripcion = 'Banana (kg)'), 1.0, 1.75);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010004', (SELECT id_producto FROM producto WHERE descripcion = 'Huevos Camperos 12u'), 1.0, 3.1);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010004', (SELECT id_producto FROM producto WHERE descripcion = 'Aceite de Oliva 1L'), 1.0, 6.5);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010004', (SELECT id_producto FROM producto WHERE descripcion = 'Pasta Spaghetti 500g'), 2.0, 1.7);
INSERT IGNORE INTO pago (num_ticket, forma_pago, autorizacion, importe) VALUES ('20010004', 'TARJETA', '257572', 21.9);

-- factura_005.txt
INSERT IGNORE INTO empleado (codigo_empleado, nombre) VALUES ('019', 'Sofía Martínez');
INSERT IGNORE INTO producto (descripcion) VALUES ('Azúcar 1kg');
INSERT IGNORE INTO producto (descripcion) VALUES ('Pan Baguette 250g');
INSERT IGNORE INTO producto (descripcion) VALUES ('Mantequilla 250g');
INSERT IGNORE INTO producto (descripcion) VALUES ('Yogur Natural 125g');
INSERT IGNORE INTO ticket (num_ticket, fecha, hora, id_sucursal, codigo_empleado, subtotal, iva_porcentaje, iva_importe, total) VALUES ('20010005', '2025-09-15', '13:37', (SELECT id_sucursal FROM sucursal WHERE cif = 'B12345678'), '019', 32.75, 21.0, 6.88, 39.63);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010005', (SELECT id_producto FROM producto WHERE descripcion = 'Tomate Triturado 400g'), 2.0, 1.8);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010005', (SELECT id_producto FROM producto WHERE descripcion = 'Huevos Camperos 12u'), 1.0, 3.1);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010005', (SELECT id_producto FROM producto WHERE descripcion = 'Azúcar 1kg'), 1.0, 1.1);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010005', (SELECT id_producto FROM producto WHERE descripcion = 'Pimiento Rojo (kg)'), 2.5, 6.0);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010005', (SELECT id_producto FROM producto WHERE descripcion = 'Pan Baguette 250g'), 2.0, 1.4);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010005', (SELECT id_producto FROM producto WHERE descripcion = 'Galletas María 200g'), 1.0, 0.8);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010005', (SELECT id_producto FROM producto WHERE descripcion = 'Mantequilla 250g'), 3.0, 4.8);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010005', (SELECT id_producto FROM producto WHERE descripcion = 'Café Molido 250g'), 3.0, 11.4);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010005', (SELECT id_producto FROM producto WHERE descripcion = 'Yogur Natural 125g'), 1.0, 0.45);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010005', (SELECT id_producto FROM producto WHERE descripcion = 'Leche Entera 1L'), 2.0, 1.9);
INSERT IGNORE INTO pago (num_ticket, forma_pago, autorizacion, importe) VALUES ('20010005', 'TARJETA', '114488', 39.63);

-- factura_006.txt
INSERT IGNORE INTO empleado (codigo_empleado, nombre) VALUES ('042', 'Diego Gómez');
INSERT IGNORE INTO ticket (num_ticket, fecha, hora, id_sucursal, codigo_empleado, subtotal, iva_porcentaje, iva_importe, total) VALUES ('20010006', '2025-09-16', '17:35', (SELECT id_sucursal FROM sucursal WHERE cif = 'B12345678'), '042', 34.25, 21.0, 7.19, 41.44);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010006', (SELECT id_producto FROM producto WHERE descripcion = 'Sal Fina 1kg'), 2.0, 1.0);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010006', (SELECT id_producto FROM producto WHERE descripcion = 'Banana (kg)'), 1.0, 1.75);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010006', (SELECT id_producto FROM producto WHERE descripcion = 'Arroz Redondo 1kg'), 1.0, 1.15);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010006', (SELECT id_producto FROM producto WHERE descripcion = 'Café Molido 250g'), 1.0, 3.8);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010006', (SELECT id_producto FROM producto WHERE descripcion = 'Queso Manchego 250g'), 1.0, 4.2);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010006', (SELECT id_producto FROM producto WHERE descripcion = 'Aceite de Oliva 1L'), 2.0, 13.0);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010006', (SELECT id_producto FROM producto WHERE descripcion = 'Manzana Golden (kg)'), 1.0, 1.25);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010006', (SELECT id_producto FROM producto WHERE descripcion = 'Leche Entera 1L'), 3.0, 2.85);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010006', (SELECT id_producto FROM producto WHERE descripcion = 'Yogur Natural 125g'), 1.0, 0.45);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010006', (SELECT id_producto FROM producto WHERE descripcion = 'Pimiento Rojo (kg)'), 2.0, 4.8);
INSERT IGNORE INTO pago (num_ticket, forma_pago, autorizacion, importe) VALUES ('20010006', 'TARJETA', '253659', 41.44);

-- factura_007.txt
INSERT IGNORE INTO empleado (codigo_empleado, nombre) VALUES ('024', 'Marta López');
INSERT IGNORE INTO ticket (num_ticket, fecha, hora, id_sucursal, codigo_empleado, subtotal, iva_porcentaje, iva_importe, total) VALUES ('20010007', '2025-09-17', '10:57', (SELECT id_sucursal FROM sucursal WHERE cif = 'B12345678'), '024', 29.1, 21.0, 6.11, 35.21);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010007', (SELECT id_producto FROM producto WHERE descripcion = 'Huevos Camperos 12u'), 2.0, 6.2);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010007', (SELECT id_producto FROM producto WHERE descripcion = 'Queso Manchego 250g'), 1.0, 4.2);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010007', (SELECT id_producto FROM producto WHERE descripcion = 'Aceite de Oliva 1L'), 1.0, 6.5);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010007', (SELECT id_producto FROM producto WHERE descripcion = 'Pechuga de Pollo (kg)'), 1.0, 6.2);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010007', (SELECT id_producto FROM producto WHERE descripcion = 'Azúcar 1kg'), 1.0, 1.1);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010007', (SELECT id_producto FROM producto WHERE descripcion = 'Leche Entera 1L'), 2.0, 1.9);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010007', (SELECT id_producto FROM producto WHERE descripcion = 'Galletas María 200g'), 2.0, 1.6);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010007', (SELECT id_producto FROM producto WHERE descripcion = 'Sal Fina 1kg'), 1.0, 0.5);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010007', (SELECT id_producto FROM producto WHERE descripcion = 'Yogur Natural 125g'), 2.0, 0.9);
INSERT IGNORE INTO pago (num_ticket, forma_pago, autorizacion, importe) VALUES ('20010007', 'TARJETA', '286629', 35.21);

-- factura_008.txt
INSERT IGNORE INTO ticket (num_ticket, fecha, hora, id_sucursal, codigo_empleado, subtotal, iva_porcentaje, iva_importe, total) VALUES ('20010008', '2025-09-18', '19:12', (SELECT id_sucursal FROM sucursal WHERE cif = 'B12345678'), '015', 38.15, 21.0, 8.01, 46.16);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010008', (SELECT id_producto FROM producto WHERE descripcion = 'Sal Fina 1kg'), 2.0, 1.0);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010008', (SELECT id_producto FROM producto WHERE descripcion = 'Pechuga de Pollo (kg)'), 2.5, 15.5);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010008', (SELECT id_producto FROM producto WHERE descripcion = 'Pimiento Rojo (kg)'), 1.0, 2.4);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010008', (SELECT id_producto FROM producto WHERE descripcion = 'Tomate Triturado 400g'), 3.0, 2.7);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010008', (SELECT id_producto FROM producto WHERE descripcion = 'Queso Manchego 250g'), 3.0, 12.6);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010008', (SELECT id_producto FROM producto WHERE descripcion = 'Leche Entera 1L'), 3.0, 2.85);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010008', (SELECT id_producto FROM producto WHERE descripcion = 'Cebolla (kg)'), 1.0, 1.1);
INSERT IGNORE INTO pago (num_ticket, forma_pago, autorizacion, importe) VALUES ('20010008', 'TARJETA', '656754', 46.16);

-- factura_009.txt
INSERT IGNORE INTO producto (descripcion) VALUES ('Refresco Cola 2L');
INSERT IGNORE INTO ticket (num_ticket, fecha, hora, id_sucursal, codigo_empleado, subtotal, iva_porcentaje, iva_importe, total) VALUES ('20010009', '2025-09-19', '13:36', (SELECT id_sucursal FROM sucursal WHERE cif = 'B12345678'), '033', 31.25, 21.0, 6.56, 37.81);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010009', (SELECT id_producto FROM producto WHERE descripcion = 'Pasta Spaghetti 500g'), 3.0, 2.55);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010009', (SELECT id_producto FROM producto WHERE descripcion = 'Refresco Cola 2L'), 3.0, 3.9);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010009', (SELECT id_producto FROM producto WHERE descripcion = 'Banana (kg)'), 2.0, 3.5);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010009', (SELECT id_producto FROM producto WHERE descripcion = 'Pechuga de Pollo (kg)'), 0.5, 3.1);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010009', (SELECT id_producto FROM producto WHERE descripcion = 'Leche Entera 1L'), 3.0, 2.85);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010009', (SELECT id_producto FROM producto WHERE descripcion = 'Cebolla (kg)'), 0.5, 0.55);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010009', (SELECT id_producto FROM producto WHERE descripcion = 'Azúcar 1kg'), 1.0, 1.1);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010009', (SELECT id_producto FROM producto WHERE descripcion = 'Arroz Redondo 1kg'), 2.0, 2.3);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010009', (SELECT id_producto FROM producto WHERE descripcion = 'Pan Baguette 250g'), 3.0, 2.1);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010009', (SELECT id_producto FROM producto WHERE descripcion = 'Huevos Camperos 12u'), 3.0, 9.3);
INSERT IGNORE INTO pago (num_ticket, forma_pago, autorizacion, importe) VALUES ('20010009', 'TARJETA', '388285', 37.81);

-- factura_011.txt
INSERT IGNORE INTO ticket (num_ticket, fecha, hora, id_sucursal, codigo_empleado, subtotal, iva_porcentaje, iva_importe, total) VALUES ('20010011', '2025-09-21', '11:53', (SELECT id_sucursal FROM sucursal WHERE cif = 'B12345678'), '028', 40.0, 21.0, 8.4, 48.4);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010011', (SELECT id_producto FROM producto WHERE descripcion = 'Azúcar 1kg'), 3.0, 3.3);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010011', (SELECT id_producto FROM producto WHERE descripcion = 'Galletas María 200g'), 2.0, 1.6);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010011', (SELECT id_producto FROM producto WHERE descripcion = 'Huevos Camperos 12u'), 2.0, 6.2);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010011', (SELECT id_producto FROM producto WHERE descripcion = 'Aceite de Oliva 1L'), 1.0, 6.5);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010011', (SELECT id_producto FROM producto WHERE descripcion = 'Café Molido 250g'), 3.0, 11.4);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010011', (SELECT id_producto FROM producto WHERE descripcion = 'Queso Manchego 250g'), 2.0, 8.4);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010011', (SELECT id_producto FROM producto WHERE descripcion = 'Refresco Cola 2L'), 2.0, 2.6);
INSERT IGNORE INTO pago (num_ticket, forma_pago, autorizacion, importe) VALUES ('20010011', 'TARJETA', '539623', 48.4);

-- factura_012.txt
INSERT IGNORE INTO ticket (num_ticket, fecha, hora, id_sucursal, codigo_empleado, subtotal, iva_porcentaje, iva_importe, total) VALUES ('20010012', '2025-09-22', '13:25', (SELECT id_sucursal FROM sucursal WHERE cif = 'B12345678'), '019', 14.2, 21.0, 2.98, 17.18);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010012', (SELECT id_producto FROM producto WHERE descripcion = 'Refresco Cola 2L'), 1.0, 1.3);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010012', (SELECT id_producto FROM producto WHERE descripcion = 'Pasta Spaghetti 500g'), 1.0, 0.85);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010012', (SELECT id_producto FROM producto WHERE descripcion = 'Yogur Natural 125g'), 1.0, 0.45);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010012', (SELECT id_producto FROM producto WHERE descripcion = 'Tomate Triturado 400g'), 3.0, 2.7);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010012', (SELECT id_producto FROM producto WHERE descripcion = 'Sal Fina 1kg'), 1.0, 0.5);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010012', (SELECT id_producto FROM producto WHERE descripcion = 'Queso Manchego 250g'), 2.0, 8.4);
INSERT IGNORE INTO pago (num_ticket, forma_pago, autorizacion, importe) VALUES ('20010012', 'EFECTIVO', NULL, 17.18);

-- factura_013.txt
INSERT IGNORE INTO ticket (num_ticket, fecha, hora, id_sucursal, codigo_empleado, subtotal, iva_porcentaje, iva_importe, total) VALUES ('20010013', '2025-09-23', '16:10', (SELECT id_sucursal FROM sucursal WHERE cif = 'B12345678'), '042', 28.05, 21.0, 5.89, 33.94);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010013', (SELECT id_producto FROM producto WHERE descripcion = 'Yogur Natural 125g'), 3.0, 1.35);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010013', (SELECT id_producto FROM producto WHERE descripcion = 'Queso Manchego 250g'), 3.0, 12.6);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010013', (SELECT id_producto FROM producto WHERE descripcion = 'Galletas María 200g'), 2.0, 1.6);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010013', (SELECT id_producto FROM producto WHERE descripcion = 'Refresco Cola 2L'), 1.0, 1.3);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010013', (SELECT id_producto FROM producto WHERE descripcion = 'Arroz Redondo 1kg'), 3.0, 3.45);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010013', (SELECT id_producto FROM producto WHERE descripcion = 'Pechuga de Pollo (kg)'), 1.25, 7.75);
INSERT IGNORE INTO pago (num_ticket, forma_pago, autorizacion, importe) VALUES ('20010013', 'TARJETA', '997874', 33.94);

-- factura_014.txt
INSERT IGNORE INTO ticket (num_ticket, fecha, hora, id_sucursal, codigo_empleado, subtotal, iva_porcentaje, iva_importe, total) VALUES ('20010014', '2025-09-24', '11:21', (SELECT id_sucursal FROM sucursal WHERE cif = 'B12345678'), '024', 27.76, 21.0, 5.83, 33.59);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010014', (SELECT id_producto FROM producto WHERE descripcion = 'Arroz Redondo 1kg'), 2.0, 2.3);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010014', (SELECT id_producto FROM producto WHERE descripcion = 'Banana (kg)'), 2.0, 3.5);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010014', (SELECT id_producto FROM producto WHERE descripcion = 'Pechuga de Pollo (kg)'), 1.0, 6.2);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010014', (SELECT id_producto FROM producto WHERE descripcion = 'Sal Fina 1kg'), 2.0, 1.0);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010014', (SELECT id_producto FROM producto WHERE descripcion = 'Pan Baguette 250g'), 2.0, 1.4);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010014', (SELECT id_producto FROM producto WHERE descripcion = 'Azúcar 1kg'), 2.0, 2.2);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010014', (SELECT id_producto FROM producto WHERE descripcion = 'Aceite de Oliva 1L'), 1.0, 6.5);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010014', (SELECT id_producto FROM producto WHERE descripcion = 'Manzana Golden (kg)'), 1.25, 1.56);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010014', (SELECT id_producto FROM producto WHERE descripcion = 'Pasta Spaghetti 500g'), 3.0, 2.55);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010014', (SELECT id_producto FROM producto WHERE descripcion = 'Cebolla (kg)'), 0.5, 0.55);
INSERT IGNORE INTO pago (num_ticket, forma_pago, autorizacion, importe) VALUES ('20010014', 'EFECTIVO', NULL, 33.59);

-- factura_015.txt
INSERT IGNORE INTO ticket (num_ticket, fecha, hora, id_sucursal, codigo_empleado, subtotal, iva_porcentaje, iva_importe, total) VALUES ('20010015', '2025-09-25', '15:58', (SELECT id_sucursal FROM sucursal WHERE cif = 'B12345678'), '015', 19.25, 21.0, 4.04, 23.29);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010015', (SELECT id_producto FROM producto WHERE descripcion = 'Pimiento Rojo (kg)'), 1.0, 2.4);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010015', (SELECT id_producto FROM producto WHERE descripcion = 'Pan Baguette 250g'), 2.0, 1.4);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010015', (SELECT id_producto FROM producto WHERE descripcion = 'Tomate Triturado 400g'), 3.0, 2.7);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010015', (SELECT id_producto FROM producto WHERE descripcion = 'Galletas María 200g'), 3.0, 2.4);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010015', (SELECT id_producto FROM producto WHERE descripcion = 'Mantequilla 250g'), 1.0, 1.6);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010015', (SELECT id_producto FROM producto WHERE descripcion = 'Cebolla (kg)'), 2.0, 2.2);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010015', (SELECT id_producto FROM producto WHERE descripcion = 'Huevos Camperos 12u'), 1.0, 3.1);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010015', (SELECT id_producto FROM producto WHERE descripcion = 'Sal Fina 1kg'), 2.0, 1.0);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010015', (SELECT id_producto FROM producto WHERE descripcion = 'Arroz Redondo 1kg'), 1.0, 1.15);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010015', (SELECT id_producto FROM producto WHERE descripcion = 'Refresco Cola 2L'), 1.0, 1.3);
INSERT IGNORE INTO pago (num_ticket, forma_pago, autorizacion, importe) VALUES ('20010015', 'TARJETA', '134875', 23.29);

-- factura_016.txt
INSERT IGNORE INTO ticket (num_ticket, fecha, hora, id_sucursal, codigo_empleado, subtotal, iva_porcentaje, iva_importe, total) VALUES ('20010016', '2025-09-26', '10:34', (SELECT id_sucursal FROM sucursal WHERE cif = 'B12345678'), '033', 23.25, 21.0, 4.88, 28.13);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010016', (SELECT id_producto FROM producto WHERE descripcion = 'Pechuga de Pollo (kg)'), 1.0, 6.2);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010016', (SELECT id_producto FROM producto WHERE descripcion = 'Queso Manchego 250g'), 1.0, 4.2);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010016', (SELECT id_producto FROM producto WHERE descripcion = 'Mantequilla 250g'), 2.0, 3.2);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010016', (SELECT id_producto FROM producto WHERE descripcion = 'Galletas María 200g'), 3.0, 2.4);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010016', (SELECT id_producto FROM producto WHERE descripcion = 'Pimiento Rojo (kg)'), 1.0, 2.4);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010016', (SELECT id_producto FROM producto WHERE descripcion = 'Pan Baguette 250g'), 2.0, 1.4);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010016', (SELECT id_producto FROM producto WHERE descripcion = 'Arroz Redondo 1kg'), 3.0, 3.45);
INSERT IGNORE INTO pago (num_ticket, forma_pago, autorizacion, importe) VALUES ('20010016', 'TARJETA', '819358', 28.13);

-- factura_017.txt
INSERT IGNORE INTO ticket (num_ticket, fecha, hora, id_sucursal, codigo_empleado, subtotal, iva_porcentaje, iva_importe, total) VALUES ('20010017', '2025-09-27', '18:14', (SELECT id_sucursal FROM sucursal WHERE cif = 'B12345678'), '011', 23.73, 21.0, 4.98, 28.71);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010017', (SELECT id_producto FROM producto WHERE descripcion = 'Arroz Redondo 1kg'), 2.0, 2.3);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010017', (SELECT id_producto FROM producto WHERE descripcion = 'Banana (kg)'), 0.5, 0.88);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010017', (SELECT id_producto FROM producto WHERE descripcion = 'Cebolla (kg)'), 2.5, 2.75);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010017', (SELECT id_producto FROM producto WHERE descripcion = 'Pimiento Rojo (kg)'), 1.0, 2.4);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010017', (SELECT id_producto FROM producto WHERE descripcion = 'Huevos Camperos 12u'), 1.0, 3.1);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010017', (SELECT id_producto FROM producto WHERE descripcion = 'Tomate Triturado 400g'), 1.0, 0.9);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010017', (SELECT id_producto FROM producto WHERE descripcion = 'Café Molido 250g'), 3.0, 11.4);
INSERT IGNORE INTO pago (num_ticket, forma_pago, autorizacion, importe) VALUES ('20010017', 'TARJETA', '199052', 28.71);

-- factura_018.txt
INSERT IGNORE INTO ticket (num_ticket, fecha, hora, id_sucursal, codigo_empleado, subtotal, iva_porcentaje, iva_importe, total) VALUES ('20010018', '2025-09-28', '14:51', (SELECT id_sucursal FROM sucursal WHERE cif = 'B12345678'), '028', 47.6, 21.0, 10.0, 57.6);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010018', (SELECT id_producto FROM producto WHERE descripcion = 'Arroz Redondo 1kg'), 2.0, 2.3);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010018', (SELECT id_producto FROM producto WHERE descripcion = 'Aceite de Oliva 1L'), 3.0, 19.5);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010018', (SELECT id_producto FROM producto WHERE descripcion = 'Yogur Natural 125g'), 2.0, 0.9);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010018', (SELECT id_producto FROM producto WHERE descripcion = 'Galletas María 200g'), 3.0, 2.4);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010018', (SELECT id_producto FROM producto WHERE descripcion = 'Café Molido 250g'), 1.0, 3.8);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010018', (SELECT id_producto FROM producto WHERE descripcion = 'Pechuga de Pollo (kg)'), 2.5, 15.5);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010018', (SELECT id_producto FROM producto WHERE descripcion = 'Mantequilla 250g'), 2.0, 3.2);
INSERT IGNORE INTO pago (num_ticket, forma_pago, autorizacion, importe) VALUES ('20010018', 'TARJETA', '643300', 57.6);

-- factura_019.txt
INSERT IGNORE INTO ticket (num_ticket, fecha, hora, id_sucursal, codigo_empleado, subtotal, iva_porcentaje, iva_importe, total) VALUES ('20010019', '2025-09-29', '10:47', (SELECT id_sucursal FROM sucursal WHERE cif = 'B12345678'), '019', 36.52, 21.0, 7.67, 44.19);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010019', (SELECT id_producto FROM producto WHERE descripcion = 'Café Molido 250g'), 2.0, 7.6);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010019', (SELECT id_producto FROM producto WHERE descripcion = 'Yogur Natural 125g'), 2.0, 0.9);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010019', (SELECT id_producto FROM producto WHERE descripcion = 'Azúcar 1kg'), 2.0, 2.2);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010019', (SELECT id_producto FROM producto WHERE descripcion = 'Galletas María 200g'), 3.0, 2.4);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010019', (SELECT id_producto FROM producto WHERE descripcion = 'Manzana Golden (kg)'), 0.5, 0.62);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010019', (SELECT id_producto FROM producto WHERE descripcion = 'Arroz Redondo 1kg'), 1.0, 1.15);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010019', (SELECT id_producto FROM producto WHERE descripcion = 'Cebolla (kg)'), 1.0, 1.1);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010019', (SELECT id_producto FROM producto WHERE descripcion = 'Leche Entera 1L'), 3.0, 2.85);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010019', (SELECT id_producto FROM producto WHERE descripcion = 'Huevos Camperos 12u'), 3.0, 9.3);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010019', (SELECT id_producto FROM producto WHERE descripcion = 'Queso Manchego 250g'), 2.0, 8.4);
INSERT IGNORE INTO pago (num_ticket, forma_pago, autorizacion, importe) VALUES ('20010019', 'EFECTIVO', NULL, 44.19);

-- factura_020.txt
INSERT IGNORE INTO ticket (num_ticket, fecha, hora, id_sucursal, codigo_empleado, subtotal, iva_porcentaje, iva_importe, total) VALUES ('20010020', '2025-09-30', '12:55', (SELECT id_sucursal FROM sucursal WHERE cif = 'B12345678'), '042', 38.0, 21.0, 7.98, 45.98);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010020', (SELECT id_producto FROM producto WHERE descripcion = 'Pechuga de Pollo (kg)'), 2.5, 15.5);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010020', (SELECT id_producto FROM producto WHERE descripcion = 'Aceite de Oliva 1L'), 1.0, 6.5);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010020', (SELECT id_producto FROM producto WHERE descripcion = 'Pan Baguette 250g'), 3.0, 2.1);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010020', (SELECT id_producto FROM producto WHERE descripcion = 'Galletas María 200g'), 2.0, 1.6);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010020', (SELECT id_producto FROM producto WHERE descripcion = 'Tomate Triturado 400g'), 1.0, 0.9);
INSERT IGNORE INTO ticket_linea (num_ticket, id_producto, cantidad, importe) VALUES ('20010020', (SELECT id_producto FROM producto WHERE descripcion = 'Café Molido 250g'), 3.0, 11.4);
INSERT IGNORE INTO pago (num_ticket, forma_pago, autorizacion, importe) VALUES ('20010020', 'EFECTIVO', NULL, 45.98);


COMMIT;
