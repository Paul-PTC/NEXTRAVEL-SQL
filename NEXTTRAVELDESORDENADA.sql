CREATE TABLE TipoMantenimiento (
        idTipoMantenimiento INT PRIMARY KEY,
        nombreTipo VARCHAR2(100) NOT NULL,
        descripcion VARCHAR2(200),

        -- UNIQUE: No puede haber dos tipos de mantenimiento con el mismo nombre
        CONSTRAINT uq_nombreTipo UNIQUE (nombreTipo)
    );

-- Tabla: Vehiculo
CREATE TABLE Vehiculo (
    idVehiculo INT PRIMARY KEY,
    placa VARCHAR2(10) NOT NULL,
    marca VARCHAR2(50),
    modelo VARCHAR2(50),
    anio INT,
    fechaVencimientoCirculacion DATE,
    fechaVencimientoSeguro DATE,
    fechaVencimientoRevision DATE,

    -- UNIQUE: No pueden existir dos vehículos con la misma placa
    CONSTRAINT uq_vehiculo_placa UNIQUE (placa)
);

-- Tabla: LugarTuristico
CREATE TABLE LugarTuristico (
    idLugar INT PRIMARY KEY,
    nombre VARCHAR2(100) NOT NULL,
    tipoLugar VARCHAR2(50),
    descripcion VARCHAR2(200),
    latitud NUMBER(10,6) NOT NULL,
    longitud NUMBER(10,6) NOT NULL,

    -- UNIQUE: No pueden existir dos lugares con el mismo nombre
    CONSTRAINT uq_lugar_nombre UNIQUE (nombre)
);

-- Tabla: Ruta
CREATE TABLE Ruta (
    idRuta INT PRIMARY KEY,
    idLugar INT NOT NULL,
    origen VARCHAR2(100) NOT NULL,
    destino VARCHAR2(100) NOT NULL,
    distanciaKM NUMBER(5,2) NOT NULL,
    duracionEstimada DATE NOT NULL,
    descripcion VARCHAR2(300) NOT NULL,
    estado VARCHAR2(50) NOT NULL,

    -- Clave foránea: Cada ruta va asociada a un lugar turístico
    CONSTRAINT fk_ruta_lugar FOREIGN KEY (idLugar) REFERENCES LugarTuristico(idLugar),

    -- UNIQUE: No deben existir dos rutas con el mismo origen y destino
    CONSTRAINT uq_ruta_origen_destino UNIQUE (origen, destino)
);

-- Tabla: Usuario
CREATE TABLE Usuario (
    idUsuario INT PRIMARY KEY,
    usuario VARCHAR2(100) NOT NULL,
    correo VARCHAR2(100) NOT NULL,
    contrasena VARCHAR2(300) NOT NULL,
    rol VARCHAR2(50) NOT NULL,

    -- UNIQUE: No pueden haber dos usuarios con el mismo nombre o correo
    CONSTRAINT uq_usuario_username UNIQUE (usuario),
    CONSTRAINT uq_usuario_correo UNIQUE (correo)
);
insert into usuario(idusuario,usuario,correo,contrasena,rol)
values(1,'marioboss','mario@gmail.com','n2a@','jefe');
insert into usuario(idusuario,usuario,correo,contrasena,rol)
values(12,'marioss','marioo@gmail.com','na@','jefe');
-- Tabla: Cliente
CREATE TABLE Cliente (
    duiCliente VARCHAR2(10) PRIMARY KEY,
    idUsuario INT NOT NULL,
    nombre VARCHAR2(50) NOT NULL,
    apellido VARCHAR2(50) NOT NULL,
    telefono VARCHAR2(20) NOT NULL,
    correo VARCHAR2(100) NOT NULL,
    genero VARCHAR2(15),
    edad INT,
    estado VARCHAR2(20) NOT NULL,
    direccion VARCHAR2(200),
    fechaRegistro DATE NOT NULL,
    fotoPerfil VARCHAR2(255),

    -- Clave foránea: Cada cliente está vinculado a un usuario
    CONSTRAINT fk_cliente_usuario FOREIGN KEY (idUsuario) REFERENCES Usuario(idUsuario),

    -- UNIQUE: No pueden existir dos clientes con el mismo correo
    CONSTRAINT uq_cliente_correo UNIQUE (correo)
);

-- Tabla: RangoEmpleado
CREATE TABLE RangoEmpleado (
    idRango INT PRIMARY KEY,
    nombreRango VARCHAR2(50) NOT NULL,
    descripcion VARCHAR2(200),

    -- UNIQUE: No debe haber dos rangos con el mismo nombre
    CONSTRAINT uq_rango_nombre UNIQUE (nombreRango)
);
insert into RangoEmpleado(idrango,nombrerango,descripcion)
VALUES(1,'JEFE','COORDINA TODO');

-- Tabla: Empleado
CREATE TABLE Empleado (
    duiEmpleado VARCHAR2(10) PRIMARY KEY,
    idUsuario INT NOT NULL,
    idRango INT NOT NULL,
    nombre VARCHAR2(100),
    apellido VARCHAR2(100),
    telefono VARCHAR2(20),
    correo VARCHAR2(100),
    direccion VARCHAR2(150),
    fotoPerfil VARCHAR2(200),
    salario NUMBER(10,2),
    estado VARCHAR2(20),

    -- Claves foráneas
    CONSTRAINT fk_empleado_usuario FOREIGN KEY (idUsuario) REFERENCES Usuario(idUsuario),
    CONSTRAINT fk_empleado_rango FOREIGN KEY (idRango) REFERENCES RangoEmpleado(idRango),

    -- UNIQUE: No pueden haber dos empleados con el mismo correo
    CONSTRAINT uq_empleado_correo UNIQUE (correo)
);

INSERT ALL
INTO empleado (duiempleado,idusuario,idrango,nombre,apellido,telefono,correo,direccion,fotoperfil,salario,estado)VALUES (12345678,1,1,'mARIO','Arteaga',60388255,'marioo@gmail.com','sansalvador,mejicanos','',250.90,'Activo')
INTO empleado (duiempleado,idusuario,idrango,nombre,apellido,telefono,correo,direccion,fotoperfil,salario,estado)VALUES (12349678,1,1,'MARIO','Arteagas',61388255,'mario@gmail.com','sansalvador,mejicanos','',250.90,'Activo')
SELECT 1 FROM DUAL ;

select * from Empleado;

-- Tabla: ItinerarioEmpleado
CREATE TABLE ItinerarioEmpleado (
    idItinerario INT PRIMARY KEY,
    duiEmpleado VARCHAR2(10) NOT NULL,
    idVehiculo INT NOT NULL,
    idRuta INT NOT NULL,
    fecha DATE,
    horaInicio DATE,
    horaFin DATE,
    observaciones VARCHAR2(200),

    -- Claves foráneas
    CONSTRAINT fk_itin_empleado FOREIGN KEY (duiEmpleado) REFERENCES Empleado(duiEmpleado),
    CONSTRAINT fk_itin_vehiculo FOREIGN KEY (idVehiculo) REFERENCES Vehiculo(idVehiculo),
    CONSTRAINT fk_itin_ruta FOREIGN KEY (idRuta) REFERENCES Ruta(idRuta)
);

