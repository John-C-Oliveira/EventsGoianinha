import React from 'react'
import styles from './EventCard.module.css'

export default function EventCard({ event, onFavorite, isFavorite, onView }) {
  return (
    <div className={styles.card}>
      <div className={styles.header}>
        <h3>{event.title}</h3>
        <button
          className={`${styles.favoriteBtn} ${isFavorite ? styles.active : ''}`}
          onClick={() => onFavorite(event.id)}
          title={isFavorite ? 'Remover dos favoritos' : 'Adicionar aos favoritos'}
        >
          ♥
        </button>
      </div>
      <p className={styles.establishment}>{event.establishment}</p>
      <p className={styles.description}>{event.description}</p>
      <div className={styles.meta}>
        <span className={styles.category}>{event.category}</span>
        <span className={styles.date}>
          {new Date(event.date).toLocaleDateString('pt-BR')}
        </span>
      </div>
      <button className={styles.viewBtn} onClick={() => onView(event.id)}>
        Ver Detalhes
      </button>
    </div>
  )
}
