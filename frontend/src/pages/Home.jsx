import React, { useState, useEffect } from 'react'
import { useNavigate } from 'react-router-dom'
import { eventsAPI, favoritesAPI } from '../services/api'
import EventCard from '../components/EventCard'
import { Loading, Button } from '../components/index'
import styles from './Home.module.css'

export default function Home() {
  const navigate = useNavigate()
  const [events, setEvents] = useState([])
  const [favorites, setFavorites] = useState([])
  const [loading, setLoading] = useState(true)
  const [error, setError] = useState('')
  const [searchTerm, setSearchTerm] = useState('')
  const [selectedCategory, setSelectedCategory] = useState('')

  const categories = ['Música', 'Esporte', 'Cultura', 'Gastronomia', 'Tecnologia']

  useEffect(() => {
    fetchEvents()
    fetchFavorites()
  }, [])

  const fetchEvents = async () => {
    try {
      setLoading(true)
      const response = await eventsAPI.getAll()
      setEvents(response.data)
      setError('')
    } catch (err) {
      setError('Erro ao carregar eventos')
      console.error(err)
    } finally {
      setLoading(false)
    }
  }

  const fetchFavorites = async () => {
    try {
      const response = await favoritesAPI.getAll()
      setFavorites(response.data.map((f) => f.eventId))
    } catch (err) {
      console.error('Erro ao carregar favoritos:', err)
    }
  }

  const handleFavorite = async (eventId) => {
    try {
      if (favorites.includes(eventId)) {
        await favoritesAPI.removeFavorite(eventId)
        setFavorites((prev) => prev.filter((id) => id !== eventId))
      } else {
        await favoritesAPI.addFavorite(eventId)
        setFavorites((prev) => [...prev, eventId])
      }
    } catch (err) {
      alert('Erro ao atualizar favorito')
      console.error(err)
    }
  }

  const filteredEvents = events.filter((event) => {
    const matchesSearch = event.title
      .toLowerCase()
      .includes(searchTerm.toLowerCase())
    const matchesCategory = !selectedCategory || event.category === selectedCategory
    return matchesSearch && matchesCategory
  })

  if (loading) return <Loading />

  return (
    <div className={styles.container}>
      <div className={styles.header}>
        <h1>Eventos em Goianinha</h1>
        <Button variant="primary" onClick={() => navigate('/create-event')}>
          + Criar Evento
        </Button>
      </div>

      <div className={styles.filters}>
        <input
          type="text"
          placeholder="🔍 Buscar eventos..."
          value={searchTerm}
          onChange={(e) => setSearchTerm(e.target.value)}
          className={styles.search}
        />
        <div className={styles.categoryFilter}>
          <button
            className={!selectedCategory ? styles.active : ''}
            onClick={() => setSelectedCategory('')}
          >
            Todos
          </button>
          {categories.map((cat) => (
            <button
              key={cat}
              className={selectedCategory === cat ? styles.active : ''}
              onClick={() => setSelectedCategory(cat)}
            >
              {cat}
            </button>
          ))}
        </div>
      </div>

      {error && <div className={styles.error}>{error}</div>}

      {filteredEvents.length === 0 ? (
        <div className={styles.empty}>
          <p>Nenhum evento encontrado</p>
        </div>
      ) : (
        <div className={styles.grid}>
          {filteredEvents.map((event) => (
            <EventCard
              key={event.id}
              event={event}
              isFavorite={favorites.includes(event.id)}
              onFavorite={handleFavorite}
              onView={(id) => navigate(`/event/${id}`)}
            />
          ))}
        </div>
      )}
    </div>
  )
}
