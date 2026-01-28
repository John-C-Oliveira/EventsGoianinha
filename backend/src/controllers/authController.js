import bcryptjs from 'bcryptjs';
import db from '../config/database.js';
import { generateToken } from '../config/jwt.js';

export function register(req, res) {
  const { nome, email, senha, tipo } = req.body;

  if (!nome || !email || !senha || !tipo) {
    return res.status(400).json({ erro: 'Dados incompletos' });
  }

  if (!['USUARIO_COMUM', 'ESTABELECIMENTO'].includes(tipo)) {
    return res.status(400).json({ erro: 'Tipo de usuário inválido' });
  }

  const senhaCriptografada = bcryptjs.hashSync(senha, 10);

  db.run(
    'INSERT INTO users (nome, email, senha, tipo) VALUES (?, ?, ?, ?)',
    [nome, email, senhaCriptografada, tipo],
    function (err) {
      if (err) {
        if (err.message.includes('UNIQUE constraint failed')) {
          return res.status(400).json({ erro: 'Email já registrado' });
        }
        return res.status(500).json({ erro: 'Erro ao registrar' });
      }

      const token = generateToken(this.lastID, tipo);
      res.json({
        mensagem: 'Usuário registrado com sucesso',
        token,
        usuario: {
          id: this.lastID,
          nome,
          email,
          tipo
        }
      });
    }
  );
}

export function login(req, res) {
  const { email, senha } = req.body;

  if (!email || !senha) {
    return res.status(400).json({ erro: 'Email e senha obrigatórios' });
  }

  db.get('SELECT * FROM users WHERE email = ?', [email], (err, user) => {
    if (err) {
      return res.status(500).json({ erro: 'Erro ao buscar usuário' });
    }

    if (!user) {
      return res.status(401).json({ erro: 'Email ou senha incorretos' });
    }

    if (!bcryptjs.compareSync(senha, user.senha)) {
      return res.status(401).json({ erro: 'Email ou senha incorretos' });
    }

    const token = generateToken(user.id, user.tipo);
    res.json({
      mensagem: 'Login realizado com sucesso',
      token,
      usuario: {
        id: user.id,
        nome: user.nome,
        email: user.email,
        tipo: user.tipo
      }
    });
  });
}
