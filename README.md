# Amazing Data IA Lab
## Aula 03 — Fundamentos de SQL & Análise de Dados (Café Tambaú)

![Status](https://img.shields.io/badge/Status-Concluído-brightgreen)
![SQL](https://img.shields.io/badge/SQL-PostgreSQL-336791?logo=postgresql&logoColor=white)
![DBeaver](https://img.shields.io/badge/DBeaver-Database_Tool-382923?logo=dbeaver&logoColor=white)

---

## 🎯 Sobre o Projeto
Este repositório reúne a documentação, as consultas SQL e a resolução completa da lista de exercícios desenvolvidas durante a **Aula 03** da trilha **Nerd Data Lab (Amazing Data IA Lab)**. O objetivo principal é aplicar consultas relacionais no banco de dados `cafe_tambau` (utilizando PostgreSQL via DBeaver) para responder a perguntas reais de negócio sobre operação, logística, marketing, faturamento e lucratividade.

## 📂 Estrutura do Repositório
```text
📁 nerd-data-lab-aula03
 ├── 🗄️ Lista_de_exercicios_SQL_Aula03.pdf   # Enunciados e dicas das 8 questões de negócio
 ├── 💻 resolucao_aula03_cafe_tambau.sql     # Script SQL com todas as consultas comentadas
 └── 📄 README.md                            # Documentação do projeto, consultas e resultados
```

---

## 🔍 Resolução das Consultas SQL

### 1. Pedidos com atraso na entrega (iFood)
**Pergunta:** Quantos pedidos tiveram tempo de entrega maior que 60 minutos?

```sql
SELECT 
    COUNT(*) AS pedidos_atrasados
FROM pedidos
WHERE tempo_entrega > 60;
```

**Saída esperada (Tabela SQL):**
```text
+-------------------+
| pedidos_atrasados |
+-------------------+
|               119 |
+-------------------+
```

---

### 2. Top 3 maiores idades dos clientes
**Pergunta:** Quais são as 3 maiores idades (sem repetir) entre os clientes?

```sql
SELECT DISTINCT 
    idade
FROM clientes
WHERE idade IS NOT NULL
ORDER BY idade DESC
LIMIT 3;
```

**Saída esperada (Tabela SQL):**
```text
+-------+
| idade |
+-------+
|    65 |
|    63 |
|    61 |
+-------+
```

---

### 3. Clientes fidelizados em Tambaú ou Manaíra
**Pergunta:** Quantos clientes do programa de fidelidade (`'Sim'`) moram em Tambaú ou Manaíra?

```sql
SELECT 
    COUNT(*) AS total_clientes_fidelidade
FROM clientes
WHERE fidelidade = 'Sim'
  AND bairro IN ('Tambaú', 'Manaíra');
```

**Saída esperada (Tabela SQL):**
```text
+---------------------------+
| total_clientes_fidelidade |
+---------------------------+
|                       190 |
+---------------------------+
```

---

### 4. Performance por forma de pagamento
**Pergunta:** Para cada forma de pagamento, mostre a quantidade de itens e o faturamento, do maior faturamento para o menor.

```sql
SELECT 
    pagamento,
    COUNT(*) AS qtd_itens,
    SUM(total) AS faturamento
FROM vendas
GROUP BY pagamento
ORDER BY faturamento DESC;
```

**Saída esperada (Tabela SQL):**
```text
+------------------+-----------+-------------+
| pagamento        | qtd_itens | faturamento |
+------------------+-----------+-------------+
| Pix              |      1520 |    16964.20 |
| ...              |       ... |         ... |
| Dinheiro         |       243 |     2615.80 |
+------------------+-----------+-------------+
```

---

### 5. Horários de pico (Faturamento acima de R$ 3.000)
**Pergunta:** Quais horas do dia faturaram mais de R$ 3.000 no mês? Mostre a hora e o faturamento, do maior para o menor.

```sql
SELECT 
    hora,
    SUM(total) AS faturamento
FROM vendas
GROUP BY hora
HAVING SUM(total) > 3000
ORDER BY faturamento DESC;
```

**Saída esperada (Tabela SQL):**
```text
+------+-------------+
| hora | faturamento |
+------+-------------+
|    9 |     5563.90 |
|  ... |         ... |
+------+-------------+
-- Total de 8 faixas horárias retornadas na consulta
```

---

### 6. Top 3 produtos mais lucrativos
**Pergunta:** Quais são os 3 produtos mais lucrativos? Mostre o nome do produto e o lucro total.

```sql
SELECT 
    p.nome AS produto,
    SUM((v.preco - p.custo_unitario) * v.quantidade) AS lucro_total
FROM vendas v
JOIN produtos p ON v.id_produto = p.id_produto
GROUP BY p.nome
ORDER BY lucro_total DESC
LIMIT 3;
```

**Saída esperada (Tabela SQL):**
```text
+--------------------------+-------------+
| produto                  | lucro_total |
+--------------------------+-------------+
| Tapioca de queijo coalho |     3833.50 |
| Cappuccino               |     3726.90 |
| Café com leite           |     2938.20 |
+--------------------------+-------------+
```

---

### 7. Top 3 bairros por ticket médio (Clientes identificados)
**Pergunta:** Entre os pedidos de clientes identificados, qual bairro tem o maior ticket médio? Mostre os 3 primeiros, com o ticket médio e a quantidade de pedidos.

```sql
SELECT 
    c.bairro,
    ROUND(SUM(v.total) / COUNT(DISTINCT v.pedido), 2) AS ticket_medio,
    COUNT(DISTINCT v.pedido) AS qtd_pedidos
FROM vendas v
JOIN pedidos p ON v.pedido = p.pedido
JOIN clientes c ON p.id_cliente = c.id_cliente
GROUP BY c.bairro
ORDER BY ticket_medio DESC
LIMIT 3;
```

**Saída esperada (Tabela SQL):**
```text
+--------+--------------+-------------+
| bairro | ticket_medio | qtd_pedidos |
+--------+--------------+-------------+
| Bessa  |        22.21 |         140 |
| ...    |          ... |         ... |
| ...    |          ... |         ... |
+--------+--------------+-------------+
```

---

### 8. Clientes cadastrados sem pedidos em setembro
**Pergunta:** Quantos clientes cadastrados nunca fizeram um pedido em setembro?

```sql
SELECT 
    COUNT(c.id_cliente) AS clientes_inativos
FROM clientes c
LEFT JOIN pedidos p ON c.id_cliente = p.id_cliente
WHERE p.pedido IS NULL;
```

**Saída esperada (Tabela SQL):**
```text
+-------------------+
| clientes_inativos |
+-------------------+
|               696 |
+-------------------+
```

---

## 🛠️ Tecnologias Utilizadas
* **PostgreSQL:** Sistema gerenciador de banco de dados relacional.
* **DBeaver:** Cliente SQL para escrita, execução e validação das queries.
* **Git & GitHub:** Versionamento do script `.sql` e documentação do projeto.[span_0](start_span)[span_0](end_span)[span_1](start_span)[span_1](end_span)[span_2](start_span)[span_2](end_span)
