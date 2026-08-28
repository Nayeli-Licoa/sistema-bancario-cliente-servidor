use system_bank;

CREATE TABLE Cliente  (
    idCliente INT AUTO_INCREMENT PRIMARY KEY,
    cedula VARCHAR(20) NOT NULL UNIQUE,
    nombres VARCHAR(150) NOT NULL,
    apellidos VARCHAR(150) NOT NULL,
    telefono VARCHAR(20),
    correo VARCHAR(120),
    estado ENUM('ACTIVO', 'INACTIVO') DEFAULT 'ACTIVO'
);

CREATE TABLE Cuenta (
    numeroCuenta INT PRIMARY KEY,
    tipoCuenta VARCHAR(20) NOT NULL ,
    fechaCreacion datetime ,
    saldo decimal(10,2),
    estado VARCHAR(20),
    id_Cliente int,
    foreign key (id_Cliente) REFERENCES Cliente(id_Cliente)
);

CREATE TABLE Movimiento(
idMovimiento bigint primary key,
fecha datetime NOT NULL,
tipo varchar(30)NOT NULL,
monto decimal(10,2)NOT NULL,
saldoAnterior decimal(10,2)NOT NULL,
SaldoActual decimal(10,2)NOT NULL,
numeroCuenta int,
foreign key (numeroCuenta) references cuenta(numeroCuenta)

);

CREATE TABLE Credencial (
    idCredencial INT AUTO_INCREMENT PRIMARY KEY,
    idCliente INT NOT NULL UNIQUE,
    pin_hash VARCHAR(255) NOT NULL,
    estado ENUM('ACTIVO', 'INACTIVO') DEFAULT 'ACTIVO',
    FOREIGN KEY (idCliente) REFERENCES Cliente(idCliente)
);


DROP TABLE IF EXISTS Movimiento;
DROP TABLE IF EXISTS Cuenta;
DROP TABLE IF EXISTS Cliente;
