-- 1. Criar tabela de Usuários (Baseado no seu README do UserService)
CREATE TABLE IF NOT EXISTS users (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    senha VARCHAR(255) NOT NULL,
    telefone VARCHAR(20),
    imagem TEXT, -- Para o Base64 que você mencionou
    data_nascimento DATE,
    cpf_usuario VARCHAR(14) UNIQUE,
    type_user VARCHAR(50) DEFAULT 'owner', -- owner, employee, client
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. Criar tabela de Transações (Para o Dashboard não dar erro)
CREATE TABLE IF NOT EXISTS transactions (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id) ON DELETE CASCADE,
    date DATE DEFAULT CURRENT_DATE,
    products INTEGER DEFAULT 0,
    cost DECIMAL(10,2) DEFAULT 0.00
);

-- 3. Inserir um usuário de teste para você conseguir logar de cara
-- A senha abaixo é um exemplo (se o seu UserService usa Bcrypt, o login pode falhar até você registrar um novo pelo front)
INSERT INTO users (nome, email, senha, role, cpf_usuario) 
VALUES ('Admin Local', 'admin@teste.com', '123456', 'owner', '000.000.000-00')
ON CONFLICT DO NOTHING;

-- 4. Inserir transações de exemplo para o gráfico do Dashboard
INSERT INTO transactions (user_id, products, cost) VALUES (1, 5, 150.00), (1, 2, 89.90);