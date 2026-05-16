-- Tabela de clientes
CREATE TABLE IF NOT EXISTS clientes (
    id            BIGINT         NOT NULL AUTO_INCREMENT,
    nome          VARCHAR(255)   NOT NULL,
    cliente_desde DATE           NOT NULL,
    PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Tabela de produtos
CREATE TABLE IF NOT EXISTS produtos (
    id       BIGINT          NOT NULL AUTO_INCREMENT,
    nome     VARCHAR(255)    NOT NULL,
    preco    DECIMAL(10, 2)  NOT NULL,
    estoque  TINYINT(1)      NOT NULL,
    PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Tabela de pedidos
CREATE TABLE IF NOT EXISTS pedidos (
    id          BIGINT  NOT NULL AUTO_INCREMENT,
    cliente_id  BIGINT  NOT NULL,
    produto_id  BIGINT  NOT NULL,
    quantidade  INT     NOT NULL,
    PRIMARY KEY (id),
    CONSTRAINT fk_pedido_cliente FOREIGN KEY (cliente_id) REFERENCES clientes (id),
    CONSTRAINT fk_pedido_produto FOREIGN KEY (produto_id) REFERENCES produtos (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;