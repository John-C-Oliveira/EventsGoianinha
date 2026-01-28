import sqlite3 from 'sqlite3';
import { fileURLToPath } from 'url';
import { dirname, join } from 'path';

const __filename = fileURLToPath(import.meta.url);
const __dirname = dirname(__filename);
const dbPath = join(__dirname, '..', '..', 'events.db');

const db = new sqlite3.Database(dbPath, (err) => {
  if (err) {
    console.error('Erro ao conectar ao banco:', err);
  } else {
    console.log('Conectado ao SQLite');
    initializeDatabase();
  }
});

function initializeDatabase() {
  db.serialize(() => {
    // Tabela de usuários
    db.run(`
      CREATE TABLE IF NOT EXISTS users (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nome TEXT NOT NULL,
        email TEXT UNIQUE NOT NULL,
        senha TEXT NOT NULL,
        tipo TEXT CHECK(tipo IN ('USUARIO_COMUM', 'ESTABELECIMENTO')) NOT NULL,
        criadoEm DATETIME DEFAULT CURRENT_TIMESTAMP
      )
    `);

    // Tabela de eventos
    db.run(`
      CREATE TABLE IF NOT EXISTS events (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        titulo TEXT NOT NULL,
        descricao TEXT,
        dataHora DATETIME NOT NULL,
        local TEXT NOT NULL,
        categoria TEXT CHECK(categoria IN ('SHOW', 'ESPORTE', 'RELIGIAO', 'FEIRA', 'REUNIAO', 'OUTROS')) NOT NULL,
        destaque BOOLEAN DEFAULT 0,
        criadoPor INTEGER NOT NULL,
        criadoEm DATETIME DEFAULT CURRENT_TIMESTAMP,
        FOREIGN KEY (criadoPor) REFERENCES users(id)
      )
    `);

    // Tabela de favoritos
    db.run(`
      CREATE TABLE IF NOT EXISTS favorites (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        usuarioId INTEGER NOT NULL,
        eventoId INTEGER NOT NULL,
        criadoEm DATETIME DEFAULT CURRENT_TIMESTAMP,
        FOREIGN KEY (usuarioId) REFERENCES users(id),
        FOREIGN KEY (eventoId) REFERENCES events(id),
        UNIQUE(usuarioId, eventoId)
      )
    `);

    console.log('Banco de dados inicializado');
  });
}

export default db;
