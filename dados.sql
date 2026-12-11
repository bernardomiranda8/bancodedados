use estadinho;

-- 1. EVENTO (10 jogos / partidas de futebol)
INSERT INTO Evento (nome_evento, tipo_evento, data_evento)
VALUES
    ('Final do Campeonato Estadual', 'Futebol', '2026-12-20'),
    ('Clássico Rei do Estádio', 'Futebol', '2026-12-27'),
    ('Semifinal da Copa Regional', 'Futebol', '2027-01-10'),
    ('Amistoso Internacional no Estádio', 'Futebol', '2027-01-18'),
    ('Rodada de Abertura do Brasileirão', 'Futebol', '2027-02-05'),
    ('Dérbi da Capital', 'Futebol', '2027-02-14'),
    ('Quartas de Final da Copa do Nordeste', 'Futebol', '2027-02-22'),
    ('Jogo Beneficente das Estrelas', 'Futebol', '2027-03-04'),
    ('Decisão da Taça do Estádio', 'Futebol', '2027-03-12'),
    ('Última Rodada da Fase de Grupos', 'Futebol', '2027-03-20');

-- 2. SETOR (10 setores de estádio com capacidade)
INSERT INTO Setor (nome, preco, capacidade)
VALUES
    ('Arquibancada Inferior Mandante', 70.00, 120),
    ('Arquibancada Superior Mandante', 50.00, 160),
    ('Arquibancada Visitante', 65.00, 80),
    ('Geral', 35.00, 200),
    ('Cadeira Catimba', 110.00, 90),
    ('Cadeira Especial', 150.00, 70),
    ('Camarote do Estádio', 320.00, 30),
    ('Tribuna de Honra', 250.00, 40),
    ('Setor Norte da Torcida', 60.00, 100),
    ('Setor Sul da Torcida', 60.00, 100);

-- 3. LOTE (10 registos — 1.º e 2.º lote com 50% cada para os 5 primeiros eventos)
INSERT INTO Lote (id_evento, numero_lote, percentual, quantidade_disponivel)
VALUES
    (1, 1, 50.00, 60),
    (1, 2, 50.00, 60),
    (2, 1, 50.00, 80),
    (2, 2, 50.00, 80),
    (3, 1, 50.00, 40),
    (3, 2, 50.00, 40),
    (4, 1, 50.00, 100),
    (4, 2, 50.00, 100),
    (5, 1, 50.00, 50),
    (5, 2, 50.00, 50);

-- 4. TORCEDOR (10 torcedores com CPF único)
INSERT INTO Torcedor (nome, cpf, cidade, rua, telefone)
VALUES
    ('Lucas Almeida', '123.456.789-01', 'Natal', 'Rua das Palmeiras, 120', '(84) 99999-1111'),
    ('Mariana Silva', '987.654.321-09', 'Mossoró', 'Av. do Estádio, 450', '(84) 98888-2222'),
    ('Rafael Costa', '234.567.890-12', 'Touros', 'Rua do Porto, 85', '(84) 97777-3333'),
    ('Camila Rocha', '345.678.901-23', 'Parnamirim', 'Rua Bela Vista, 310', '(84) 96666-4444'),
    ('Bruno Ferreira', '456.789.012-34', 'Caicó', 'Av. Seridó, 77', '(84) 95555-5555'),
    ('Juliana Mendes', '567.890.123-45', 'São Gonçalo', 'Rua São José, 540', '(84) 94444-6666'),
    ('Thiago Oliveira', '678.901.234-56', 'Macaíba', 'Rua do Sol, 19', '(84) 93333-7777'),
    ('Larissa Santos', '789.012.345-67', 'Ceará-Mirim', 'Av. Principal, 900', '(84) 92222-8888'),
    ('Gabriel Pereira', '890.123.456-78', 'Currais Novos', 'Rua do Cruzeiro, 64', '(84) 91111-9999'),
    ('Beatriz Lima', '012.345.678-90', 'Natal', 'Rua Ponta Negra, 215', '(84) 99887-7665');

-- 5. INGRESSO (10 ingressos no estádio)
INSERT INTO Ingresso (id_evento, id_lote, id_torcedor, id_setor, tipo_ingresso, valor_pago)
VALUES
    (1, 1, 1, 1, 'Inteira', 70.00),
    (1, 1, 2, 1, 'Meia-entrada', 35.00),
    (1, 2, 3, 3, 'Inteira', 65.00),
    (2, 3, 4, 5, 'Inteira', 110.00),
    (2, 4, 5, 6, 'Meia-entrada', 75.00),
    (3, 5, 6, 2, 'Inteira', 50.00),
    (3, 6, 7, 4, 'Meia-entrada', 17.50),
    (4, 7, 8, 7, 'Inteira', 320.00),
    (5, 9, 9, 8, 'Inteira', 250.00),
    (5, 10, 10, 9, 'Meia-entrada', 30.00);

UPDATE Evento SET nome_evento = 'Festival de Verão na Arena', tipo_evento = 'Show' WHERE id_evento = 2;
UPDATE Evento SET nome_evento = 'Noite do Samba e Pagode', tipo_evento = 'Show' WHERE id_evento = 4;
UPDATE Evento SET nome_evento = 'Show Especial de Rock Nacional', tipo_evento = 'Show' WHERE id_evento = 6;
UPDATE Evento SET nome_evento = 'Festival Sertanejo da Capital', tipo_evento = 'Show' WHERE id_evento = 8;
UPDATE Evento SET nome_evento = 'Turnê Acústica MPB ao Vivo', tipo_evento = 'Show' WHERE id_evento = 10;