-- Tabla: HorasPorViaje
CREATE TABLE HorasPorViaje (
    idHorasViaje INT PRIMARY KEY,
    duiEmpleado VARCHAR2(10) NOT NULL,
    idRuta INT NOT NULL,
    fechaViaje DATE,
    horaSalida TIMESTAMP,
    horaLlegada TIMESTAMP,
    duracion VARCHAR2(20),

    -- Claves foráneas
    CONSTRAINT fk_hpv_empleado FOREIGN KEY (duiEmpleado) REFERENCES Empleado(duiEmpleado),
    CONSTRAINT fk_hpv_ruta FOREIGN KEY (idRuta) REFERENCES Ruta(idRuta)
);

-- Tabla: Reserva
CREATE TABLE Reserva (
    idReserva INT PRIMARY KEY,
    duiEmpleado VARCHAR2(10) NOT NULL,
    idRuta INT NOT NULL,
    fechaReserva DATE NOT NULL,
    fechaViaje DATE NOT NULL,
    estado VARCHAR2(20) NOT NULL,
    cantidadPasajeros INT NOT NULL,
    descripcion VARCHAR2(200),

    -- Claves foráneas
    CONSTRAINT fk_reserva_empleado FOREIGN KEY (duiEmpleado) REFERENCES Empleado(duiEmpleado),
    CONSTRAINT fk_reserva_ruta FOREIGN KEY (idRuta) REFERENCES Ruta(idRuta)
);

-- Tabla: BitacoraEmpleado
CREATE TABLE BitacoraEmpleado (
    idBitacora INT PRIMARY KEY,
    duiEmpleado VARCHAR2(10) NOT NULL,
    fechaAccion TIMESTAMP,
    accion VARCHAR2(50),
    descripcion VARCHAR2(255),

    -- Clave foránea: Registro vinculado al empleado
    CONSTRAINT fk_bitacora_empleado FOREIGN KEY (duiEmpleado) REFERENCES Empleado(duiEmpleado)
);

-- Tabla: TipoGasto
CREATE TABLE TipoGasto (
    idTipoGasto INT PRIMARY KEY,
    nombreTipo VARCHAR2(100) NOT NULL,
    descripcion VARCHAR2(200),

    -- UNIQUE: Para evitar tipos de gasto repetidos
    CONSTRAINT uq_tipogasto_nombre UNIQUE (nombreTipo)
);

-- Tabla: Gasto
CREATE TABLE Gasto (
    idGasto INT PRIMARY KEY,
    idTipoGasto INT NOT NULL,
    duiEmpleado VARCHAR2(10) NOT NULL,
    monto NUMBER(10,2),
    fechaGasto DATE,
    descripcion VARCHAR2(200),

    -- Claves foráneas
    CONSTRAINT fk_gasto_tipo FOREIGN KEY (idTipoGasto) REFERENCES TipoGasto(idTipoGasto),
    CONSTRAINT fk_gasto_empleado FOREIGN KEY (duiEmpleado) REFERENCES Empleado(duiEmpleado)
);

-- Tabla: HistorialGasto
CREATE TABLE HistorialGasto (
    idHistorialGasto INT PRIMARY KEY,
    duiEmpleado VARCHAR2(10) NOT NULL,
    fechaGasto DATE NOT NULL,
    totalGasto NUMBER(10,2) NOT NULL,
    observaciones VARCHAR2(300),

    -- Clave foránea
    CONSTRAINT fk_hg_empleado FOREIGN KEY (duiEmpleado) REFERENCES Empleado(duiEmpleado)
);


-- Tabla: HistorialGanancias
CREATE TABLE HistorialGanancias (
    idHistorialGanancia INT PRIMARY KEY,
    duiEmpleado VARCHAR2(10) NOT NULL,
    idGanancia INT NOT NULL,
    totalIngresos NUMBER(10,2) NOT NULL,
    observaciones VARCHAR2(200),
    fechaGenerado DATE NOT NULL,

    -- Claves foráneas
    CONSTRAINT fk_historialganancia_empleado 
        FOREIGN KEY (duiEmpleado) 
        REFERENCES Empleado(duiEmpleado),

    CONSTRAINT fk_historialganancia_ganancia
        FOREIGN KEY (idGanancia)
        REFERENCES Ganancia(idGanancia)
);

-- Tabla: Ganancia
CREATE TABLE Ganancia (
    idGanancia INT PRIMARY KEY,
    duiEmpleado VARCHAR2(10) NOT NULL,
    idReserva INT NOT NULL,
    fechaGanancia DATE NOT NULL,
    descripcion VARCHAR2(200),
    monto NUMBER(10,2) NOT NULL,

    -- Claves foráneas
    CONSTRAINT fk_ganancia_empleado 
        FOREIGN KEY (duiEmpleado) 
        REFERENCES Empleado(duiEmpleado),

    CONSTRAINT fk_ganancia_reserva 
        FOREIGN KEY (idReserva) 
        REFERENCES Reserva(idReserva)
);
-- Tabla: Estado
CREATE TABLE Estado (
    idEstado INT PRIMARY KEY,
    nombreEstado VARCHAR2(50) NOT NULL,

    -- UNIQUE: No debe haber estados repetidos
    CONSTRAINT uq_estado_nombre UNIQUE (nombreEstado)
);

iNSERT into estado (idEstado,nombreEstado)
values(1,'Activo');


-- Tabla: EstadoViaje
CREATE TABLE EstadoViaje (
    idEstadoViaje INT PRIMARY KEY,
    idReserva INT NOT NULL,
    estado VARCHAR2(50) NOT NULL,
    fechaEstado TIMESTAMP NOT NULL,
    observacion VARCHAR2(200),

    -- Clave foránea
    CONSTRAINT fk_estadoviaje_reserva FOREIGN KEY (idReserva) REFERENCES Reserva(idReserva)
);


-- Tabla: UbicacionEmpleado
CREATE TABLE UbicacionEmpleado (
    idUbicacionEmpleado INT PRIMARY KEY,
    duiEmpleado VARCHAR2(10) NOT NULL,
    latitud NUMBER(10,6) NOT NULL,
    longitud NUMBER(10,6) NOT NULL,
    fechaHoraRegistroE TIMESTAMP NOT NULL,

    -- Clave foránea
    CONSTRAINT fk_ubicacion_empleado FOREIGN KEY (duiEmpleado) REFERENCES Empleado(duiEmpleado)
);

-- Tabla: PuntosCliente
CREATE TABLE PuntosCliente (
    idPuntos INT PRIMARY KEY,
    duiCliente VARCHAR2(10) NOT NULL,
    puntosAcumulados INT NOT NULL,
    puntosCanjeados INT NOT NULL,
    ultimaActualizacion TIMESTAMP NOT NULL,

    -- Clave foránea
    CONSTRAINT fk_puntos_cliente FOREIGN KEY (duiCliente) REFERENCES Cliente(duiCliente)
);

