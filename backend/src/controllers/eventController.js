import db from '../config/database.js';

const CATEGORIAS = ['SHOW', 'ESPORTE', 'RELIGIAO', 'FEIRA', 'REUNIAO', 'OUTROS'];

export function getEvents(req, res) {
  const { categoria, busca, somenteFavoritos } = req.query;
  const userId = req.userId;

  let query = `
    SELECT e.*, u.nome as estabelecimento
    FROM events e
    JOIN users u ON e.criadoPor = u.id
    WHERE 1=1
  `;
  const params = [];

  if (categoria && CATEGORIAS.includes(categoria)) {
    query += ' AND e.categoria = ?';
    params.push(categoria);
  }

  if (busca) {
    query += ' AND (e.titulo LIKE ? OR e.descricao LIKE ?)';
    params.push(`%${busca}%`, `%${busca}%`);
  }

  if (somenteFavoritos === 'true' && userId) {
    query += `
      AND e.id IN (
        SELECT eventoId FROM favorites WHERE usuarioId = ?
      )
    `;
    params.push(userId);
  }

  query += ' ORDER BY e.destaque DESC, e.dataHora ASC';

  db.all(query, params, (err, events) => {
    if (err) {
      return res.status(500).json({ erro: 'Erro ao buscar eventos' });
    }

    // Se usuário está autenticado, verificar favoritos
    if (userId) {
      db.all(
        'SELECT eventoId FROM favorites WHERE usuarioId = ?',
        [userId],
        (err, favorites) => {
          const favoritosIds = favorites ? favorites.map(f => f.eventoId) : [];
          const eventosComFavorito = events.map(e => ({
            ...e,
            isFavorite: favoritosIds.includes(e.id)
          }));
          res.json(eventosComFavorito);
        }
      );
    } else {
      res.json(events.map(e => ({ ...e, isFavorite: false })));
    }
  });
}

export function getEventById(req, res) {
  const { id } = req.params;
  const userId = req.userId;

  db.get(
    `
    SELECT e.*, u.nome as estabelecimento
    FROM events e
    JOIN users u ON e.criadoPor = u.id
    WHERE e.id = ?
    `,
    [id],
    (err, event) => {
      if (err) {
        return res.status(500).json({ erro: 'Erro ao buscar evento' });
      }

      if (!event) {
        return res.status(404).json({ erro: 'Evento não encontrado' });
      }

      if (userId) {
        db.get(
          'SELECT id FROM favorites WHERE usuarioId = ? AND eventoId = ?',
          [userId, id],
          (err, favorite) => {
            res.json({ ...event, isFavorite: !!favorite });
          }
        );
      } else {
        res.json({ ...event, isFavorite: false });
      }
    }
  );
}

export function createEvent(req, res) {
  const { titulo, descricao, dataHora, local, categoria, destaque } = req.body;
  const criadoPor = req.userId;

  if (!titulo || !dataHora || !local || !categoria) {
    return res.status(400).json({ erro: 'Dados obrigatórios faltando' });
  }

  if (!CATEGORIAS.includes(categoria)) {
    return res.status(400).json({ erro: 'Categoria inválida' });
  }

  db.run(
    `
    INSERT INTO events (titulo, descricao, dataHora, local, categoria, destaque, criadoPor)
    VALUES (?, ?, ?, ?, ?, ?, ?)
    `,
    [titulo, descricao || '', dataHora, local, categoria, destaque ? 1 : 0, criadoPor],
    function (err) {
      if (err) {
        return res.status(500).json({ erro: 'Erro ao criar evento' });
      }

      res.status(201).json({
        mensagem: 'Evento criado com sucesso',
        eventoId: this.lastID
      });
    }
  );
}

export function updateEvent(req, res) {
  const { id } = req.params;
  const { titulo, descricao, dataHora, local, categoria, destaque } = req.body;
  const userId = req.userId;

  db.get('SELECT criadoPor FROM events WHERE id = ?', [id], (err, event) => {
    if (err) {
      return res.status(500).json({ erro: 'Erro ao buscar evento' });
    }

    if (!event) {
      return res.status(404).json({ erro: 'Evento não encontrado' });
    }

    if (event.criadoPor !== userId) {
      return res.status(403).json({ erro: 'Você não pode editar este evento' });
    }

    const campos = [];
    const valores = [];

    if (titulo) {
      campos.push('titulo = ?');
      valores.push(titulo);
    }
    if (descricao !== undefined) {
      campos.push('descricao = ?');
      valores.push(descricao);
    }
    if (dataHora) {
      campos.push('dataHora = ?');
      valores.push(dataHora);
    }
    if (local) {
      campos.push('local = ?');
      valores.push(local);
    }
    if (categoria) {
      campos.push('categoria = ?');
      valores.push(categoria);
    }
    if (destaque !== undefined) {
      campos.push('destaque = ?');
      valores.push(destaque ? 1 : 0);
    }

    if (campos.length === 0) {
      return res.status(400).json({ erro: 'Nenhum campo para atualizar' });
    }

    valores.push(id);
    const query = `UPDATE events SET ${campos.join(', ')} WHERE id = ?`;

    db.run(query, valores, (err) => {
      if (err) {
        return res.status(500).json({ erro: 'Erro ao atualizar evento' });
      }
      res.json({ mensagem: 'Evento atualizado com sucesso' });
    });
  });
}

export function deleteEvent(req, res) {
  const { id } = req.params;
  const userId = req.userId;

  db.get('SELECT criadoPor FROM events WHERE id = ?', [id], (err, event) => {
    if (err) {
      return res.status(500).json({ erro: 'Erro ao buscar evento' });
    }

    if (!event) {
      return res.status(404).json({ erro: 'Evento não encontrado' });
    }

    if (event.criadoPor !== userId) {
      return res.status(403).json({ erro: 'Você não pode deletar este evento' });
    }

    db.run('DELETE FROM events WHERE id = ?', [id], (err) => {
      if (err) {
        return res.status(500).json({ erro: 'Erro ao deletar evento' });
      }

      // Deletar favoritos também
      db.run('DELETE FROM favorites WHERE eventoId = ?', [id], () => {
        res.json({ mensagem: 'Evento deletado com sucesso' });
      });
    });
  });
}

export function getMyEvents(req, res) {
  const userId = req.userId;

  db.all(
    `
    SELECT * FROM events
    WHERE criadoPor = ?
    ORDER BY dataHora ASC
    `,
    [userId],
    (err, events) => {
      if (err) {
        return res.status(500).json({ erro: 'Erro ao buscar eventos' });
      }
      res.json(events);
    }
  );
}
