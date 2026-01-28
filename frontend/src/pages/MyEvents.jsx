import React, { useState, useEffect } from 'react'
import { useNavigate } from 'react-router-dom'
import { eventsAPI } from '../services/api'
import EventCard from '../components/EventCard'
import { Loading, Button } from '../components/index'
import styles from './MyEvents.module.css'

export default function MyEvents() {
  const navigate = useNavigate()
  const [events, setEvents] = useState([])
  const [loading, setLoading] = useState(true)
  const [error, setError] = useState('')
  const user = JSON.parse(localStorage.getItem('user') || '{}')

  useEffect(() => {
    fetchMyEvents()
  }, [])

  const fetchMyEvents = async () => {
    try {
      setLoading(true)
      const response = await eventsAPI.getByEstablishment(user.id)
      setEvents(response.data)
      setError('')
    } catch (err) {
      setError('Erro ao carregar seus eventos')
      console.error(err)
    } finally {
      setLoading(false)
    }
  }

  const handleDelete = async (eventId) => {
    if (!confirm('Tem certeza que deseja deletar este evento?')) return

    try {
      await eventsAPI.delete(eventId)
      setEvents((prev) => prev.filter((event) => event.id !== eventId))
    } catch (err) {
      alert('Erro ao deletar evento')
      console.error(err)
    }
  }

  if (loading) return <Loading />

  return (
    <div className={styles.container}>
      <div className={styles.header}>
        <h1>Meus Eventos</h1>
        <div className={styles.actions}>
          <Button onClick={() => navigate('/create-event')}>
            + Criar Evento
          </Button>
          <Button variant="secondary" onClick={() => navigate('/')}>
            Voltar
          </Button>
        </div>
      </div>

      {error && <div className={styles.error}>{error}</div>}

      {events.length === 0 ? (
        <div className={styles.empty}>
          <p>Você ainda não criou nenhum evento</p>
          <Button onClick={() => navigate('/create-event')}>
            Criar seu primeiro evento
          </Button>
        </div>
      ) : (
        <div className={styles.grid}>
          {events.map((event) => (
            <div key={event.id} className={styles.eventWrapper}>
              <EventCard
                event={event}
                isFavorite={false}
                onFavorite={() => {}}
                onView={(id) => navigate(`/event/${id}`)}
              />
              <div className={styles.eventActions}>
                <button
                  className={styles.editBtn}
                  onClick={() => navigate(`/edit-event/${event.id}`)}
                >
                  ✎ Editar
                </button>
                <button
                  className={styles.deleteBtn}
                  onClick={() => handleDelete(event.id)}
                >
                  🗑 Deletar
                </button>
              </div>
            </div>
          ))}
        </div>
      )}
    </div>
  )
}