-- Tabla: HistorialReserva
CREATE TABLE HistorialReserva (
    idHistorialReserva INT PRIMARY KEY,
    duiCliente VARCHAR2(10) NOT NULL,
    idReserva INT NOT NULL,
    fechaAccion TIMESTAMP NOT NULL,
    accion VARCHAR2(100) NOT NULL,
    descripcion VARCHAR2(255),

    -- Claves foráneas
    CONSTRAINT fk_histreserva_cliente FOREIGN KEY (duiCliente) REFERENCES Cliente(duiCliente),
    CONSTRAINT fk_histreserva_reserva FOREIGN KEY (idReserva) REFERENCES Reserva(idReserva)
);

-- Tabla: Calificacion
CREATE TABLE Calificacion (
    idCalificacion INT PRIMARY KEY,
    idReserva INT NOT NULL,
    calificacion INT NOT NULL,
    fechaCalificacion TIMESTAMP NOT NULL,

    -- Clave foránea
    CONSTRAINT fk_calificacion_reserva FOREIGN KEY (idReserva) REFERENCES Reserva(idReserva)
);

-- Tabla: Feedback
CREATE TABLE Feedback (
    idFeedback INT PRIMARY KEY,
    idReserva INT NOT NULL,
    comentario VARCHAR2(255) NOT NULL,
    fechaComentario TIMESTAMP NOT NULL,

    -- Clave foránea
    CONSTRAINT fk_feedback_reserva FOREIGN KEY (idReserva) REFERENCES Reserva(idReserva)
);

-- Tabla: Soporte
CREATE TABLE Soporte (
    idSoporte INT PRIMARY KEY,
    duiCliente VARCHAR2(10) NOT NULL,
    duiEmpleado VARCHAR2(10) NOT NULL,
    asunto VARCHAR2(100) NOT NULL,
    mensaje VARCHAR2(300) NOT NULL,
    tipo VARCHAR2(50) NOT NULL,
    estado VARCHAR2(50) NOT NULL,
    fechaSolicitud TIMESTAMP NOT NULL,

    -- Claves foráneas
    CONSTRAINT fk_soporte_cliente FOREIGN KEY (duiCliente) REFERENCES Cliente(duiCliente),
    CONSTRAINT fk_soporte_empleado FOREIGN KEY (duiEmpleado) REFERENCES Empleado(duiEmpleado)
);

-- Tabla: PuntosCliente
CREATE TABLE PuntosCliente (
    idPuntos INT PRIMARY KEY,
    duiCliente VARCHAR2(10) NOT NULL,
    puntosAcumulados INT NOT NULL,
    puntosCanjeados INT NOT NULL,
    ultimaActualizacion TIMESTAMP NOT NULL,

    -- Clave foránea
    CONSTRAINT fk_puntos_cliente FOREIGN KEY (duiCliente) REFERENCES Cliente(duiCliente)
);


-- Tabla: Pago
CREATE TABLE Pago (
    idPago INT PRIMARY KEY,
    idReserva INT NOT NULL,    
    monto NUMBER(10,2) NOT NULL,
    fechaPago TIMESTAMP NOT NULL,
    estado VARCHAR2(50) NOT NULL,

    -- Claves foráneas
    CONSTRAINT fk_pago_reserva FOREIGN KEY (idReserva) REFERENCES Reserva(idReserva)
   
);



-- Tabla: Promocion
CREATE TABLE Promocion (
    idPromocion INT PRIMARY KEY,
    nombre VARCHAR2(50) NOT NULL,
    descripcion VARCHAR2(255),
    porcentaje NUMBER(5,2) NOT NULL,
    fechaInicio TIMESTAMP NOT NULL,
    fechaFin TIMESTAMP NOT NULL,
    puntosRequeridos INT,
    estado VARCHAR2(20) NOT NULL
);

-- Tabla: DescuentoAplicado
CREATE TABLE DescuentoAplicado (
    idDescuento INT PRIMARY KEY,
    idReserva INT NOT NULL,
    idPromocion INT NOT NULL,
    montoDescontado NUMBER(10,2) NOT NULL,
    fechaAplicacion TIMESTAMP NOT NULL,

    -- Claves foráneas
    CONSTRAINT fk_descuento_reserva FOREIGN KEY (idReserva) REFERENCES Reserva(idReserva),
    CONSTRAINT fk_descuento_promocion FOREIGN KEY (idPromocion) REFERENCES Promocion(idPromocion)
);

-- Tabla: TiempoEstimadoLlegada
CREATE TABLE TiempoEstimadoLlegada (
    idTiempoEstimado INT PRIMARY KEY,
    idRuta INT NOT NULL,
    idReserva INT NOT NULL,
    tiempoEstimadoMinutos INT NOT NULL,
    fechaHoraCalculo TIMESTAMP NOT NULL,

    -- Claves foráneas
    CONSTRAINT fk_tiempo_ruta FOREIGN KEY (idRuta) REFERENCES Ruta(idRuta),
    CONSTRAINT fk_tiempo_reserva FOREIGN KEY (idReserva) REFERENCES Reserva(idReserva)
);

-- Tabla: CalificacionLugar (con estrellas)
CREATE TABLE CalificacionLugar (
    idCalificacionLugar INT PRIMARY KEY,
    idLugar INT NOT NULL,
    idUsuario INT NOT NULL,
    calificacion INT CHECK (calificacion BETWEEN 1 AND 5),
    comentario VARCHAR2(250),
    fechaCalificacion TIMESTAMP NOT NULL,

    -- Claves foráneas
    CONSTRAINT fk_cal_lugar FOREIGN KEY (idLugar) REFERENCES LugarTuristico(idLugar),
    CONSTRAINT fk_cal_usuario FOREIGN KEY (idUsuario) REFERENCES Usuario(idUsuario)
);

-- Tabla: CodigoVerificacion
CREATE TABLE CodigoVerificacion (
    idCodigo INT PRIMARY KEY,
    idUsuario INT NOT NULL,
    codigo VARCHAR2(10) NOT NULL,
    fechaGenerado TIMESTAMP NOT NULL,
    usado CHAR(1) DEFAULT 'N' CHECK (usado IN ('S', 'N')),

    -- Clave foránea
    CONSTRAINT fk_codver_usuario FOREIGN KEY (idUsuario) REFERENCES Usuario(idUsuario)
);

INSERT INTO CodigoVerificacion (
    idCodigo,
    idUsuario,
    codigo,
    fechaGenerado,
    usado
)
VALUES (
    1,                          -- ID del código
    1,                          -- ID del usuario (debe existir en la tabla Usuario)
    'ABC123',                   -- Código de verificación
    TO_TIMESTAMP('2025-08-24 18:45:00', 'YYYY-MM-DD HH24:MI:SS'), -- Fecha generada
    'N'                         -- Usado: 'N' = No, 'S' = Sí
);
commit;

-- Tabla: RutasGuardadas
CREATE TABLE RutasGuardadas (
    idRutaGuardada INT PRIMARY KEY,
    duiCliente VARCHAR2(10) NOT NULL,
    idRuta INT NOT NULL,
    nombreRuta VARCHAR2(100) NOT NULL,
    fechaGuardado TIMESTAMP NOT NULL,

    -- Claves foráneas
    CONSTRAINT fk_rutaguardada_cliente FOREIGN KEY (duiCliente) REFERENCES Cliente(duiCliente),
    CONSTRAINT fk_rutaguardada_ruta FOREIGN KEY (idRuta) REFERENCES Ruta(idRuta)
);

