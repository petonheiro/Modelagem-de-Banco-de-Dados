-- ==================================================================================
-- Script DDL (Data Definition Language) para o Sistema de Gestão da ONG Esperança
-- Baseado nas especificações do Documento Modelo - Experiência Prática 3 (EP3)
-- Ambiente: MySQL
-- ==================================================================================

-- 1. Configuração para garantir a execução limpa
SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='TRADITIONAL,ALLOW_INVALID_DATES';

-- Criação do Schema (Opcional, mas recomendado)
-- CREATE SCHEMA IF NOT EXISTS `ong_esperanca` DEFAULT CHARACTER SET utf8 ;
-- USE `ong_esperanca` ;

-- ==================================================================================
-- 2. Criação das Tabelas Principais (Sem dependências de FKs)
-- ==================================================================================

-- Tabela: USUARIO_SISTEMA
CREATE TABLE IF NOT EXISTS `USUARIO_SISTEMA` (
  `ID_Usuario` INT NOT NULL AUTO_INCREMENT,
  `Nome` VARCHAR(100) NOT NULL,
  `Login` VARCHAR(50) NOT NULL UNIQUE,
  `Senha` VARCHAR(255) NOT NULL COMMENT 'Hash da senha',
  `Perfil` VARCHAR(20) NOT NULL COMMENT 'Ex: Admin, Atendente, Estoquista',
  PRIMARY KEY (`ID_Usuario`)
) ENGINE = InnoDB;

-- Tabela: DOADOR
CREATE TABLE IF NOT EXISTS `DOADOR` (
  `ID_Doador` INT NOT NULL AUTO_INCREMENT,
  `Nome_Razao_Social` VARCHAR(150) NOT NULL,
  `CPF_CNPJ` VARCHAR(18) NULL UNIQUE COMMENT 'Opcional',
  `Telefone` VARCHAR(15) NULL,
  `Email` VARCHAR(100) NULL UNIQUE,
  PRIMARY KEY (`ID_Doador`)
) ENGINE = InnoDB;

-- Tabela: PESSOA_ASSISTIDA
CREATE TABLE IF NOT EXISTS `PESSOA_ASSISTIDA` (
  `ID_Pessoa` INT NOT NULL AUTO_INCREMENT,
  `Nome` VARCHAR(100) NOT NULL,
  `CPF` VARCHAR(14) NULL UNIQUE COMMENT 'Opcional',
  `Data_Nascimento` DATE NOT NULL,
  `Situacao_Atual` VARCHAR(50) NOT NULL COMMENT 'Ex: Morador de Rua, Abrigo, Em Reintegração',
  `Data_Cadastro` DATE NOT NULL,
  PRIMARY KEY (`ID_Pessoa`)
) ENGINE = InnoDB;

-- Tabela: ITEM_ESTOQUE
CREATE TABLE IF NOT EXISTS `ITEM_ESTOQUE` (
  `ID_Item` INT NOT NULL AUTO_INCREMENT,
  `Nome_Item` VARCHAR(100) NOT NULL UNIQUE,
  `Unidade_Medida` VARCHAR(10) NOT NULL COMMENT 'Ex: UN, KG, LT',
  `Estoque_Atual` INT NOT NULL DEFAULT 0,
  `Estoque_Minimo` INT NOT NULL DEFAULT 0,
  PRIMARY KEY (`ID_Item`)
) ENGINE = InnoDB;

-- ==================================================================================
-- 3. Criação das Tabelas com Chaves Estrangeiras (FKs)
-- ==================================================================================

