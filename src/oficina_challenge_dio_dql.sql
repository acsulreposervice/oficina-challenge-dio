select * from clientes;
select * from clienteenderecos;
select * from enderecos;
select * from automoveis;
select * from pedidos;
select * from servicos;
select * from itenspedidos;
select * from categoriaservico;

select 
    it.quantidade,
    cs.descricao
from
	servicos as s,
    categoriaservico as cs,
    itenspedidos as it
where
	s.categoria_id = cs.id_categoriaservico
		and it.id_itempedido = s.id_servico
        and cs.id_categoriaservico = 5;


select count(*) from pedidos group by funcionario_id;


-- QUANTIDADE DE CLIENTES POR ESTADO (EXCLUINDO VALORES NULOS)
select 
	e.estado,
    count(c.id_cliente) as qtd_cliente
from
	clientes as c
inner join
	clienteenderecos as ce on(c.id_cliente=ce.cliente_id)
inner join
	enderecos as e on(e.id_endereco=ce.endereco_id)
where
	c.idade is not null
group by
	e.estado
order by
	qtd_cliente desc;
	
    
-- QUAIS ESTADOS REALIZAM MAIS PEDIDOS
select
	e.estado,
    count(p.id_pedido) as qtd_pedido
from
	pedidos as p
inner join
	clientes as c on(p.cliente_id = c.id_cliente)
inner join
	clienteenderecos as ce on(c.id_cliente = ce.cliente_id)
inner join
	enderecos as e on(ce.endereco_id = e.id_endereco)
group by
	e.estado
order by
	qtd_pedido desc;
	
-- FUNCIONARIOS QUE MAIS ATENDERAM
select
	f.p_nome,
    count(p.id_pedido) as qtd_atendimento
from
	funcionarios as f
inner join
	pedidos as p on(f.id_funcionario = p.funcionario_id)
group by
	f.p_nome
order by
	qtd_atendimento desc;
    
-- NUMERO DE FUNCIONARIOS POR SETOR
select
	setor,
	count(*) as qtd_funcionarios
from
	funcionarios
group by
	setor;
    
-- UNIAO DE TODOS OS PRODUTOS E SERVICOS JUNTO AS SUAS CATEGORIAS
select
	s.descricao as prod_serv,
    cs.descricao
from
	servicos as s,
    categoriaservico as cs
where
	s.categoria_id = cs.id_categoriaservico
union
select
	p.descricao,
    cp.descricao
from
	produtos as p,
    categoriaproduto as cp
where
	p.categoria_id = cp.id_categoriaproduto;
    
-- NUMERO DE CLIENTES POR GENERO
select
	sexo,
    count(*) as quantidade
from
	clientes
group by
	sexo;
    
-- QUANTIDADE DE PEDIDOS POR MES NO ANO ATUAL
select
	monthname(data_pedido) as meses,
    count(*) as n_pedidos
from
	pedidos
where
	year(data_pedido) >= 2025
group by
	meses
order by
	n_pedidos desc;

-- NUMERO DE CARROS POR FABRICANTE
select
	fabricante,
    count(*) as qtd
from
	automoveis
group by
	fabricante
order by
	qtd desc;
    
-- CLIENTE COM O MAIOR NUMER0 DE ITENS PEDIDOS
select
	c.p_nome,
    count(it.quantidade) as qtd_item
from
	clientes as c
inner join
	pedidos as p on(c.id_cliente = p.cliente_id)
inner join
	itenspedidos as it on(it.pedido_id = p.id_pedido)
group by
	c.p_nome;

-- CATEGORIAS DE ITEM COM A MAIOR SAIDA
select
	cp.descricao as categoria,
    sum(it.quantidade) as qtd
from
	categoriaproduto as cp
inner join
	produtos as p on(cp.id_categoriaproduto = p.categoria_id)
inner join
	itenspedidos as it on(it.id_itempedido = p.id_produto)
group by
	cp.descricao
union
select
	cs.descricao,
    sum(it.quantidade) as qtd
from
	categoriaservico as cs
inner join
	servicos as s on(cs.id_categoriaservico = s.categoria_id)
inner join
	itenspedidos as it on(it.id_itempedido = s.id_servico)
group by
	cs.descricao
order by
	qtd desc;
	