-- Tabla: Chat
CREATE TABLE Chat (
    idChat INT PRIMARY KEY,
    duiCliente VARCHAR2(10) NOT NULL,
    duiEmpleado VARCHAR2(10) NOT NULL,
    fechaInicio TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    estado VARCHAR2(20),
    ultimoMensaje TIMESTAMP,

    -- Claves foráneas
    CONSTRAINT fk_chat_cliente FOREIGN KEY (duiCliente) REFERENCES Cliente(duiCliente),
    CONSTRAINT fk_chat_empleado FOREIGN KEY (duiEmpleado) REFERENCES Empleado(duiEmpleado)
);

INSERT INTO CHAT (
    IDCHAT,
    DUICLIENTE,
    DUIEMPLEADO,
    FECHAINICIO,
    ESTADO,
    ULTIMOMENSAJE
)
VALUES (
    1,                                  -- ID del chat
    '01234567-9',
    '12345699',
    TO_TIMESTAMP('2025-08-24 18:45:00', 'YYYY-MM-DD HH24:MI:SS'),
    'ACTIVO',
    TO_TIMESTAMP('2025-08-24 20:00:00', 'YYYY-MM-DD HH24:MI:SS')
);


-- Tabla: Mensaje
CREATE TABLE Mensaje (
    idMensaje INT PRIMARY KEY,
    idChat INT NOT NULL,
    duiClienteRemitente VARCHAR2(10),
    duiEmpleadoRemitente VARCHAR2(10),
    contenido CLOB NOT NULL,
    fechaHora TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    leido CHAR(1) DEFAULT 'N' CHECK (leido IN ('S', 'N')),

    -- Claves foráneas
    CONSTRAINT fk_mensaje_chat FOREIGN KEY (idChat) REFERENCES Chat(idChat),
    CONSTRAINT fk_mensaje_cliente FOREIGN KEY (duiClienteRemitente) REFERENCES Cliente(duiCliente),
    CONSTRAINT fk_mensaje_empleado FOREIGN KEY (duiEmpleadoRemitente) REFERENCES Empleado(duiEmpleado)
);

INSERT INTO Mensaje (
    idMensaje,
    idChat,
    duiClienteRemitente,
    duiEmpleadoRemitente,
    contenido,
    fechaHora,
    leido
)
VALUES (
    1, -- ID del mensaje
    1, -- idChat que ya existe
    '01234567-9', -- remitente cliente
    NULL, -- empleado no es remitente aquí
    'Hola, quiero confirmar mi reserva para mañana.',
    TO_TIMESTAMP('2025-08-24 18:50:00', 'YYYY-MM-DD HH24:MI:SS'),
    'N'
);


-- Tabla: Notificacion
CREATE TABLE Notificacion (
    idNotificacion INT PRIMARY KEY,
    duiCliente VARCHAR2(10),
    duiEmpleado VARCHAR2(10),
    idMensaje INT,
    mensaje VARCHAR2(300),
    leido CHAR(1) DEFAULT 'N' CHECK (leido IN ('S', 'N')),
    fechaHora TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    tipo VARCHAR2(50),

    -- Claves foráneas
    CONSTRAINT fk_notif_cliente FOREIGN KEY (duiCliente) REFERENCES Cliente(duiCliente),
    CONSTRAINT fk_notif_empleado FOREIGN KEY (duiEmpleado) REFERENCES Empleado(duiEmpleado),
    CONSTRAINT fk_notif_mensaje FOREIGN KEY (idMensaje) REFERENCES Mensaje(idMensaje)
);

INSERT INTO Notificacion (
    idNotificacion,
    duiCliente,
    duiEmpleado,
    idMensaje,
    mensaje,
    leido,
    fechaHora,
    tipo
)
VALUES (
    1,
    '01234567-9',                -- Cliente
    NULL,                        -- No es notificación para el empleado
    1,                           -- ID del mensaje (empleado respondió)
    '¡Hola! Confirmamos su reserva para mañana a las 10:00 am.',
    'N',
    TO_TIMESTAMP('2025-08-24 18:55:00', 'YYYY-MM-DD HH24:MI:SS'),
    'RESPUESTA_EMPLEADO'
);


-- Tabla: Mantenimiento
CREATE TABLE Mantenimiento (
    idMantenimiento INT PRIMARY KEY,
    idVehiculo INT NOT NULL,
    idGasto INT NOT NULL,
    fechaMantenimiento DATE NOT NULL,
    realizador VARCHAR2(100),
    descripcion VARCHAR2(200),

    -- Claves foráneas
    CONSTRAINT fk_mantenimiento_vehiculo FOREIGN KEY (idVehiculo) REFERENCES Vehiculo(idVehiculo),
    CONSTRAINT fk_mantenimiento_gasto FOREIGN KEY (idGasto) REFERENCES Gasto(idGasto)
);

-- Tabla: DetalleMantenimiento
CREATE TABLE DetalleMantenimiento (
    idDetalleMantenimiento INT PRIMARY KEY,
    idTipoMantenimiento INT NOT NULL,
    idMantenimiento INT NOT NULL,
    descripcion VARCHAR2(200),

    -- Claves foráneas
    CONSTRAINT fk_detalle_tipo FOREIGN KEY (idTipoMantenimiento) REFERENCES TipoMantenimiento(idTipoMantenimiento),
    CONSTRAINT fk_detalle_mantenimiento FOREIGN KEY (idMantenimiento) REFERENCES Mantenimiento(idMantenimiento)
);

-- Tabla: MultimediaPaquete
CREATE TABLE MultimediaPaquete (
    idMultimedia INT PRIMARY KEY,
    idLugar INT NOT NULL,
    url VARCHAR2(255),
    tipo VARCHAR2(50),
    descripcion VARCHAR2(200),

    -- Clave foránea
    CONSTRAINT fk_multimedia_lugar FOREIGN KEY (idLugar) REFERENCES LugarTuristico(idLugar)
);

-- Tabla: Recomendacion
CREATE TABLE Recomendacion (
    idRecomendacion INT PRIMARY KEY,
    duiCliente VARCHAR2(10) NOT NULL,
    tipoLugar VARCHAR2(50) NOT NULL,
    lugarSugerido VARCHAR2(100) NOT NULL,
    descripcion VARCHAR2(200),

    -- Clave foránea
    CONSTRAINT fk_recomendacion_cliente FOREIGN KEY (duiCliente) REFERENCES Cliente(duiCliente)
);

-- Tabla: EstadoEmpleado
CREATE TABLE EstadoEmpleado (
    idEstado INT PRIMARY KEY,
    nombreEstado VARCHAR2(50) NOT NULL,

    -- UNIQUE: Evita nombres de estado repetidos
    CONSTRAINT uq_estadoempleado_nombre UNIQUE (nombreEstado)
);
INSERT INTO EstadoEmpleado(idEstado,nombreEstado)
VALUES(1,'aCTIVO');
-- Tabla: HistorialMantenimiento
CREATE TABLE HistorialMantenimiento (
    idHistorialMantenimiento INT PRIMARY KEY,
    idMantenimiento INT NOT NULL,
    duiEmpleado VARCHAR2(10) NOT NULL,
    fechaAccion TIMESTAMP NOT NULL,
    accion VARCHAR2(50),

    -- Claves foráneas
    CONSTRAINT fk_hist_mant FOREIGN KEY (idMantenimiento) REFERENCES Mantenimiento(idMantenimiento),
    CONSTRAINT fk_hist_empleado FOREIGN KEY (duiEmpleado) REFERENCES Empleado(duiEmpleado)
);

