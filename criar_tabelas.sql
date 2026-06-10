-- ==========================================
-- TABELA DE CLIENTES
-- ==========================================

CREATE TABLE clientes (

    -- Identificador único do cliente
    id_cliente SERIAL PRIMARY KEY,

    -- Nome do cliente
    nome VARCHAR(100) NOT NULL,

    -- Estado do cliente
    estado VARCHAR(2) NOT NULL
);

-- ==========================================
-- TABELA DE PRODUTOS
-- ==========================================

CREATE TABLE produtos (

    -- Identificador único do produto
    id_produto SERIAL PRIMARY KEY,

    -- Nome do produto
    nome_produto VARCHAR(100) NOT NULL,

    -- Categoria do produto
    categoria VARCHAR(50),

    -- Valor unitário
    preco NUMERIC(10,2) NOT NULL
);

-- ==========================================
-- TABELA DE VENDAS
-- ==========================================

CREATE TABLE vendas (

    -- Identificador da venda
    id_venda SERIAL PRIMARY KEY,

    -- Cliente que realizou a compra
    id_cliente INT REFERENCES clientes(id_cliente),

    -- Produto vendido
    id_produto INT REFERENCES produtos(id_produto),

    -- Quantidade comprada
    quantidade INT NOT NULL,

    -- Data da venda
    data_venda DATE NOT NULL
);
