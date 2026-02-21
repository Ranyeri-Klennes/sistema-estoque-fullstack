import express from 'express';
import { Pool } from 'pg';
import cors from 'cors';

const app = express();
app.use(cors());
app.use(express.json()); // Essencial para o POST ler o req.body

// Conexão com o banco (lembre de colocar a sua senha)
const pool = new Pool({
    user: 'postgres',
    host: 'localhost',
    database: 'estoque_moura',
    password: '0314',
    port: 5432,
});

// GET /produtos: Lista tudo
app.get('/produtos', async (req, res) => {
    try {
        const result = await pool.query('SELECT * FROM produtos ORDER BY id ASC');
        res.json(result.rows);
    } catch (err) {
        console.error(err);
        res.status(500).json({ erro: 'Erro ao buscar produtos no banco' });
    }
});

// POST /produtos: Cadastra ou Atualiza
app.post('/produtos', async (req, res) => {
    const { nome, quantidade } = req.body;

    try {
        // 1. Verifica se a bateria já existe no banco
        const check = await pool.query('SELECT * FROM produtos WHERE nome = $1', [nome]);

        if (check.rows.length > 0) {
            // 2. Se existe, faz o UPDATE somando a quantidade
            await pool.query(
                'UPDATE produtos SET quantidade = quantidade + $1 WHERE nome = $2',
                [quantidade, nome]
            );
            res.json({ mensagem: `Estoque da ${nome} atualizado!` });
        } else {
            // 3. Se não existe, faz o INSERT
            await pool.query(
                'INSERT INTO produtos (nome, quantidade) VALUES ($1, $2)',
                [nome, quantidade]
            );
            res.status(201).json({ mensagem: `${nome} cadastrada com sucesso!` });
        }
    } catch (err) {
        console.error(err);
        res.status(500).json({ erro: 'Erro ao salvar o produto' });
    }
});

// PUT /produtos/:id - Atualiza nome e quantidade pelo ID
app.put('/produtos/:id', async (req, res) => {
    const { id } = req.params;
    const { nome, quantidade } = req.body;

    try {
        await pool.query(
            'UPDATE produtos SET nome = $1, quantidade = $2 WHERE id = $3',
            [nome, quantidade, id]
        );
        res.json({ mensagem: 'Produto atualizado com sucesso!' });
    } catch (err) {
        res.status(500).json({ erro: 'Erro ao atualizar produto' });
    }
});

// DELETE /produtos/:id - Deleta o produto pelo ID
app.delete('/produtos/:id', async (req, res) => {
    const { id } = req.params;

    try {
        await pool.query('DELETE FROM produtos WHERE id = $1', [id]);
        res.json({ mensagem: 'Produto deletado com sucesso!' });
    } catch (err) {
        res.status(500).json({ erro: 'Erro ao deletar produto' });
    }
});
app.listen(3000, () => {
    console.log('🚀 Servidor rodando em http://localhost:3000');
});