DROP TABLE DetallePago CASCADE CONSTRAINTS;


-- 2) Detalle con FK a Pago
CREATE TABLE DetallePago (
    idDetallePago INT PRIMARY KEY,
    idPago        INT NOT NULL,
    metodo        VARCHAR2(50)  NOT NULL,
    referencia    VARCHAR2(100),
    observacion   VARCHAR2(255),
    CONSTRAINT fk_detalle_pago
      FOREIGN KEY (idPago) REFERENCES Pago(idPago)
      -- opcional:
      -- ON DELETE CASCADE
);

-- Tabla: ActividadUsuario
CREATE TABLE ActividadUsuario (
    idHistorialActividad INT PRIMARY KEY,
    idUsuario INT NOT NULL,
    accion VARCHAR2(100) NOT NULL,
    descripcion VARCHAR2(300) NOT NULL,
    fechaAccion TIMESTAMP NOT NULL,

    -- Clave foránea
    CONSTRAINT fk_actividad_usuario FOREIGN KEY (idUsuario) REFERENCES Usuario(idUsuario)
);

INSERT INTO LugarTuristico (idLugar, nombre, tipoLugar, descripcion, latitud, longitud)
VALUES (3, 'Parque El Boquerón', 'Parque', 'Crater y miradores', 13.734500, -89.293800);

INSERT INTO LugarTuristico (idLugar, nombre, tipoLugar, descripcion, latitud, longitud)
VALUES (2, 'Lago de Coatepeque', 'Lago', 'Aguas turquesa, deportes acuáticos', 13.863900, -89.546100);

INSERT INTO Vehiculo (
  idVehiculo, placa, marca, modelo, anio,
  fechaVencimientoCirculacion, fechaVencimientoSeguro, fechaVencimientoRevision
) VALUES (
  3, 'P123-456', 'Toyota', 'Hilux', 2022,
  TO_DATE('2026-05-31','YYYY-MM-DD'),
  TO_DATE('2026-03-15','YYYY-MM-DD'),
  TO_DATE('2026-04-20','YYYY-MM-DD')
);

INSERT INTO Vehiculo (
  idVehiculo, placa, marca, modelo, anio,
  fechaVencimientoCirculacion, fechaVencimientoSeguro, fechaVencimientoRevision
) VALUES (
  2, 'P987-654', 'Hyundai', 'Santa Fe', 2021,
  TO_DATE('2026-07-31','YYYY-MM-DD'),
  TO_DATE('2026-02-10','YYYY-MM-DD'),
  TO_DATE('2026-06-01','YYYY-MM-DD')
);

INSERT INTO Ruta (
  idRuta, idLugar, origen, destino, distanciaKM, duracionEstimada, descripcion, estado
) VALUES (
  3, 1, 'San Salvador', 'Parque El Boquerón', 22.50,
  TO_DATE('1970-01-01 00:45:00','YYYY-MM-DD HH24:MI:SS'),
  'Subida al volcán, carretera panorámica', 'ACTIVA'
);

INSERT INTO Ruta (
  idRuta, idLugar, origen, destino, distanciaKM, duracionEstimada, descripcion, estado
) VALUES (
  2, 2, 'Santa Ana', 'Lago de Coatepeque', 18.30,
  TO_DATE('1970-01-01 00:35:00','YYYY-MM-DD HH24:MI:SS'),
  'Ruta al lago por carretera CA-8', 'ACTIVA'
);

INSERT INTO ItinerarioEmpleado (
  idItinerario, duiEmpleado, idVehiculo, idRuta, fecha, horaInicio, horaFin, observaciones
) VALUES (
  1, '12345678-9', 1, 1,
  TO_DATE('2025-08-26','YYYY-MM-DD'),
  TO_DATE('2025-08-26 08:00:00','YYYY-MM-DD HH24:MI:SS'),
  TO_DATE('2025-08-26 12:00:00','YYYY-MM-DD HH24:MI:SS'),
  'Salida temprano, clima despejado'
);
INSERT INTO ItinerarioEmpleado
( idItinerario, duiEmpleado, idVehiculo, idRuta, fecha, horaInicio, horaFin, observaciones )
VALUES
(
  12,
  '12345699',           -- ojo: debe existir en EMPLEADO (y normalmente lleva guion '12345678-9')
  3,
  3,
  DATE '2025-08-20',    -- solo fecha
  TO_DATE('2025-08-27 09:10:00','YYYY-MM-DD HH24:MI:SS'),
  TO_DATE('2025-08-26 12:10:00','YYYY-MM-DD HH24:MI:SS'),
  'Visita guiada, regreso antes del mediodia'
);


INSERT INTO TiempoEstimadoLlegada (
    idTiempoEstimado,
    idRuta,
    idReserva,
    tiempoEstimadoMinutos,
    fechaHoraCalculo
) VALUES (
    1,                 -- ID del registro
    3,                 -- Ruta: San Salvador → Parque El Boquerón
    1,                 -- Reserva asociada
    45,                -- Tiempo estimado en minutos
    TO_TIMESTAMP('2025-08-25 08:30:00', 'YYYY-MM-DD HH24:MI:SS')
);

SELECT * FROM Ruta;
SELECT * FROM Reserva;

INSERT INTO Reserva (
    idReserva,
    duiEmpleado,
    idRuta,
    fechaReserva,
    fechaViaje,
    estado,
    cantidadPasajeros,
    descripcion
) VALUES (
    1,
    '12345678',                   -- Empleado asignado
    1,                              -- Ruta: San Salvador → Parque El Boquerón
    TO_DATE('2025-08-24','YYYY-MM-DD'), -- Fecha en que se reservó
    TO_DATE('2025-08-30','YYYY-MM-DD'), -- Fecha del viaje
    'CONFIRMADA',
    3,
    'Reserva para viaje turístico al Parque El Boquerón'
);

-- Insertar una ganancia básica
INSERT INTO Ganancia (idGanancia, duiEmpleado, idReserva, fechaGanancia, descripcion, monto)
VALUES (1, '12345678', 1, TO_DATE('2025-08-25', 'YYYY-MM-DD'), 'Pago por reserva premium', 250.75);

INSERT INTO Gasto (idGasto, idTipoGasto, duiEmpleado, monto, fechaGasto, descripcion)
VALUES (1, 10, '12345678', 35.50, TO_DATE('2025-08-20', 'YYYY-MM-DD'), 'Pasaje en bus hacia cliente');

INSERT INTO TipoGasto (idTipoGasto, nombreTipo, descripcion)
VALUES (10, 'Transporte', 'Gastos relacionados con viajes, pasajes, taxis, buses, combustible, etc.');

-- Ejemplo 1: Mantenimiento de motor
INSERT INTO Mantenimiento (idMantenimiento, idVehiculo, idGasto, fechaMantenimiento, realizador, descripcion)
VALUES (1, 1, 2, TO_DATE('2025-08-20', 'YYYY-MM-DD'), 'Taller Mecánico El Salvador', 'Cambio de aceite y filtros');

