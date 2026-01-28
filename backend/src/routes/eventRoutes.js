import express from 'express';
import {
  getEvents,
  getEventById,
  createEvent,
  updateEvent,
  deleteEvent,
  getMyEvents
} from '../controllers/eventController.js';
import { authenticateToken, requireEstabelecimento } from '../middleware/auth.js';

const router = express.Router();

// Rotas públicas
router.get('/', getEvents);
router.get('/:id', getEventById);

// Rotas protegidas
router.post('/', authenticateToken, requireEstabelecimento, createEvent);
router.put('/:id', authenticateToken, requireEstabelecimento, updateEvent);
router.delete('/:id', authenticateToken, requireEstabelecimento, deleteEvent);
router.get('/user/my-events', authenticateToken, requireEstabelecimento, getMyEvents);

export default router;
