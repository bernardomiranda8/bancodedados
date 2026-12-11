USE estadinho;

-- 1) Ver todos os eventos cadastrados (jogos e shows)
SELECT id_evento, nome_evento, tipo_evento, data_evento
FROM Evento
ORDER BY data_evento;

-- 2) Filtrar apenas os eventos do tipo 'Show'
SELECT nome_evento, data_evento
FROM Evento
WHERE tipo_evento = 'Show'
ORDER BY data_evento;

-- 3) Ver os torcedores de uma cidade específica (cidade usada: Natal)
SELECT nome, cpf, telefone, cidade
FROM Torcedor
WHERE cidade = 'Natal'
ORDER BY nome;

-- 4) Listar os setores do mais barato para o mais caro
SELECT nome, preco, capacidade
FROM Setor
ORDER BY preco ASC;

-- 5) Ver quais setores têm capacidade maior ou igual a 100 pessoas do maior pro menor
SELECT nome, capacidade, preco
FROM Setor
WHERE capacidade >= 100
ORDER BY capacidade DESC;

-- 6) Ver os lotes do 1.º lote e quanto ainda têm disponível
SELECT id_evento, numero_lote, percentual, quantidade_disponivel
FROM Lote
WHERE numero_lote = 1
ORDER BY quantidade_disponivel DESC;

-- 7) Contar quantos torcedores estão cadastrados no sistema
SELECT COUNT(*) AS total_torcedores
FROM Torcedor;

-- 8) Somar a capacidade total de todos os setores do estádio
SELECT SUM(capacidade) AS capacidade_total
FROM Setor;

-- 9) Calcular o valor total arrecadado com os ingressos vendidos
SELECT SUM(valor_pago) AS total_arrecadado
FROM Ingresso;

-- 10) Contar quantos ingressos foram vendidos por tipo ('Inteira' e 'Meia-entrada')
SELECT tipo_ingresso, COUNT(*) AS qtd_ingressos
FROM Ingresso
GROUP BY tipo_ingresso;

-- 11) Mostrar o total arrecadado em cada evento
SELECT e.nome_evento, e.tipo_evento, SUM(i.valor_pago) AS total_evento
FROM Evento e
JOIN Ingresso i ON i.id_evento = e.id_evento
GROUP BY e.id_evento, e.nome_evento, e.tipo_evento
ORDER BY total_evento DESC;

-- 12) Mostrar quanto cada torcedor gastou no total
SELECT t.nome AS torcedor, COUNT(i.id_ingresso) AS qtd_ingressos, SUM(i.valor_pago) AS total_gasto
FROM Torcedor t
JOIN Ingresso i ON i.id_torcedor = t.id_torcedor
GROUP BY t.id_torcedor, t.nome
ORDER BY total_gasto DESC;

-- 13) Detalhe de cada ingresso: torcedor, evento, setor e valor pago
SELECT i.id_ingresso, t.nome AS torcedor, e.nome_evento, s.nome AS setor, i.tipo_ingresso, i.valor_pago
FROM Ingresso i
JOIN Torcedor t ON i.id_torcedor = t.id_torcedor
JOIN Evento e ON i.id_evento = e.id_evento
JOIN Setor s ON i.id_setor = s.id_setor
ORDER BY i.id_ingresso;

-- 14) Ver os ingressos com valor pago acima de R$ 100,00
SELECT id_ingresso, tipo_ingresso, valor_pago
FROM Ingresso
WHERE valor_pago > 100.00
ORDER BY valor_pago DESC;

-- 15) Contar quantos ingressos foram vendidos em cada setor
SELECT s.nome AS setor, COUNT(i.id_ingresso) AS qtd_ingressos
FROM Setor s
JOIN Ingresso i ON i.id_setor = s.id_setor
GROUP BY s.id_setor, s.nome
ORDER BY qtd_ingressos DESC;

-- 16) Listar todos os torcedores em ordem alfabética
SELECT id_torcedor, nome, cpf, cidade
FROM Torcedor
ORDER BY nome ASC;

-- 17) Mostrar apenas os ingressos do tipo 'Meia-entrada'
SELECT id_ingresso, id_evento, tipo_ingresso, valor_pago
FROM Ingresso
WHERE tipo_ingresso = 'Meia-entrada';

-- 18) Calcular a média de valor pago nos ingressos
SELECT AVG(valor_pago) AS media_valor_pago
FROM Ingresso;