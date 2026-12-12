/* NERD DATA LAB · AMAZING DATA IA LAB
Lista de exercícios de SQL
Aula 03 · Café Tambaú · 10 questões do dono do café */

/* Como fazer:
1. Abra o DBeaver conectado ao banco cafe_tambau e escreva cada consulta no editor SQL (Ctrl+Enter
executa).
2. Tabelas disponíveis: vendas, pedidos, avaliacoes, clientes, produtos, historico_precos.
3. Em cada questão, compare o seu resultado com a linha Confira. Bateu? Ótimo. Não bateu? Releia a dica
antes de pedir ajuda.
4. A IA pode ajudar a entender uma dúvida, mas a consulta é sua. Entregue o arquivo .sql com as 10
consultas. */


/* 1. SELECT · WHERE
Tabelas: pedidos
O dono quer saber se o iFood está demorando demais.

Quantos pedidos tiveram tempo de entrega maior que 60 minutos?
Dica: Use COUNT(*) e uma condição com >. */

-- Sua consulta:

select count(tempo_entrega_min) as qnt_tempo_entrega_maior
from pedidos
where tempo_entrega_min > '60';


-- Confira: Deve dar 119.

/* 2. ORDER BY · NULL
Tabelas: clientes
O marketing quer conhecer o público mais velho do café.
Quais são as 3 maiores idades (sem repetir) entre os clientes?

Dica: DISTINCT tira as repetições. Cuidado: no PostgreSQL, ORDER BY ... DESC coloca os NULL
primeiro. Como evitar? (lembra do IS NOT NULL?) */

-- Sua consulta:

select distinct idade
from clientes
where idade is not null
order by idade desc;

-- Confira: Deve dar 65, 63 e 61. Se aparecer um valor vazio, os NULL entraram na conta.


/* 3. WHERE · AND · IN
Tabelas: clientes
O café vai fazer uma promoção para quem já está no programa de fidelidade nos dois bairros
mais fortes. Quantos clientes do programa de fidelidade ('Sim') moram em Tambaú ou Manaíra?

Dica: Combine duas condições com AND. Para os bairros, use IN ('...', '...').*/

-- Sua consulta:

select count (*) as clientes_fidelidade
from clientes
where bairro in ('Tambaú','Manaíra') and programa_fidelidade = 'Sim';

-- Confira: Deve dar 190.

/* 4. GROUP BY
Tabelas: vendas
O dono quer saber como os clientes preferem pagar.
Para cada forma de pagamento, mostre a quantidade de itens e o faturamento, do maior
faturamento para o menor.

Dica: GROUP BY pagamento, com COUNT(*) e SUM(total). Ordene pelo apelido do faturamento.*/

-- Sua consulta:

select 
	pagamento as forma_de_pagamento,
	count (*) as quantidade,
	sum (total) as faturamento	
from vendas
group by pagamento
order by pagamento desc;

-- Confira: Primeira linha: Pix, 1520 itens, R$ 16.964,20. Última: Dinheiro, 243 itens, R$ 2.615,80.

/* 5. GROUP BY · HAVING
Tabelas: vendas
O gerente quer reforçar a equipe nos horários mais fortes.
Quais horas do dia faturaram mais de R$ 3.000 no mês? Mostre a hora e o faturamento, do
maior para o menor.

Dica: Filtrar um RESULTADO de SUM é com HAVING (e não WHERE). Lembra da ordem de execução?*/

-- Sua consulta:

select 
	hora,
	sum(total) as faturamento
from vendas
group by hora
having sum(total) > 3000
order by faturamento desc;

-- Confira: Devem aparecer 8 horas. A primeira é 9h, com R$ 5.563,90.

/* 6. JOIN
Tabelas: vendas · produtos
O dono quer saber o que realmente dá dinheiro, e não só o que mais vende.
Quais são os 3 produtos mais lucrativos? Mostre o NOME do produto e o lucro total, onde
lucro = (preço vendido − custo unitário) × quantidade.

Dica: JOIN de vendas com produtos pelo id_produto. O preço vendido está em vendas.preco; o custo,
em produtos.custo_unitario.*/

-- Sua consulta:

select 
	prod.nome_produto as nome_produto,
	sum((ven.preco - prod.custo_unitario) * ven.quantidade) as lucro_total	
from vendas ven
join produtos prod
 	on ven.id_produto = prod.id_produto
group by prod.id_produto,prod.nome_produto
order by lucro_total desc
limit 3;

--Confira: 1o Tapioca de queijo coalho (R$ 3.833,50), 2o Cappuccino (R$ 3.726,90), 3o Café com leite (R$2.938,20).

/* 7. JOIN com 3 tabelas
Tabelas: vendas · pedidos · clientes
O dono quer saber de que bairro vêm os clientes que gastam mais por pedido.
Entre os pedidos de clientes identificados, qual bairro tem o maior ticket médio? Mostre os 3
primeiros, com o ticket médio (faturamento ÷ pedidos) e a quantidade de pedidos.

Dica: Ligue vendas → pedidos (por pedido) e pedidos → clientes (por id_cliente). Ticket médio =
SUM(total) / COUNT(DISTINCT pedido).*/

-- Sua consulta:

select
	cli.bairro,
	count(distinct ped.pedido) as quantidade_pedidos,
	sum(total) / count(distinct ped.pedido) as ticket_medio
from vendas ven
join pedidos ped
	on ven.pedido = ped.pedido
join clientes cli
	on cli.id_cliente = ped.id_cliente
group by cli.bairro
order by ticket_medio desc
limit 3;

--Confira: 1o Bessa: ticket R$ 22,21 com 140 pedidos.


/* 8. LEFT JOIN · IS NULL
Tabelas: clientes · pedidos
O café quer reativar quem está cadastrado, mas não comprou nada em setembro.
Quantos clientes cadastrados nunca fizeram um pedido em setembro?

Dica: Parta de clientes com LEFT JOIN em pedidos. Quem não tem pedido fica com NULL do lado direito.*/

-- Sua consulta:

select
	count(cli.id_cliente) as clientes_inativos_setembro
from clientes cli
left join pedidos ped
	on cli.id_cliente = ped.id_cliente
where ped.id_cliente is null;

-- Confira: Deve dar 696.

/* 9.Desafio · datas
Tabelas: vendas
Na Aula 02 você descobriu o melhor dia da semana com o pandas. Agora, confirme com SQL.
Qual dia da semana faturou mais em setembro? Mostre o número do dia e o faturamento, do
maior para o menor.

Dica: EXTRACT(DOW FROM data) devolve o dia da semana: 0 = domingo, 1 = segunda ... 6 = sábado.
Agrupe por esse valor (GROUP BY 1 também vale).*/

-- Sua consulta:

-- Confira: O primeiro é o dia 6 (sábado), com R$ 8.956,60.

/* 10. Síntese
Tabelas: vendas
Hora de responder ao dono com tudo o que você aprendeu: o iFood vale a pena?
Compare os canais: número de pedidos, faturamento e ticket médio de cada um. Depois,
junto com o que você já sabe (nota média do iFood 1,96 × 4,02 do balcão, e entrega de 54
minutos), escreva 2 frases de conclusão.

Dica: Uma única consulta com GROUP BY canal resolve a parte numérica. A conclusão é com você! */

-- Sua consulta:

/*Confira: Balcão: 1825 pedidos, R$ 38.203,80, ticket R$ 20,93. iFood: 394 pedidos, R$ 7.908,30, 
ticket R$20,07. Repare: o ticket é parecido, então o problema do iFood não é o valor do pedido.*/