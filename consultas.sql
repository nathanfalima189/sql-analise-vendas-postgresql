SELECT
    SUM(
        p.preco * v.quantidade
    ) AS faturamento_total

FROM vendas v

INNER JOIN produtos p
ON v.id_produto = p.id_produto;


-- ==========================================
-- TOP 5 PRODUTOS MAIS VENDIDOS
-- ==========================================

SELECT

    -- Nome do produto
    p.nome_produto,

    -- Soma das quantidades vendidas
    SUM(v.quantidade) AS total_vendido

FROM vendas v

-- Relaciona vendas com produtos
INNER JOIN produtos p
ON v.id_produto = p.id_produto

-- Agrupa por produto
GROUP BY p.nome_produto

-- Ordena do maior para o menor
ORDER BY total_vendido DESC

-- Retorna apenas os 5 primeiros
LIMIT 5;


-- ==========================================
-- CLIENTE QUE MAIS COMPROU
-- ==========================================

SELECT

    -- Nome do cliente
    c.nome,

    -- Soma das quantidades compradas
    SUM(v.quantidade) AS total_comprado

FROM vendas v

-- Relaciona vendas com clientes
INNER JOIN clientes c
ON v.id_cliente = c.id_cliente

-- Agrupa por cliente
GROUP BY c.nome

-- Ordena do maior para o menor
ORDER BY total_comprado DESC

-- Retorna apenas o primeiro
LIMIT 1;

-- ==========================================
-- FATURAMENTO POR ESTADO
-- ==========================================

SELECT

    -- Estado do cliente
    c.estado,

    -- Soma do faturamento
    SUM(
        p.preco * v.quantidade
    ) AS faturamento

FROM vendas v

-- Relaciona vendas com clientes
INNER JOIN clientes c
ON v.id_cliente = c.id_cliente

-- Relaciona vendas com produtos
INNER JOIN produtos p
ON v.id_produto = p.id_produto

-- Agrupa por estado
GROUP BY c.estado

-- Ordena do maior para o menor
ORDER BY faturamento DESC;


-- ==========================================
-- TICKET MÉDIO
-- ==========================================

SELECT

    -- Média do valor das vendas
    ROUND(
        AVG(
            p.preco * v.quantidade
        ),
        2
    ) AS ticket_medio

FROM vendas v

INNER JOIN produtos p
ON v.id_produto = p.id_produto;

-- ==========================================
-- RANKING DE CATEGORIAS
-- ==========================================

SELECT

    -- Categoria do produto
    p.categoria,

    -- Quantidade total vendida
    SUM(v.quantidade) AS total_vendido

FROM vendas v

INNER JOIN produtos p
ON v.id_produto = p.id_produto

GROUP BY p.categoria

ORDER BY total_vendido DESC;

-- ==========================================
-- TOP 5 CLIENTES
-- ==========================================

SELECT

    -- Nome do cliente
    c.nome,

    -- Total comprado
    SUM(v.quantidade) AS total_comprado

FROM vendas v

INNER JOIN clientes c
ON v.id_cliente = c.id_cliente

GROUP BY c.nome

ORDER BY total_comprado DESC

-- ==========================================
-- PRODUTOS MAIS RENTÁVEIS
-- ==========================================

SELECT

    -- Nome do produto
    p.nome_produto,

    -- Faturamento do produto
    SUM(
        p.preco * v.quantidade
    ) AS faturamento

FROM vendas v

INNER JOIN produtos p
ON v.id_produto = p.id_produto

GROUP BY p.nome_produto

ORDER BY faturamento DESC

LIMIT 5;
