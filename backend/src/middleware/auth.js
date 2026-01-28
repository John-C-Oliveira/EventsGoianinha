import { verifyToken } from '../config/jwt.js';

export function authenticateToken(req, res, next) {
  const authHeader = req.headers['authorization'];
  const token = authHeader && authHeader.split(' ')[1];

  if (!token) {
    return res.status(401).json({ erro: 'Token não fornecido' });
  }

  const payload = verifyToken(token);
  if (!payload) {
    return res.status(403).json({ erro: 'Token inválido ou expirado' });
  }

  req.userId = payload.userId;
  req.userType = payload.tipo;
  next();
}

export function requireEstabelecimento(req, res, next) {
  if (req.userType !== 'ESTABELECIMENTO') {
    return res.status(403).json({ erro: 'Apenas estabelecimentos podem acessar' });
  }
  next();
}
