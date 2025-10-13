CREATE TABLE PedidosProblematicos (
    PedidoID INT,
    ClienteNome VARCHAR(100),
    ClienteEmail VARCHAR(100),
    ClienteCidade VARCHAR(50),
    ClienteEstado VARCHAR(2),
    ClienteCEP VARCHAR(10),
    ProdutoNome VARCHAR(100),
    ProdutoCategoria VARCHAR(50),
    ProdutoPreco DECIMAL(10,2),
    Quantidade INT,
    DataPedido DATE,
    TelefonesContato VARCHAR(200), 
    NomeVendedor VARCHAR(100),     
    ComissaoVendedor DECIMAL(5,2), 
    EnderecoCompleto VARCHAR(300)
);


/* Normaliazação da Tabela PedidosProblematicos */

CREATE TABLE IF NOT EXISTS clientes (
    ClienteID INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    telefone VARCHAR(15)
);

CREATE TABLE IF NOT EXISTS produtos (
    ProdutoID INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    categoriaID INT NOT NULL REFERENCES categorias(CategoriaID),
    preco NUMERIC (10, 2) NOT NULL
);

CREATE TABLE IF NOT EXISTS categorias (
    CategoriaID INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nome VARCHAR(100) NOT NULL UNIQUE
)

CREATE TABLE IF NOT EXISTS pedidos (
    PedidosID INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    ClienteID INT NOT NULL REFERENCES clientes(ClienteID),
    ProdutoID INT NOT NULL REFERENCES produtos(ProdutoID),
    VendedorID INT NOT NULL REFERENCES vendedores(VendedorID),
    DataPedido DATE NOT NULL,
    Quantidade INT NOT NULL,
    PrecoTotal NUMERIC (10, 2) NOT NULL
);

CREATE TABLE IF NOT EXISTS endereco (
    EnderecoID INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    ClienteID INT NOT NULL REFERENCES clientes(ClienteID),
    Rua VARCHAR(100) NOT NULL,
    Cidade VARCHAR(50) NOT NULL,
    Estado VARCHAR(50) NOT NULL,
    CEP VARCHAR(10) NOT NULL
);

CREATE TABLE IF NOT EXISTS vendedores (
    VendedorID INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    telefone VARCHAR(15),
    comissao NUMERIC(5, 2) NOT NULL
);