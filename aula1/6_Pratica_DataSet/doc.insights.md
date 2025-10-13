- Conseguimos instalar e rodar o psql em nossa maquina pessoal e depois tive alguns desafio para conseguir entender como importar um base de dados simples e conseguir, criar a nossa tabela que iria recever os nossos dados, porem conseguimos executar esse exercicio. primeiro consegui criar a nossa tabela seguindo alguns padroões basicos do que aprendemos em sala de aula para depois consegui carregar o nosso banco com os nossos dados do nosso arquivo .csv que esta no repositorio como exemplo.

- Para criar a nossa tabela utilizamos os seguinte comando em SQL:

CREATE TABLE produtos {
    codigo VARCHAR(50),
    marca VARCHAR(50),
    tipo VARCHAR(50),
    categoria INTEGER,
    preco_unitario NUMERIC(10, 2),
    custo NUMERIC(10,2)
    obs VARCHAR(50)
}

- depois de nossa tabela criado utilizamos o comando \copy para carregar os nossos dados que estão na nossa base de dados do arquivo produtos.csv para o nosso banco da seguinte forma:

\copy produtos (codigo, marca, tipo, categoria, preco_unitario, custo, obs) FROM '/caminho/onde/esta/a/nossa/base/de/dados' DELIMITER ',' CSV HEADER

- O podemos ver que o nosso \copy esta carregando os nossos dados, o FROM esta indicando de onde vamos carregar esses nossos dados, o DELIMITE estamos delimitando e separando as nossas linhas por ',' que como a nossa base esta separando os dados e CSV HEADER esta indicando que a nossa primeira linha do arquivo são referente aos nossos campos.

- Para testamos se tudo esta funcionando realizamos algumas consultas simples como:

SELECT * FROM produtos LIMIT 10;
SELECT * FROM produtos WHERE marca = 'LG';
SELECT * FROM produtos WHERE categoria = '1' AND preco_unitario > 100;
SELECT codigo, marca,  preco_unitario - custo AS margem FROM produtos LIMIT 10;