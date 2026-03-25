CREATE DATABASE IF NOT EXISTS nexovendas;
USE nexovendas;

CREATE TABLE IF NOT EXISTS tb_cliente (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nm_cliente VARCHAR(100) NOT NULL,
    ds_email VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS tb_produto (
    id_produto INT AUTO_INCREMENT PRIMARY KEY,
    nm_produto VARCHAR(100) NOT NULL,
    vl_preco DECIMAL(10,2) NOT NULL
);

CREATE TABLE IF NOT EXISTS tb_venda (
    id_venda INT AUTO_INCREMENT PRIMARY KEY,
    fk_cliente INT NOT NULL,
    dt_venda DATETIME DEFAULT CURRENT_TIMESTAMP,
    vl_total_venda DECIMAL(10,2) DEFAULT 0,
    FOREIGN KEY (fk_cliente) REFERENCES tb_cliente(id_cliente)
);

CREATE TABLE IF NOT EXISTS tb_itens_venda (
    id_item INT AUTO_INCREMENT PRIMARY KEY,
    fk_venda INT NOT NULL,
    fk_produto INT NOT NULL,
    qt_produto INT NOT NULL,
    vl_subtotal DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (fk_venda) REFERENCES tb_venda(id_venda),
    FOREIGN KEY (fk_produto) REFERENCES tb_produto(id_produto)
);