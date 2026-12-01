CREATE DATABASE IF NOT EXISTS mercado_gogo CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE mercado_gogo;
SET NAMES utf8mb4;
DROP TABLE IF EXISTS fotos, produtos, categorias, _prisma_migrations;

CREATE TABLE `categorias` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `nome` VARCHAR(30) NOT NULL,
    `icone` VARCHAR(10) NOT NULL,

    UNIQUE INDEX `categorias_nome_key`(`nome`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

CREATE TABLE `produtos` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `nome` VARCHAR(60) NOT NULL,
    `marca` VARCHAR(30) NOT NULL,
    `unidade` VARCHAR(10) NOT NULL,
    `preco` DECIMAL(10, 2) NOT NULL,
    `estoque` INTEGER NOT NULL DEFAULT 0,
    `destaque` BOOLEAN NOT NULL DEFAULT false,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,
    `categoriaId` INTEGER NOT NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

CREATE TABLE `fotos` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `descricao` VARCHAR(40) NOT NULL,
    `url` TEXT NOT NULL,
    `produtoId` INTEGER NOT NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

ALTER TABLE `produtos` ADD CONSTRAINT `produtos_categoriaId_fkey` FOREIGN KEY (`categoriaId`) REFERENCES `categorias`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `fotos` ADD CONSTRAINT `fotos_produtoId_fkey` FOREIGN KEY (`produtoId`) REFERENCES `produtos`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

CREATE TABLE _prisma_migrations (
    id VARCHAR(36) PRIMARY KEY NOT NULL,
    checksum VARCHAR(64) NOT NULL,
    finished_at DATETIME(3) NULL,
    migration_name VARCHAR(255) NOT NULL,
    logs TEXT NULL,
    rolled_back_at DATETIME(3) NULL,
    started_at DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    applied_steps_count INTEGER UNSIGNED NOT NULL DEFAULT 0
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
INSERT INTO _prisma_migrations (id, checksum, finished_at, migration_name, applied_steps_count)
VALUES ('ddae32b4-5c55-4c06-9767-22d971d3af88', 'e4686e6bbb0738339e04575d646234f7db47257fee8dcf0984b22d6df790d9c1', NOW(3), '20261126120000_init', 1);

INSERT INTO `categorias` (`id`, `nome`, `icone`) VALUES (1,'Alimentação','🥫');
INSERT INTO `categorias` (`id`, `nome`, `icone`) VALUES (2,'Hortifruti','🥬');
INSERT INTO `categorias` (`id`, `nome`, `icone`) VALUES (3,'Limpeza','🧽');
INSERT INTO `produtos` (`id`, `nome`, `marca`, `unidade`, `preco`, `estoque`, `destaque`, `createdAt`, `updatedAt`, `categoriaId`) VALUES (1,'Arroz Branco Tipo 1 5kg','Tio João','pct',27.90,80,1,'2026-11-26 20:47:37.151','2026-11-26 20:47:37.151',1);
INSERT INTO `produtos` (`id`, `nome`, `marca`, `unidade`, `preco`, `estoque`, `destaque`, `createdAt`, `updatedAt`, `categoriaId`) VALUES (2,'Feijão Preto 1kg','Camil','pct',8.49,120,0,'2026-11-26 20:47:37.155','2026-11-26 20:47:37.155',1);
INSERT INTO `produtos` (`id`, `nome`, `marca`, `unidade`, `preco`, `estoque`, `destaque`, `createdAt`, `updatedAt`, `categoriaId`) VALUES (3,'Macarrão Espaguete 500g','Renata','pct',4.79,150,0,'2026-11-26 20:47:37.158','2026-11-26 20:47:37.158',1);
INSERT INTO `produtos` (`id`, `nome`, `marca`, `unidade`, `preco`, `estoque`, `destaque`, `createdAt`, `updatedAt`, `categoriaId`) VALUES (4,'Óleo de Soja 900ml','Soya','un',7.99,90,0,'2026-11-26 20:47:37.161','2026-11-26 20:47:37.161',1);
INSERT INTO `produtos` (`id`, `nome`, `marca`, `unidade`, `preco`, `estoque`, `destaque`, `createdAt`, `updatedAt`, `categoriaId`) VALUES (5,'Café Torrado e Moído 500g','Melitta','pct',21.90,60,1,'2026-11-26 20:47:37.164','2026-11-26 20:47:37.164',1);
INSERT INTO `produtos` (`id`, `nome`, `marca`, `unidade`, `preco`, `estoque`, `destaque`, `createdAt`, `updatedAt`, `categoriaId`) VALUES (6,'Leite Integral 1L','Piracanjuba','L',5.49,200,0,'2026-11-26 20:47:37.167','2026-11-26 20:47:37.167',1);
INSERT INTO `produtos` (`id`, `nome`, `marca`, `unidade`, `preco`, `estoque`, `destaque`, `createdAt`, `updatedAt`, `categoriaId`) VALUES (7,'Açúcar Refinado 1kg','União','pct',4.99,110,0,'2026-11-26 20:47:37.170','2026-11-26 20:47:37.170',1);
INSERT INTO `produtos` (`id`, `nome`, `marca`, `unidade`, `preco`, `estoque`, `destaque`, `createdAt`, `updatedAt`, `categoriaId`) VALUES (8,'Pão de Forma 500g','Pullman','pct',9.90,40,0,'2026-11-26 20:47:37.173','2026-11-26 20:47:37.173',1);
INSERT INTO `produtos` (`id`, `nome`, `marca`, `unidade`, `preco`, `estoque`, `destaque`, `createdAt`, `updatedAt`, `categoriaId`) VALUES (9,'Ovos Brancos','Granja Mantiqueira','dz',12.90,50,1,'2026-11-26 20:47:37.176','2026-11-26 20:47:37.176',1);
INSERT INTO `produtos` (`id`, `nome`, `marca`, `unidade`, `preco`, `estoque`, `destaque`, `createdAt`, `updatedAt`, `categoriaId`) VALUES (10,'Biscoito Recheado 130g','Oreo','pct',3.99,8,0,'2026-11-26 20:47:37.181','2026-11-26 20:47:37.181',1);
INSERT INTO `produtos` (`id`, `nome`, `marca`, `unidade`, `preco`, `estoque`, `destaque`, `createdAt`, `updatedAt`, `categoriaId`) VALUES (11,'Molho de Tomate 340g','Pomarola','un',3.29,95,0,'2026-11-26 20:47:37.183','2026-11-26 20:47:37.183',1);
INSERT INTO `produtos` (`id`, `nome`, `marca`, `unidade`, `preco`, `estoque`, `destaque`, `createdAt`, `updatedAt`, `categoriaId`) VALUES (12,'Queijo Mussarela','Tirolez','kg',44.90,15,0,'2026-11-26 20:47:37.185','2026-11-26 20:47:37.185',1);
INSERT INTO `produtos` (`id`, `nome`, `marca`, `unidade`, `preco`, `estoque`, `destaque`, `createdAt`, `updatedAt`, `categoriaId`) VALUES (13,'Banana Prata','Hortifruti Local','kg',6.99,70,1,'2026-11-26 20:47:37.194','2026-11-26 20:47:37.194',2);
INSERT INTO `produtos` (`id`, `nome`, `marca`, `unidade`, `preco`, `estoque`, `destaque`, `createdAt`, `updatedAt`, `categoriaId`) VALUES (14,'Maçã Gala','Fischer','kg',9.98,55,0,'2026-11-26 20:47:37.197','2026-11-26 20:47:37.197',2);
INSERT INTO `produtos` (`id`, `nome`, `marca`, `unidade`, `preco`, `estoque`, `destaque`, `createdAt`, `updatedAt`, `categoriaId`) VALUES (15,'Tomate Italiano','Hortifruti Local','kg',8.49,40,1,'2026-11-26 20:47:37.199','2026-11-26 20:47:37.199',2);
INSERT INTO `produtos` (`id`, `nome`, `marca`, `unidade`, `preco`, `estoque`, `destaque`, `createdAt`, `updatedAt`, `categoriaId`) VALUES (16,'Alface Crespa','Horta Orgânica','un',3.49,30,0,'2026-11-26 20:47:37.201','2026-11-26 20:47:37.201',2);
INSERT INTO `produtos` (`id`, `nome`, `marca`, `unidade`, `preco`, `estoque`, `destaque`, `createdAt`, `updatedAt`, `categoriaId`) VALUES (17,'Cenoura','Hortifruti Local','kg',4.99,45,0,'2026-11-26 20:47:37.205','2026-11-26 20:47:37.205',2);
INSERT INTO `produtos` (`id`, `nome`, `marca`, `unidade`, `preco`, `estoque`, `destaque`, `createdAt`, `updatedAt`, `categoriaId`) VALUES (18,'Batata Inglesa','Hortifruti Local','kg',5.79,100,0,'2026-11-26 20:47:37.208','2026-11-26 20:47:37.208',2);
INSERT INTO `produtos` (`id`, `nome`, `marca`, `unidade`, `preco`, `estoque`, `destaque`, `createdAt`, `updatedAt`, `categoriaId`) VALUES (19,'Cebola','Hortifruti Local','kg',4.49,85,0,'2026-11-26 20:47:37.210','2026-11-26 20:47:37.210',2);
INSERT INTO `produtos` (`id`, `nome`, `marca`, `unidade`, `preco`, `estoque`, `destaque`, `createdAt`, `updatedAt`, `categoriaId`) VALUES (20,'Laranja Pera','Citrus Sul','kg',3.99,120,0,'2026-11-26 20:47:37.212','2026-11-26 20:47:37.212',2);
INSERT INTO `produtos` (`id`, `nome`, `marca`, `unidade`, `preco`, `estoque`, `destaque`, `createdAt`, `updatedAt`, `categoriaId`) VALUES (21,'Morango 250g','Vale do Caí','bdj',9.90,6,0,'2026-11-26 20:47:37.215','2026-11-26 20:47:37.215',2);
INSERT INTO `produtos` (`id`, `nome`, `marca`, `unidade`, `preco`, `estoque`, `destaque`, `createdAt`, `updatedAt`, `categoriaId`) VALUES (22,'Abacate','Hortifruti Local','kg',8.90,25,0,'2026-11-26 20:47:37.218','2026-11-26 20:47:37.218',2);
INSERT INTO `produtos` (`id`, `nome`, `marca`, `unidade`, `preco`, `estoque`, `destaque`, `createdAt`, `updatedAt`, `categoriaId`) VALUES (23,'Detergente Líquido 500ml','Ypê','un',2.69,160,1,'2026-11-26 20:47:37.223','2026-11-26 20:47:37.223',3);
INSERT INTO `produtos` (`id`, `nome`, `marca`, `unidade`, `preco`, `estoque`, `destaque`, `createdAt`, `updatedAt`, `categoriaId`) VALUES (24,'Sabão em Pó 1,6kg','Omo','pct',24.90,35,0,'2026-11-26 20:47:37.226','2026-11-26 20:47:37.226',3);
INSERT INTO `produtos` (`id`, `nome`, `marca`, `unidade`, `preco`, `estoque`, `destaque`, `createdAt`, `updatedAt`, `categoriaId`) VALUES (25,'Água Sanitária 2L','Qboa','L',7.49,70,0,'2026-11-26 20:47:37.228','2026-11-26 20:47:37.228',3);
INSERT INTO `produtos` (`id`, `nome`, `marca`, `unidade`, `preco`, `estoque`, `destaque`, `createdAt`, `updatedAt`, `categoriaId`) VALUES (26,'Desinfetante 2L Lavanda','Pinho Sol','L',12.90,45,0,'2026-11-26 20:47:37.231','2026-11-26 20:47:37.231',3);
INSERT INTO `produtos` (`id`, `nome`, `marca`, `unidade`, `preco`, `estoque`, `destaque`, `createdAt`, `updatedAt`, `categoriaId`) VALUES (27,'Esponja Multiuso c/ 4','Scotch-Brite','pct',8.99,60,0,'2026-11-26 20:47:37.234','2026-11-26 20:47:37.234',3);
INSERT INTO `produtos` (`id`, `nome`, `marca`, `unidade`, `preco`, `estoque`, `destaque`, `createdAt`, `updatedAt`, `categoriaId`) VALUES (28,'Papel Higiênico 12 rolos','Neve','pct',22.90,5,1,'2026-11-26 20:47:37.236','2026-11-26 20:47:37.236',3);
INSERT INTO `produtos` (`id`, `nome`, `marca`, `unidade`, `preco`, `estoque`, `destaque`, `createdAt`, `updatedAt`, `categoriaId`) VALUES (29,'Amaciante 2L','Comfort','L',19.90,28,0,'2026-11-26 20:47:37.239','2026-11-26 20:47:37.239',3);
INSERT INTO `produtos` (`id`, `nome`, `marca`, `unidade`, `preco`, `estoque`, `destaque`, `createdAt`, `updatedAt`, `categoriaId`) VALUES (30,'Saco de Lixo 50L c/ 30','Dover Roll','pct',11.50,4,0,'2026-11-26 20:47:37.242','2026-11-26 20:47:37.242',3);