INSERT INTO RutasGuardadas (idRutaGuardada, duiCliente, idRuta, nombreRuta, fechaGuardado)
VALUES (1, '01234567-9', 1, 'Ruta Playa El Tunco', SYSTIMESTAMP);

INSERT INTO Feedback (idFeedback, idReserva, comentario, fechaComentario)
VALUES (1, 1, 'El servicio fue excelente, todo salió perfecto.', SYSTIMESTAMP);

commit;


CREATE SEQUENCE seq_ActividadUsuario
START WITH 1
INCREMENT BY 1;

CREATE SEQUENCE seq_ItinerarioEmp
START WITH 1
INCREMENT BY 1;

CREATE SEQUENCE seq_BitacoraEmpleado
START WITH 1
INCREMENT BY 1;

CREATE SEQUENCE seq_Calificacion
START WITH 1
INCREMENT BY 1;

CREATE SEQUENCE seq_CalificaionLugar
START WITH 1
INCREMENT BY 1;

CREATE SEQUENCE seq_Chat
START WITH 1
INCREMENT BY 1;

CREATE SEQUENCE seq_CodigoVerificacion
START WITH 1
INCREMENT BY 1;

CREATE SEQUENCE seq_DescuentoAplicado
START WITH 1
INCREMENT BY 1;

CREATE SEQUENCE seq_DetalleMantenimiento
START WITH 1
INCREMENT BY 1;

CREATE SEQUENCE seq_DetallePago
START WITH 1
INCREMENT BY 1;

CREATE SEQUENCE seq_Estado
START WITH 1
INCREMENT BY 1;

CREATE SEQUENCE seq_EstadoViaje
START WITH 1
INCREMENT BY 1;

CREATE SEQUENCE seq_Feedback
START WITH 1
INCREMENT BY 1;

CREATE SEQUENCE seq_Ganancia
START WITH 1
INCREMENT BY 1;

CREATE SEQUENCE seq_Gasto
START WITH 1
INCREMENT BY 1;

CREATE SEQUENCE seq_HistorialAsignaciones
START WITH 1
INCREMENT BY 1;

CREATE SEQUENCE seq_HistorialGanancias
START WITH 1
INCREMENT BY 1;

CREATE SEQUENCE seq_HistorilaGasto
START WITH 1
INCREMENT BY 1;

CREATE SEQUENCE seq_HisotrialMantenimiento
START WITH 1
INCREMENT BY 1;

CREATE SEQUENCE seq_HistorialReserva
START WITH 1
INCREMENT BY 1;

CREATE SEQUENCE seq_HorasPorViaje
START WITH 1
INCREMENT BY 1;

CREATE SEQUENCE seq_LugarTuristico
START WITH 1
INCREMENT BY 1;

CREATE SEQUENCE seq_Mantenimiento
START WITH 1
INCREMENT BY 1;

CREATE SEQUENCE seq_Mensaje
START WITH 1
INCREMENT BY 1;

CREATE SEQUENCE seq_MetodoPago
START WITH 1
INCREMENT BY 1;

CREATE SEQUENCE seq_Multimedia
START WITH 1
INCREMENT BY 1;

CREATE SEQUENCE seq_Notificacion
START WITH 1
INCREMENT BY 1;

CREATE SEQUENCE seq_Pago
START WITH 1
INCREMENT BY 1;

CREATE SEQUENCE seq_PagoEfectivo
START WITH 1
INCREMENT BY 1;

CREATE SEQUENCE seq_PagoTarjeta
START WITH 1
INCREMENT BY 1;

CREATE SEQUENCE seq_Promocion
START WITH 1
INCREMENT BY 1;

CREATE SEQUENCE seq_PuntosCliente
START WITH 1
INCREMENT BY 1;

CREATE SEQUENCE seq_RangoEmpleado
START WITH 1
INCREMENT BY 1;

CREATE SEQUENCE seq_Recomendacion
START WITH 1
INCREMENT BY 1;

CREATE SEQUENCE seq_Reserva
START WITH 1
INCREMENT BY 1;

CREATE SEQUENCE seq_UbicacionEmpleado
START WITH 1
INCREMENT BY 1;

CREATE SEQUENCE seq_Ruta
START WITH 1
INCREMENT BY 1;

CREATE SEQUENCE seq_rutas_guardadas
START WITH 1
INCREMENT BY 1;

CREATE SEQUENCE seq_SeguimientoEmpleado
START WITH 1
INCREMENT BY 1;

CREATE SEQUENCE seq_Soporte
START WITH 1
INCREMENT BY 1;

CREATE SEQUENCE seq_Tiempoestimado
START WITH 1
INCREMENT BY 1;

CREATE SEQUENCE seq_TipoGasto
START WITH 1
INCREMENT BY 1;

CREATE SEQUENCE seq_TipoMantenimiento
START WITH 1
INCREMENT BY 1;

CREATE SEQUENCE seq_Usuario
START WITH 1
INCREMENT BY 1;

CREATE SEQUENCE seq_Vehiculo
START WITH 1
INCREMENT BY 1;

CREATE SEQUENCE seq_lugar_turistico
START WITH 1
INCREMENT BY 1;



    CREATE OR REPLACE TRIGGER ActividadUsuario
    AFTER INSERT ON USUARIO
    FOR EACH ROW
    BEGIN
        INSERT INTO ACTIVIDADUSUARIO(
        IDHISTORIALACTIVIDAD, 
        IDUSUARIO, 
        ACCION, 
        DESCRIPCION, 
        FECHAACCION
        ) VALUES(
        seq_ActividadUsuario.NEXTVAL,
        :OLD.IDUSUARIO,
        'INSERCION',
        'SE HA INSERTADO UN NUEVO CAMPO EN LA TABLA.',
        SYSDATE
        );
    END;
    /
    
    
    CREATE OR REPLACE TRIGGER ActividadUsuarioACTUALIZAR
    AFTER UPDATE ON USUARIO
    FOR EACH ROW
    BEGIN
        INSERT INTO ACTIVIDADUSUARIO(
        IDHISTORIALACTIVIDAD, 
        IDUSUARIO, 
        ACCION, 
        DESCRIPCION, 
        FECHAACCION
        ) VALUES(
        seq_ActividadUsuario.NEXTVAL,
        :OLD.IDUSUARIO,
        'INSERCION',
        'SE HA INSERTADO UN NUEVO CAMPO EN LA TABLA.',
        SYSDATE
        );
    END;
    /

DROP TRIGGER HistorialAsignaciones;

CREATE OR REPLACE TRIGGER HistorialAsignaciones
AFTER UPDATE ON  RESERVA
FOR EACH ROW
BEGIN
    INSERT INTO HISTORIALASIGNACIONES(
    IDHISTORIALASIG, 
    DUIEMPLEADO, 
    IDRESERVA, 
    FECHAASIGNACION, 
    ACCION
    ) VALUES(
    seq_HistorialAsignaciones.NEXTVAL,
    :OLD.DUIEMPLEADO,
    :OLD.IDRESERVA,
    SYSDATE,
    'ACTUALIZAR'
    );
