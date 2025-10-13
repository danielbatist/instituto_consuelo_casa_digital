CREATE TABLE IF NOT EXISTS categoria ( /* Aqui estamos criando a nossa tabela de categoria.*/
    id_categoria        SERIAL PRIMARY KEY,
    nome_categoria      VARCHAR(50) NOT NULL,
    descricao           VARCHAR(150) NOT NULL,
    data_criacao        TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    data_atualizacao    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
)

CREATE TABLE IF NOT EXISTS produtos ( /* Aqui estamos criando a nossa tabela de produtos.*/
    id_produto          SERIAL PRIMARY KEY,
    nome_produto        VARCHAR(50) NOT NULL,
    id_categoria        INTEGER REFERENCES categoria(id_categoria),
    marca_produto       VARCHAR(50) NOT NULL,
    preco_unitario      NUMERIC (10, 2) NOT NULL CHECK (preco_unitario >= 0),
    estoque             NUMERIC(10, 2) NOT NULL CHECK (estoque >= 0),
    data_criacao        TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    data_atualizacao    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
)
/*Consultas*/

SELECT * FROM produtos
WHERE preco_unitario < 10;

SELECT * FROM categoria
WHERE nome_categoria = 'carro';

SELECT * FROM produtos
WHERE estoque BETWEEN 50 AND 100;

/* Aqui estamos realizando algumas consultas onde estamos utilizando o SELECT
   para podermos selecionar as tabelas de queremos extrair a nossa informação
   e estamos utilizando alguns operadores logicas para fazer alguns testes de
   valores menores que 10 ou comparando alguma string e valor entre um e outro
   o WHERE é de fato para buscar onde queremos realizar essa verificação. */

SELECT * FROM produtos
ORDER BY preco_unitario ASC

/* Aqui temos o nosso SELECT tambem porem estamos utilizando junto com ele o 
   nosso ORDER BY para podemos ordenar os nossos valores daquela coluna em
   ordem crescente pois utilizamos o ASC, se quisessemos ordenar de maneira
   descrescente seria utilizando DESC.*/

SELECT p.nome_produto p.preco_unitario c.nome_categoria;
FROM produtos p
INNER JOIN categoria c
    ON p.id_categoria = c.id_categoria.
/* Aqui estamos fazendo o nosso INNER JOIN que basicamente esta fazendo uma
   comparação nos campos de nome_produto, preco_unitario e nome_categoria
   utilizando duas tabelas, como produto e categoria, onde ele faz a busca
   em produtos e utiliza categoria para comparar e ele so retornar onde 
   tiver um correspondencia nas duas tabelas.*/
