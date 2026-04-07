-- ----------------------------------------------------------------------------
-- MySQL Workbench Migration
-- Migrated Schemata: Instituto
-- Source Schemata: Instituto
-- Created: Mon Apr  6 20:32:48 2026
-- Workbench Version: 8.0.41
-- ----------------------------------------------------------------------------

SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------------------------------------------------------
-- Schema Instituto
-- ----------------------------------------------------------------------------
DROP SCHEMA IF EXISTS `Instituto` ;
CREATE SCHEMA IF NOT EXISTS `Instituto` ;

-- ----------------------------------------------------------------------------
-- Table Instituto.Docente
-- ----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `Instituto`.`Docente` (
  `IdDocente` INT NOT NULL,
  `Nombre` VARCHAR(100) CHARACTER SET 'utf8mb4' NULL,
  `Especialidad` VARCHAR(100) CHARACTER SET 'utf8mb4' NULL,
  PRIMARY KEY (`IdDocente`));

-- ----------------------------------------------------------------------------
-- Table Instituto.Estudiante
-- ----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `Instituto`.`Estudiante` (
  `IdEstudiante` INT NOT NULL,
  `Nombre` VARCHAR(100) CHARACTER SET 'utf8mb4' NULL,
  `Edad` INT NULL,
  PRIMARY KEY (`IdEstudiante`),
  INDEX `idx_nombre_estudiante` (`Nombre` ASC) VISIBLE);

-- ----------------------------------------------------------------------------
-- Table Instituto.Carrera
-- ----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `Instituto`.`Carrera` (
  `IdCarrera` INT NOT NULL,
  `Nombre` VARCHAR(100) CHARACTER SET 'utf8mb4' NULL,
  PRIMARY KEY (`IdCarrera`));

-- ----------------------------------------------------------------------------
-- Table Instituto.Materia
-- ----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `Instituto`.`Materia` (
  `IdMateria` INT NOT NULL,
  `Nombre` VARCHAR(100) CHARACTER SET 'utf8mb4' NULL,
  `IdDocente` INT NULL,
  PRIMARY KEY (`IdMateria`),
  CONSTRAINT `FK__Materia__IdDocen__3C69FB99`
    FOREIGN KEY (`IdDocente`)
    REFERENCES `Instituto`.`Docente` (`IdDocente`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION);

-- ----------------------------------------------------------------------------
-- Table Instituto.Inscripcion
-- ----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `Instituto`.`Inscripcion` (
  `IdInscripcion` INT NOT NULL,
  `IdEstudiante` INT NULL,
  `IdMateria` INT NULL,
  `Fecha` DATE NULL,
  PRIMARY KEY (`IdInscripcion`),
  CONSTRAINT `FK__Inscripci__IdEst__3F466844`
    FOREIGN KEY (`IdEstudiante`)
    REFERENCES `Instituto`.`Estudiante` (`IdEstudiante`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `FK__Inscripci__IdMat__403A8C7D`
    FOREIGN KEY (`IdMateria`)
    REFERENCES `Instituto`.`Materia` (`IdMateria`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION);

-- ----------------------------------------------------------------------------
-- View Instituto.Vista_Inscripciones
-- ----------------------------------------------------------------------------
-- USE `Instituto`;
-- CREATE  OR REPLACE VIEW Vista_Inscripciones AS
-- SELECT 
--     e.Nombre AS Estudiante,
--     m.Nombre AS Materia,
--     d.Nombre AS Docente,
--     i.Fecha
-- FROM Inscripcion i
-- INNER JOIN Estudiante e ON i.IdEstudiante = e.IdEstudiante
-- INNER JOIN Materia m ON i.IdMateria = m.IdMateria
-- INNER JOIN Docente d ON m.IdDocente = d.IdDocente;;
SET FOREIGN_KEY_CHECKS = 1;
