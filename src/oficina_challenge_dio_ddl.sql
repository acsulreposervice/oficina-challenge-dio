drop database if exists oficina_db_dio;
create database oficina_db_dio;
use oficina_db_dio;

create table clientes ( -- 1
	id_cliente		int				not null auto_increment		, -- pk
    cpf				char(11)		not null					, -- uq
    p_nome			varchar(45)		not null					,
    u_nome			varchar(45)		not null					,
    idade			int											,
    sexo			enum('m',
						 'f',
                         'o')									,
    data_nasc		date										,
    
	constraint pk_clientes
		primary key (id_cliente)								,
	constraint uq_clientes_cpf
		unique (cpf)
);

create table funcionarios ( -- 2
	id_funcionario		int				not null auto_increment		,
    p_nome				varchar(45)		not null					,
    u_nome				varchar(45)		not null					,
    setor				varchar(45)		not null					,
    
    constraint pk_funcionarios
		primary key (id_funcionario)								
);

create table enderecos ( -- 3
	id_endereco			int				not null auto_increment		,
    rua					varchar(100)	not null					,
    n_residencia		char(7)			not null					,
    bairro				varchar(50)									,
    cidade				varchar(50)									,
    estado				char(2)			not null					,
    cep					char(8)			not null					,
    
    constraint pk_enderecos
		primary key (id_endereco)									,
	constraint uq_enderecos_cep
		unique (cep)
);

create table tipopagamento ( -- 4
	id_tipopagamento		int				not null auto_increment		,
    descricao				varchar(45)		not null					,
    
    constraint pk_tipopagamentos
		primary key (id_tipopagamento)
);

create table categoriaservico ( -- 5
	id_categoriaservico		int				not null auto_increment		,
    descricao				varchar(45)		not null					,
    
    constraint pk_categoriaservico
		primary key (id_categoriaservico)
);

create table categoriaproduto ( -- 6
	id_categoriaproduto		int				not null auto_increment		,
    descricao				varchar(45)		not null					,
    
    constraint pk_categoriaproduto
		primary key (id_categoriaproduto)
);

create table clienteenderecos ( -- 7
	cliente_id		int			not null	,
    endereco_id		int 		not null	,
    
    constraint pk_clienteenderecos
		primary key	(cliente_id, endereco_id)	,
	constraint fk_id_cliente
		foreign key (cliente_id)
        references clientes(id_cliente)			,
	constraint fk_id_endereco
		foreign key (endereco_id)
        references enderecos(id_endereco)
);

create table pedidos ( -- ADD CAMPO DE STATUS/8
	id_pedido					int					not null auto_increment					,
    cliente_id					int					not null								,
    funcionario_id				int					not null								,
    tipopagamento_id			int					not null								,
    data_pedido					datetime			not null default current_timestamp()	,
    status_pedido				enum('aguardando',
									 'ativo',
                                     'concluido',
                                     'cancelado')											,
    
    constraint pk_pedidos
		primary key (id_pedido)																,
	constraint fk_pedidos_id_cliente
		foreign key (cliente_id)
        references clientes(id_cliente)														,
	constraint fk_pedidos_id_funcionario
		foreign key (funcionario_id)
        references funcionarios(id_funcionario)												,
	constraint fk_pedidos_id_tipopagamento
		foreign key (tipopagamento_id)
        references tipopagamento(id_tipopagamento)
);

create table automoveis ( -- 9
	id_automovel			int				not null auto_increment		,
    cliente_id				int				not null					,
    n_placa					char(7)			not null					,	-- UQ
    modelo					varchar(45)		not null					,
    fabricante				varchar(45)		not null					,
    
    constraint pk_automoveis
		primary key (id_automovel)										,
	constraint fk_automoveis_id_cliente
		foreign key (cliente_id)
        references clientes(id_cliente)									,
	constraint uq_automoveis_n_placa
		unique (n_placa)
);

create table itenspedidos ( -- 10
	id_itempedido	int				not null auto_increment				,
    pedido_id		int 			not null							,
    quantidade		int				not null							,
    preco_unitario	dec(10,2)		not null default 0.0				,
    
    constraint pk_itenspedidos
		primary key (id_itempedido)										,
	constraint fk_itenspedidos_id_pedido
		foreign key (pedido_id)
        references pedidos(id_pedido)
);

create table servicos ( -- 11
	id_servico			int				not null auto_increment		,
    categoria_id		int				not null					,
    descricao			varchar(100)	not null					,
    preco				dec(10,2)		not null					,
    
    constraint pk_servicos
		primary key (id_servico)									,
	constraint fk_servicos_id_itempedido
		foreign key (id_servico)
        references itenspedidos(id_itempedido)						,
	constraint fk_servicos_id_categoria
		foreign key (categoria_id)
        references categoriaservico(id_categoriaservico)
);

create table produtos ( -- 12
	id_produto			int				not null auto_increment		,
    categoria_id		int				not null					,
    descricao			varchar(100)	not null					,
    preco				dec(10,2)		not null					,
    
    constraint pk_produtos
		primary key (id_produto)									,
	constraint fk_produtos_id_itempedido
		foreign key (id_produto)
        references itenspedidos(id_itempedido)						,
	constraint fk_produtos_id_categoria
		foreign key (categoria_id)
        references categoriaproduto(id_categoriaproduto)
);