END;
/


CREATE OR REPLACE TRIGGER HistorialGanancias
AFTER DELETE ON GANANCIA
FOR EACH ROW
BEGIN
    INSERT INTO HISTORIALGANANCIAS(
    IDHISTORIALGANANCIA, 
    DUIEMPLEADO, 
    TOTALINGRESOS, 
    OBSERVACIONES, 
    FECHAGENERADO
    ) VALUES(
    seq_HistorialGanancias.NEXTVAL,
    :OLD.DUIEMPLEADO,
    :OLD.MONTO,
    'BORRADO',
    SYSDATE
    );
END;
/

CREATE OR REPLACE TRIGGER HistorialGasto
AFTER UPDATE ON GASTO
FOR EACH ROW
BEGIN
    INSERT INTO HISTORIALGASTO(
    IDHISTORIALGASTO, 
    DUIEMPLEADO, 
    FECHAGASTO, 
    TOTALGASTO, 
    OBSERVACIONES
    ) VALUES(
    seq_HistorilaGasto.NEXTVAL,
    :OLD.DUIEMPLEADO,
    :OLD.FECHAGASTO,
    :OLD.MONTO,
    'ACTUALIZADO'
    );
END;
/

CREATE OR REPLACE TRIGGER HistorialMantenimiento
AFTER UPDATE ON MANTENIMIENTO
FOR EACH ROW
BEGIN
    INSERT INTO HISTORIALMANTENIMIENTO(
    IDHISTORIALMANTENIMIENTO, 
    IDMANTENIMIENTO, 
    DUIEMPLEADO, 
    FECHAACCION, 
    ACCION
    ) VALUES(
    seq_HisotrialMantenimiento.NEXTVAL,
    :OLD.IDMANTENIMIENTO,
    :OLD.REALIZADOR,
    SYSDATE,
    'ACTUALIZADO'
    );
END;
/


CREATE OR REPLACE TRIGGER HistorialReserva
AFTER UPDATE ON RESERVA
FOR EACH ROW
BEGIN
    INSERT INTO HISTORIALRESERVA(
    IDHISTORIALRESERVA, 
    DUICLIENTE, 
    IDRESERVA, 
    FECHAACCION,
    ACCION,
    DESCRIPCION
    ) VALUES(
    seq_HistorialReserva.NEXTVAL,
    :OLD.DUIEMPLEADO,
    :OLD.IDRESERVA,
    :OLD.FECHARESERVA,
    'ACTUALIZADO',
    :OLD.DESCRIPCION
    );
END;
/




CREATE OR REPLACE TRIGGER BitacoraEmpleado
AFTER UPDATE ON EMPLEADO
FOR EACH ROW
BEGIN
    INSERT INTO BITACORAEMPLEADO(
    idBitacora, 
    duiEmpleado, 
    FECHAACCION,
    ACCION,
    DESCRIPCION
    ) VALUES(
    seq_BitacoraEmpleado.NEXTVAL,
    :OLD.DUIEMPLEADO,
    :OLD.FECHARESERVA,
    'ACTUALIZADO',
    'El Empleado se ha actualizado'
    );
END;
/


INSERT INTO Pago (
    idPago,
    idReserva,
    monto,
    fechaPago,
    estado
) VALUES (
    seq_Pago.NEXTVAL,
    1,                    -- Asegúrate que esta reserva exista
    49.99,
    SYSTIMESTAMP,
    'Pagado'
);

INSERT INTO Pago (
    idPago,
    idReserva,
    monto,
    fechaPago,
    estado
) VALUES (
    seq_Pago.NEXTVAL,
    1,
    89.50,
    SYSTIMESTAMP,
    'Pendiente'
);



-- Insertar en TipoMantenimiento
INSERT INTO TipoMantenimiento (idTipoMantenimiento, nombreTipo, descripcion)
VALUES (seq_TipoMantenimiento.NEXTVAL, 'Cambio de aceite', 'Se cambia el aceite del motor');

-- Insertar en Vehiculo
INSERT INTO Vehiculo (idVehiculo, placa, marca, modelo, anio, fechaVencimientoCirculacion, fechaVencimientoSeguro, fechaVencimientoRevision)
VALUES (seq_Vehiculo.NEXTVAL, 'P123XYZ', 'Toyota', 'Corolla', 2020, TO_DATE('2025-12-31', 'YYYY-MM-DD'), TO_DATE('2025-11-30', 'YYYY-MM-DD'), TO_DATE('2025-10-31', 'YYYY-MM-DD'));

-- Insertar en LugarTuristico
INSERT INTO LugarTuristico (idLugar, nombre, tipoLugar, descripcion, latitud, longitud)
VALUES (seq_LugarTuristico.NEXTVAL, 'Playa El Tunco', 'Playa', 'Playa muy visitada por surfistas.', 13.4945, -89.3900);

-- Insertar en Ruta
INSERT INTO Ruta (idRuta, idLugar, origen, destino, distanciaKM, duracionEstimada, descripcion, estado)
VALUES (
    seq_Ruta.NEXTVAL, 
    1,  -- Reemplaza con el ID real de LugarTuristico insertado arriba si es necesario
    'San Salvador', 
    'Playa El Tunco', 
    42.5, 
    TO_DATE('00:45', 'HH24:MI'), 
    'Ruta desde San Salvador hasta el Tunco', 
    'Activo'
);

-- Insertar en TipoGasto
INSERT INTO TipoGasto (idTipoGasto, nombreTipo, descripcion)
VALUES (seq_TipoGasto.NEXTVAL, 'Combustible', 'Gasto en combustible para vehículos');

-- Insertar en MetodoPago
INSERT INTO MetodoPago (idMetodoPago, nombreMetodo, descripcion)
VALUES (seq_MetodoPago.NEXTVAL, 'Tarjeta de Crédito', 'Pago realizado con tarjeta bancaria');

-- Insertar en Promocion
INSERT INTO Promocion (idPromocion, nombre, descripcion, porcentaje, fechaInicio, fechaFin, puntosRequeridos, estado)
VALUES (
    seq_Promocion.NEXTVAL, 
    'Descuento Verano', 
    '20% de descuento en rutas turísticas de playa', 
    20.00, 
    SYSTIMESTAMP, 
    SYSTIMESTAMP + INTERVAL '30' DAY, 
    100, 
    'Activo'
);

-- Insertar en EstadoViaje
INSERT INTO EstadoViaje (idEstadoViaje, idReserva, estado, fechaEstado, observacion)
VALUES (seq_EstadoViaje.NEXTVAL, 1, 'En camino', SYSTIMESTAMP, 'Salió a tiempo');

-- Insertar en MultimediaPaquete
INSERT INTO MultimediaPaquete (idMultimedia, idLugar, url, tipo, descripcion)
VALUES (seq_Multimedia.NEXTVAL, 1, 'https://imagenes.com/tunco.jpg', 'imagen', 'Vista aérea de la playa');

-- Insertar en TiempoEstimadoLlegada
INSERT INTO TiempoEstimadoLlegada (idTiempoEstimado, idRuta, idReserva, tiempoEstimadoMinutos, fechaHoraCalculo)
VALUES (seq_Tiempoestimado.NEXTVAL, 1, 1, 45, SYSTIMESTAMP);

