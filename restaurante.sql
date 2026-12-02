-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 02/12/2026 às 03:52
-- Versão do servidor: 10.11.19-MariaDB
-- Versão do PHP: 8.5.13

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `restaurante`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `ar_internal_metadata`
--

CREATE TABLE `ar_internal_metadata` (
  `key` varchar(255) NOT NULL,
  `value` varchar(255) DEFAULT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `ar_internal_metadata`
--

INSERT INTO `ar_internal_metadata` (`key`, `value`, `created_at`, `updated_at`) VALUES
('environment', 'development', '2026-12-01 20:52:14.506858', '2026-12-01 20:52:14.506862'),
('schema_sha1', '49f3848b3f8bb8a749dd84ec9696f8541b71c63c', '2026-12-01 20:52:14.515795', '2026-12-01 20:52:14.515801');

-- --------------------------------------------------------

--
-- Estrutura para tabela `comandas`
--

CREATE TABLE `comandas` (
  `id` bigint(20) NOT NULL,
  `numero` int(11) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `comandas`
--

INSERT INTO `comandas` (`id`, `numero`, `created_at`, `updated_at`) VALUES
(8, 1, '2026-12-02 02:34:46.118382', '2026-12-02 02:34:46.118382');

-- --------------------------------------------------------

--
-- Estrutura para tabela `dezporcento`
--

CREATE TABLE `dezporcento` (
  `id` int(11) NOT NULL,
  `valor` decimal(10,2) NOT NULL,
  `data` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `dezporcento`
--

INSERT INTO `dezporcento` (`id`, `valor`, `data`) VALUES
(1, 0.16, '2026-12-02'),
(2, 0.16, '2026-12-02'),
(3, 2.53, '2026-12-02'),
(4, 2.20, '2026-12-02');

-- --------------------------------------------------------

--
-- Estrutura para tabela `pagamentos`
--

CREATE TABLE `pagamentos` (
  `id` int(11) NOT NULL,
  `n_comanda` int(11) NOT NULL,
  `valor` decimal(10,2) NOT NULL,
  `tipo` varchar(100) NOT NULL,
  `dezporcento` tinyint(1) NOT NULL DEFAULT 1,
  `data` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `pagamentos`
--

INSERT INTO `pagamentos` (`id`, `n_comanda`, `valor`, `tipo`, `dezporcento`, `data`) VALUES
(2, 2, 1.80, 'Débito', 1, '2026-12-02'),
(3, 1, 41.45, 'Dinheiro', 0, '2026-12-02'),
(4, 1, 27.79, 'Crédito', 1, '2026-12-02'),
(5, 1, 1.49, 'Pix', 0, '2026-12-02'),
(6, 1, 24.18, 'Débito', 1, '2026-12-02');

-- --------------------------------------------------------

--
-- Estrutura para tabela `pedidos`
--

CREATE TABLE `pedidos` (
  `numero` int(11) NOT NULL,
  `created_at` timestamp NOT NULL,
  `mesa` int(11) NOT NULL,
  `comanda` int(11) NOT NULL,
  `id_prato` int(11) NOT NULL,
  `hora` datetime DEFAULT NULL,
  `fechado` tinyint(1) NOT NULL DEFAULT 0,
  `comanda_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `pedidos`
--

INSERT INTO `pedidos` (`numero`, `created_at`, `mesa`, `comanda`, `id_prato`, `hora`, `fechado`, `comanda_id`) VALUES
(13, '2026-12-02 05:34:46', 1, 1, 2, '2026-12-02 02:34:46', 0, 8);

-- --------------------------------------------------------

--
-- Estrutura para tabela `pratos`
--

CREATE TABLE `pratos` (
  `numero` int(11) NOT NULL,
  `nome` varchar(255) NOT NULL,
  `descricao` varchar(255) NOT NULL,
  `preco` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `pratos`
--

INSERT INTO `pratos` (`numero`, `nome`, `descricao`, `preco`) VALUES
(1, 'lasanha', 'bolonhesa', 19.98),
(2, 'pao', 'seco', 1.49);

-- --------------------------------------------------------

--
-- Estrutura para tabela `produtos`
--

CREATE TABLE `produtos` (
  `id` bigint(20) NOT NULL,
  `nome` varchar(255) DEFAULT NULL,
  `qntd` int(11) DEFAULT NULL,
  `preco` float DEFAULT NULL,
  `descricao` text DEFAULT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `schema_migrations`
--

CREATE TABLE `schema_migrations` (
  `version` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `schema_migrations`
--

INSERT INTO `schema_migrations` (`version`) VALUES
('20260930182818'),
('20261201212815'),
('20261201212827'),
('20261201214230'),
('20261202005610'),
('20261202010837'),
('20261202021716');

-- --------------------------------------------------------

--
-- Estrutura para tabela `users`
--

CREATE TABLE `users` (
  `id` bigint(20) NOT NULL,
  `email` varchar(255) NOT NULL DEFAULT '',
  `encrypted_password` varchar(255) NOT NULL DEFAULT '',
  `reset_password_token` varchar(255) DEFAULT NULL,
  `reset_password_sent_at` datetime(6) DEFAULT NULL,
  `remember_created_at` datetime(6) DEFAULT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `role` varchar(255) DEFAULT 'cliente'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `users`
--

INSERT INTO `users` (`id`, `email`, `encrypted_password`, `reset_password_token`, `reset_password_sent_at`, `remember_created_at`, `created_at`, `updated_at`, `role`) VALUES
(1, 'admin@restaurante.com', '$2a$12$JFEKh4.P1jFfuE4p52oZqescXBlLIW35ivkLVgOMkz/2FNelP9Mg.', NULL, NULL, NULL, '2026-12-02 01:15:32.390047', '2026-12-02 02:22:15.095614', 'admin'),
(5, 'beludo@gmail.com', '$2a$12$nGO6ieVW0DgDHQUeg5i/RuOfQbxvaKZFcf753arJclsYDoxnTjCP2', NULL, NULL, NULL, '2026-12-02 02:08:20.092652', '2026-12-02 02:26:03.513810', 'garcom'),
(6, 'borabrawlstars@gmail.com', '$2a$12$T/Wr4rpxRK7CWREpTc/DhO9SoqK/EhUHUYngTigrSjJhT0Zui6Y02', NULL, NULL, '2026-12-02 02:45:27.400425', '2026-12-02 02:21:32.727298', '2026-12-02 02:45:27.400913', 'admin');

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `ar_internal_metadata`
--
ALTER TABLE `ar_internal_metadata`
  ADD PRIMARY KEY (`key`);

--
-- Índices de tabela `comandas`
--
ALTER TABLE `comandas`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `numero` (`numero`),
  ADD UNIQUE KEY `index_comandas_on_numero` (`numero`);

--
-- Índices de tabela `dezporcento`
--
ALTER TABLE `dezporcento`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `pagamentos`
--
ALTER TABLE `pagamentos`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `pedidos`
--
ALTER TABLE `pedidos`
  ADD PRIMARY KEY (`numero`),
  ADD KEY `index_pedidos_on_comanda_id` (`comanda_id`);

--
-- Índices de tabela `pratos`
--
ALTER TABLE `pratos`
  ADD PRIMARY KEY (`numero`);

--
-- Índices de tabela `produtos`
--
ALTER TABLE `produtos`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `schema_migrations`
--
ALTER TABLE `schema_migrations`
  ADD PRIMARY KEY (`version`);

--
-- Índices de tabela `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `index_users_on_email` (`email`),
  ADD UNIQUE KEY `index_users_on_reset_password_token` (`reset_password_token`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `comandas`
--
ALTER TABLE `comandas`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de tabela `dezporcento`
--
ALTER TABLE `dezporcento`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de tabela `pagamentos`
--
ALTER TABLE `pagamentos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de tabela `pedidos`
--
ALTER TABLE `pedidos`
  MODIFY `numero` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT de tabela `pratos`
--
ALTER TABLE `pratos`
  MODIFY `numero` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de tabela `produtos`
--
ALTER TABLE `produtos`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
