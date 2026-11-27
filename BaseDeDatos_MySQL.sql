-- Base de datos del laboratorio
-- Ejecutar en MySQL Workbench
CREATE DATABASE IF NOT EXISTS laboratorio_crud CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE laboratorio_crud;

CREATE TABLE IF NOT EXISTS usuarios (
    IdUsuario INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    Nombre VARCHAR(100) NOT NULL,
    Apellido VARCHAR(100) NOT NULL,
    FechaNacimiento DATE NOT NULL,
    FechaDeInsercion DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FechaModificacion DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FechaEliminacion DATETIME NULL
);

DELIMITER $$
DROP PROCEDURE IF EXISTS sp_load$$
CREATE PROCEDURE sp_load()
BEGIN
    SELECT IdUsuario, Nombre, Apellido, FechaNacimiento, FechaDeInsercion, FechaModificacion
    FROM usuarios WHERE FechaEliminacion IS NULL ORDER BY IdUsuario DESC;
END$$

DROP PROCEDURE IF EXISTS sp_read$$
CREATE PROCEDURE sp_read(IN _idUsuario INT)
BEGIN
    SELECT IdUsuario, Nombre, Apellido, FechaNacimiento
    FROM usuarios WHERE IdUsuario = _idUsuario AND FechaEliminacion IS NULL;
END$$

DROP PROCEDURE IF EXISTS sp_insert$$
CREATE PROCEDURE sp_insert(IN _nombre VARCHAR(100), IN _apellido VARCHAR(100), IN _fechaNacimiento DATE)
BEGIN
    INSERT INTO usuarios (Nombre, Apellido, FechaNacimiento)
    VALUES (_nombre, _apellido, _fechaNacimiento);
END$$

DROP PROCEDURE IF EXISTS sp_update$$
CREATE PROCEDURE sp_update(IN _idUsuario INT, IN _nombre VARCHAR(100), IN _apellido VARCHAR(100), IN _fechaNacimiento DATE)
BEGIN
    UPDATE usuarios
    SET Nombre = _nombre, Apellido = _apellido, FechaNacimiento = _fechaNacimiento
    WHERE IdUsuario = _idUsuario AND FechaEliminacion IS NULL;
END$$

DROP PROCEDURE IF EXISTS sp_delete$$
CREATE PROCEDURE sp_delete(IN _idUsuario INT)
BEGIN
    UPDATE usuarios SET FechaEliminacion = CURRENT_TIMESTAMP
    WHERE IdUsuario = _idUsuario AND FechaEliminacion IS NULL;
END$$
DELIMITER ;

-- Ejemplos para probar (quitar los guiones para usar)
-- CALL sp_insert('Ana', 'García', '2000-04-15');
-- CALL sp_insert('Carlos', 'Pérez', '1998-09-22');
