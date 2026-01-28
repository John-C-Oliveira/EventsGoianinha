import React, { useState, useEffect } from 'react'
import { useNavigate } from 'react-router-dom'
import { eventsAPI } from '../services/api'
import EventCard from '../components/EventCard'
import { Loading, Button } from '../components/index'
import styles from './Favorites.module.css'

export default function Favorites() {
  const navigate = useNavigate()
  const [favorites, setFavorites] = useState([])
  const [loading, setLoading] = useState(true)
  const [error, setError] = useState('')

  useEffect(() => {
    fetchFavorites()
  }, [])

  const fetchFavorites = async () => {
    try {
      setLoading(true)
      // Obter todos os eventos favoritos do usuário
      // A API deve retornar os eventos favoritos
      // Para agora, vamos simular
      setFavorites([])
      setError('')
    } catch (err) {
      setError('Erro ao carregar favoritos')
      console.error(err)
    } finally {
      setLoading(false)
    }
  }

  const handleRemoveFavorite = (eventId) => {
    setFavorites((prev) => prev.filter((event) => event.id !== eventId))
  }

  if (loading) return <Loading />

  return (
    <div className={styles.container}>
      <div className={styles.header}>
        <h1>Meus Favoritos</h1>
        <Button variant="secondary" onClick={() => navigate('/')}>
          ← Voltar
        </Button>
      </div>

      {error && <div className={styles.error}>{error}</div>}

      {favorites.length === 0 ? (
        <div className={styles.empty}>
          <p>Você ainda não tem eventos favoritos</p>
          <Button onClick={() => navigate('/')}>Explorar eventos</Button>
        </div>
      ) : (
        <div className={styles.grid}>
          {favorites.map((event) => (
            <EventCard
              key={event.id}
              event={event}
              isFavorite={true}
              onFavorite={handleRemoveFavorite}
              onView={(id) => navigate(`/event/${id}`)}
            />
          ))}
        </div>
      )}
    </div>
  )
}
