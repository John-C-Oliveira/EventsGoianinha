import React, { useState, useEffect } from 'react'
import { useParams, useNavigate } from 'react-router-dom'
import { eventsAPI, favoritesAPI } from '../services/api'
import { Loading, Button } from '../components/index'
import styles from './EventDetail.module.css'

export default function EventDetail() {
  const { id } = useParams()
  const navigate = useNavigate()
  const [event, setEvent] = useState(null)
  const [loading, setLoading] = useState(true)
  const [error, setError] = useState('')
  const [isFavorite, setIsFavorite] = useState(false)

  useEffect(() => {
    fetchEvent()
  }, [id])

  const fetchEvent = async () => {
    try {
      setLoading(true)
      const response = await eventsAPI.getById(id)
      setEvent(response.data)

      // Verificar se é favorito
      try {
        const favResponse = await favoritesAPI.getAll()
        const favoriteIds = favResponse.data.map((f) => f.eventId)
        setIsFavorite(favoriteIds.includes(id))
      } catch (err) {
        console.error('Erro ao verificar favorito:', err)
      }

      setError('')
    } catch (err) {
      setError('Evento não encontrado')
      console.error(err)
    } finally {
      setLoading(false)
    }
  }

  const handleFavorite = async () => {
    try {
      if (isFavorite) {
        await favoritesAPI.removeFavorite(id)
        setIsFavorite(false)
      } else {
        await favoritesAPI.addFavorite(id)
        setIsFavorite(true)
      }
    } catch (err) {
      alert('Erro ao atualizar favorito')
      console.error(err)
    }
  }

  if (loading) return <Loading />
  if (error) return <div className={styles.error}>{error}</div>
  if (!event) return <div className={styles.error}>Evento não encontrado</div>

  return (
    <div className={styles.container}>
      <Button
        variant="secondary"
        onClick={() => navigate('/')}
        className={styles.backBtn}
      >
        ← Voltar
      </Button>

      <div className={styles.detail}>
        <div className={styles.header}>
          <div>
            <h1>{event.title}</h1>
            <p className={styles.establishment}>{event.establishment}</p>
          </div>
          <button
            className={`${styles.favoriteBtn} ${isFavorite ? styles.active : ''}`}
            onClick={handleFavorite}
          >
            ♥ {isFavorite ? 'Favorito' : 'Favoritar'}
          </button>
        </div>

        <div className={styles.meta}>
          <div className={styles.metaItem}>
            <span className={styles.label}>Categoria:</span>
            <span className={styles.category}>{event.category}</span>
          </div>
          <div className={styles.metaItem}>
            <span className={styles.label}>Data:</span>
            <span>{new Date(event.date).toLocaleDateString('pt-BR')}</span>
          </div>
          {event.location && (
            <div className={styles.metaItem}>
              <span className={styles.label}>Local:</span>
              <span>{event.location}</span>
            </div>
          )}
        </div>

        <div className={styles.description}>
          <h2>Sobre o evento</h2>
          <p>{event.description}</p>
        </div>

        {event.price && (
          <div className={styles.price}>
            <h3>Preço: R$ {event.price.toFixed(2)}</h3>
          </div>
        )}

        {event.capacity && (
          <div className={styles.capacity}>
            <p>Capacidade: {event.capacity} pessoas</p>
          </div>
        )}

        <div className={styles.actions}>
          <Button onClick={() => alert('Contatar estabelecimento')}>
            📞 Contatar
          </Button>
          <Button variant="secondary" onClick={() => navigate('/')}>
            Voltar para eventos
          </Button>
        </div>
      </div>
    </div>
  )
}
