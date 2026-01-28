import db from '../config/database.js';

export function addFavorite(req, res) {
  const { eventoId } = req.body;
  const usuarioId = req.userId;

  if (!eventoId) {
    return res.status(400).json({ erro: 'eventoId obrigatório' });
  }

  db.run(
    'INSERT INTO favorites (usuarioId, eventoId) VALUES (?, ?)',
    [usuarioId, eventoId],
    function (err) {
      if (err) {
        if (err.message.includes('UNIQUE constraint failed')) {
          return res.status(400).json({ erro: 'Evento já favoritado' });
        }
        return res.status(500).json({ erro: 'Erro ao favoritar' });
      }

      res.status(201).json({ mensagem: 'Evento favoritado com sucesso' });
    }
  );
}

export function removeFavorite(req, res) {
  const { eventoId } = req.params;
  const usuarioId = req.userId;

  db.run(
    'DELETE FROM favorites WHERE usuarioId = ? AND eventoId = ?',
    [usuarioId, eventoId],
    function (err) {
      if (err) {
        return res.status(500).json({ erro: 'Erro ao remover favorito' });
      }

      if (this.changes === 0) {
        return res.status(404).json({ erro: 'Favorito não encontrado' });
      }

      res.json({ mensagem: 'Evento desfavoritado com sucesso' });
    }
  );
}

export function getFavorites(req, res) {
  const usuarioId = req.userId;

  db.all(
    `
    SELECT e.*, u.nome as estabelecimento
    FROM events e
    JOIN users u ON e.criadoPor = u.id
    WHERE e.id IN (
      SELECT eventoId FROM favorites WHERE usuarioId = ?
    )
    ORDER BY e.dataHora ASC
    `,
    [usuarioId],
    (err, events) => {
      if (err) {
        return res.status(500).json({ erro: 'Erro ao buscar favoritos' });
      }

      res.json(events.map(e => ({ ...e, isFavorite: true })));
    }
  );
}