-- Tabela: DOACAO
CREATE TABLE IF NOT EXISTS `DOACAO` (
  `ID_Doacao` INT NOT NULL AUTO_INCREMENT,
  `Data_Recebimento` DATETIME NOT NULL,
  `ID_Doador` INT NOT NULL,
  `ID_Usuario_Registro` INT NOT NULL,
  PRIMARY KEY (`ID_Doacao`),
  INDEX `fk_doacao_doador_idx` (`ID_Doador` ASC),
  INDEX `fk_doacao_usuario_idx` (`ID_Usuario_Registro` ASC),
  CONSTRAINT `fk_doacao_doador`
    FOREIGN KEY (`ID_Doador`)
    REFERENCES `DOADOR` (`ID_Doador`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE,
  CONSTRAINT `fk_doacao_usuario`
    FOREIGN KEY (`ID_Usuario_Registro`)
    REFERENCES `USUARIO_SISTEMA` (`ID_Usuario`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE
) ENGINE = InnoDB;

-- Tabela: ATENDIMENTO
CREATE TABLE IF NOT EXISTS `ATENDIMENTO` (
  `ID_Atendimento` INT NOT NULL AUTO_INCREMENT,
  `Data_Atendimento` DATETIME NOT NULL,
  `Descricao_Atendimento` TEXT NULL,
  `ID_Pessoa` INT NOT NULL,
  `ID_Usuario` INT NOT NULL,
  PRIMARY KEY (`ID_Atendimento`),
  INDEX `fk_atendimento_pessoa_idx` (`ID_Pessoa` ASC),
  INDEX `fk_atendimento_usuario_idx` (`ID_Usuario` ASC),
  CONSTRAINT `fk_atendimento_pessoa`
    FOREIGN KEY (`ID_Pessoa`)
    REFERENCES `PESSOA_ASSISTIDA` (`ID_Pessoa`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE,
  CONSTRAINT `fk_atendimento_usuario`
    FOREIGN KEY (`ID_Usuario`)
    REFERENCES `USUARIO_SISTEMA` (`ID_Usuario`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE
) ENGINE = InnoDB;

-- Tabela: DISTRIBUICAO
CREATE TABLE IF NOT EXISTS `DISTRIBUICAO` (
  `ID_Distribuicao` INT NOT NULL AUTO_INCREMENT,
  `Data_Distribuicao` DATETIME NOT NULL,
  `ID_Pessoa` INT NOT NULL,
  `ID_Usuario` INT NOT NULL,
  PRIMARY KEY (`ID_Distribuicao`),
  INDEX `fk_distribuicao_pessoa_idx` (`ID_Pessoa` ASC),
  INDEX `fk_distribuicao_usuario_idx` (`ID_Usuario` ASC),
  CONSTRAINT `fk_distribuicao_pessoa`
    FOREIGN KEY (`ID_Pessoa`)
    REFERENCES `PESSOA_ASSISTIDA` (`ID_Pessoa`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE,
  CONSTRAINT `fk_distribuicao_usuario`
    FOREIGN KEY (`ID_Usuario`)
    REFERENCES `USUARIO_SISTEMA` (`ID_Usuario`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE
) ENGINE = InnoDB;

-- ==================================================================================
-- 4. Criação das Tabelas Associativas (N:N)
-- ==================================================================================

-- Tabela: ITEM_DOADO (Associa DOACAO e ITEM_ESTOQUE)
CREATE TABLE IF NOT EXISTS `ITEM_DOADO` (
  `ID_Doacao` INT NOT NULL,
  `ID_Item` INT NOT NULL,
  `Quantidade_Doada` INT NOT NULL CHECK (`Quantidade_Doada` > 0),
  `Data_Validade` DATE NULL,
  PRIMARY KEY (`ID_Doacao`, `ID_Item`),
  INDEX `fk_item_doado_item_idx` (`ID_Item` ASC),
  CONSTRAINT `fk_item_doado_doacao`
    FOREIGN KEY (`ID_Doacao`)
    REFERENCES `DOACAO` (`ID_Doacao`)
    ON DELETE CASCADE
    ON UPDATE CASCADE,
  CONSTRAINT `fk_item_doado_item`
    FOREIGN KEY (`ID_Item`)
    REFERENCES `ITEM_ESTOQUE` (`ID_Item`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE
) ENGINE = InnoDB;

-- Tabela: ITEM_DISTRIBUIDO (Associa DISTRIBUICAO e ITEM_ESTOQUE)
CREATE TABLE IF NOT EXISTS `ITEM_DISTRIBUIDO` (
  `ID_Distribuicao` INT NOT NULL,
  `ID_Item` INT NOT NULL,
  `Quantidade_Distribuida` INT NOT NULL CHECK (`Quantidade_Distribuida` > 0),
  PRIMARY KEY (`ID_Distribuicao`, `ID_Item`),
  INDEX `fk_item_distribuido_item_idx` (`ID_Item` ASC),
  CONSTRAINT `fk_item_distribuido_distribuicao`
    FOREIGN KEY (`ID_Distribuicao`)
    REFERENCES `DISTRIBUICAO` (`ID_Distribuicao`)
    ON DELETE CASCADE
    ON UPDATE CASCADE,
  CONSTRAINT `fk_item_distribuido_item`
    FOREIGN KEY (`ID_Item`)
    REFERENCES `ITEM_ESTOQUE` (`ID_Item`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE
) ENGINE = InnoDB;

-- 5. Restauração das configurações originais
SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;

-- Fim do Script DDL