-- Insertar en CalificacionLugar
INSERT INTO CalificacionLugar (idCalificacionLugar, idLugar, idUsuario, calificacion, comentario, fechaCalificacion)
VALUES (seq_CalificaionLugar.NEXTVAL, 1, 1, 5, 'Lugar hermoso para visitar con la familia.', SYSTIMESTAMP);

-- Insertar en UbicacionEmpleado
INSERT INTO UbicacionEmpleado (idUbicacionEmpleado, duiEmpleado, latitud, longitud, fechaHoraRegistroE)
VALUES (seq_UbicacionEmpleado.NEXTVAL, '12345678', 13.6989, -89.1914, SYSTIMESTAMP);

-- Insertar en Recomendacion
INSERT INTO Recomendacion (idRecomendacion, duiCliente, tipoLugar, lugarSugerido, descripcion)
VALUES (seq_Recomendacion.NEXTVAL, '12345678', 'Montaña', 'Cerro Verde', 'Ideal para senderismo y vistas panorámicas');

-- Insertar en RutasGuardadas
INSERT INTO RutasGuardadas (idRutaGuardada, duiCliente, idRuta, nombreRuta, fechaGuardado)
VALUES (seq_RutasGuardadas.NEXTVAL, '12345678', 1, 'Ruta a El Tunco', SYSTIMESTAMP);




INSERT INTO Empleado (
    idEmpleado,
    nombre,
    apellido,
    cargo,
    salario
) VALUES (1, 'Carlos', 'Ramírez', 'Administrador', 1200.00);

INSERT INTO Empleado (
    idEmpleado,
    nombre,
    apellido,
    cargo,
    salario
) VALUES (2, 'Ana', 'Morales', 'Conductor', 950.00);

INSERT INTO Empleado (
    idEmpleado,
    nombre,
    apellido,
    cargo,
    salario
) VALUES (3, 'Luis', 'Gómez', 'Auxiliar', 750.00);

------------------------------------------------------------------------------------------------------------------------------------------------------------
SELECT * FROM USUARIO;

SELECT * FROM RANGO;

SELECT SEQ_USUARIO.NEXTVAL FROM DUAL;

CREATE OR REPLACE TRIGGER BitacoraEmpleado
AFTER UPDATE ON EMPLEADO
FOR EACH ROW
BEGIN
    INSERT INTO BITACORAEMPLEADO(
        idBitacora, 
        duiEmpleado, 
        FECHAACCION,
        ACCION,
        DESCRIPCION
    ) VALUES(
        seq_BitacoraEmpleado.NEXTVAL,
        :OLD.DUIEMPLEADO,
        SYSDATE,
        'ACTUALIZADO',
        'El Empleado se ha actualizado'
    );
END;
/

DROP TRIGGER trg_insert_usuario;

CREATE OR REPLACE TRIGGER trg_insert_usuario
AFTER INSERT ON USUARIO
FOR EACH ROW
BEGIN
    INSERT INTO ACTIVIDADUSUARIO (
        IDHISTORIALACTIVIDAD,
        IDUSUARIO,
        ACCION,
        DESCRIPCION,
        FECHAACCION
    ) VALUES (
        SEQ_ACTIVIDADUSUARIO.NEXTVAL,
        :NEW.IDUSUARIO,
        'CREACIÓN',
        'Se creó un nuevo usuario',
        SYSDATE
    );
END;
/
SELECT sequence_name FROM user_sequences WHERE sequence_name = 'SEQ_ACTIVIDADUSUARIO';
DROP TRIGGER trg_insert_usuario;


SELECT line, position, text
FROM user_errors
WHERE name = 'ACTIVIDADUSUARIO'
AND type = 'TRIGGER'
ORDER BY line, position;

COMMIT;

SELECT trigger_name, status, description
FROM user_triggers
WHERE trigger_name = 'TRG_INSERT_USUARIO';

SELECT line, position, text
FROM user_errors
WHERE name = 'TRG_INSERT_USUARIO'
AND type = 'TRIGGER'
ORDER BY line, position;

INSERT INTO USUARIO (IDUSUARIO, USUARIO, CORREO, CONTRASENA, ROL) 
VALUES (SEQ_USUARIO.NEXTVAL, 'juanPerez', 'juan.perez@example.com', 'xsxasew1244', 'empleado');

ALTER TRIGGER trg_insert_usuario COMPILE;
SHOW ERRORS TRIGGER trg_insert_usuario;

SELECT trigger_name, status FROM user_triggers WHERE table_name = 'USUARIO';

DROP TRIGGER ACTIVIDADUSUARIO;
SELECT trigger_name, status FROM user_triggers WHERE table_name = 'ACTIVIDADUSUARIO';


ALTER TABLE ACTIVIDADUSUARIO
DROP CONSTRAINT FK_ACTIVIDAD_USUARIO;

ALTER TABLE ACTIVIDADUSUARIO
ADD CONSTRAINT FK_ACTIVIDAD_USUARIO
FOREIGN KEY (IDUSUARIO)
REFERENCES USUARIO(IDUSUARIO)
ON DELETE CASCADE;

select * from ruta;

select * from vehiculo;

CREATE SEQUENCE seq_calificaion_lugar
START WITH 1
INCREMENT BY 1;

-- Ejemplo 1: Calificación máxima
INSERT INTO Calificacion (idCalificacion, idReserva, calificacion, fechaCalificacion)
VALUES (1, 1, 5, SYSTIMESTAMP);

CREATE SEQUENCE seq_tipo_gasto
START WITH 1
INCREMENT BY 1;

INSERT INTO Soporte (idSoporte, duiCliente, duiEmpleado, asunto, mensaje, tipo, estado, fechaSolicitud)
VALUES (1, '01234567-9', '12345678', 'Problema con reserva', 
        'Hola, mi reserva no aparece en el sistema y necesito confirmarla.', 
        'Consulta', 'Pendiente', SYSTIMESTAMP);
        
INSERT INTO HorasPorViaje (idHorasViaje, duiEmpleado, idRuta, fechaViaje, horaSalida, horaLlegada, duracion)
VALUES (1, '12345678', 1, TO_DATE('2025-08-20', 'YYYY-MM-DD'), 
        TO_TIMESTAMP('2025-08-20 07:30:00', 'YYYY-MM-DD HH24:MI:SS'), 
        TO_TIMESTAMP('2025-08-20 09:00:00', 'YYYY-MM-DD HH24:MI:SS'), 
        '1h 30m');
        
CREATE SEQUENCE seq_horas_por_viaje
START WITH 1
INCREMENT BY 1;

INSERT INTO Recomendacion (idRecomendacion, duiCliente, tipoLugar, lugarSugerido, descripcion)
VALUES (1, '01234567-9', 'Playa', 'Playa El Tunco', 'Un lugar perfecto para surfear y disfrutar del atardecer.');

CREATE SEQUENCE seq_rango_empleado
START WITH 1
INCREMENT BY 1;

INSERT INTO PuntosCliente (idPuntos, duiCliente, puntosAcumulados, puntosCanjeados, ultimaActualizacion)
VALUES (1, '01234567-9', 1200, 300, SYSTIMESTAMP);

commit;