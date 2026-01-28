import React, { useState } from 'react'
import { useNavigate } from 'react-router-dom'
import { eventsAPI } from '../services/api'
import { Input, Button } from '../components/index'
import styles from './CreateEvent.module.css'

export default function CreateEvent() {
  const navigate = useNavigate()
  const [formData, setFormData] = useState({
    title: '',
    description: '',
    category: 'Música',
    date: '',
    location: '',
    price: '',
    capacity: ''
  })
  const [errors, setErrors] = useState({})
  const [loading, setLoading] = useState(false)
  const [generalError, setGeneralError] = useState('')

  const categories = ['Música', 'Esporte', 'Cultura', 'Gastronomia', 'Tecnologia']

  const handleChange = (e) => {
    const { name, value } = e.target
    setFormData((prev) => ({ ...prev, [name]: value }))
    setErrors((prev) => ({ ...prev, [name]: '' }))
  }

  const validateForm = () => {
    const newErrors = {}
    if (!formData.title) newErrors.title = 'Título é obrigatório'
    if (!formData.description) newErrors.description = 'Descrição é obrigatória'
    if (!formData.date) newErrors.date = 'Data é obrigatória'
    return newErrors
  }

  const handleSubmit = async (e) => {
    e.preventDefault()
    const newErrors = validateForm()
    if (Object.keys(newErrors).length > 0) {
      setErrors(newErrors)
      return
    }

    setLoading(true)
    setGeneralError('')
    try {
      const eventData = {
        ...formData,
        price: formData.price ? parseFloat(formData.price) : 0,
        capacity: formData.capacity ? parseInt(formData.capacity) : null
      }
      await eventsAPI.create(eventData)
      navigate('/my-events')
    } catch (error) {
      setGeneralError(
        error.response?.data?.message || 'Erro ao criar evento'
      )
    } finally {
      setLoading(false)
    }
  }

  return (
    <div className={styles.container}>
      <div className={styles.card}>
        <h1>Criar Novo Evento</h1>
        {generalError && <div className={styles.error}>{generalError}</div>}
        <form onSubmit={handleSubmit}>
          <Input
            label="Título do Evento"
            type="text"
            name="title"
            value={formData.title}
            onChange={handleChange}
            error={errors.title}
            placeholder="Nome do evento"
          />

          <div className={styles.formGroup}>
            <label>Descrição</label>
            <textarea
              name="description"
              value={formData.description}
              onChange={handleChange}
              placeholder="Descreva seu evento"
              rows="5"
              className={errors.description ? styles.error : ''}
            />
            {errors.description && (
              <span className={styles.errorMessage}>{errors.description}</span>
            )}
          </div>

          <div className={styles.formGroup}>
            <label>Categoria</label>
            <select
              name="category"
              value={formData.category}
              onChange={handleChange}
              className={styles.select}
            >
              {categories.map((cat) => (
                <option key={cat} value={cat}>
                  {cat}
                </option>
              ))}
            </select>
          </div>

          <Input
            label="Data do Evento"
            type="datetime-local"
            name="date"
            value={formData.date}
            onChange={handleChange}
            error={errors.date}
          />

          <Input
            label="Local (opcional)"
            type="text"
            name="location"
            value={formData.location}
            onChange={handleChange}
            placeholder="Endereço do evento"
          />

          <div className={styles.row}>
            <Input
              label="Preço (opcional)"
              type="number"
              name="price"
              value={formData.price}
              onChange={handleChange}
              placeholder="0.00"
              step="0.01"
            />

            <Input
              label="Capacidade (opcional)"
              type="number"
              name="capacity"
              value={formData.capacity}
              onChange={handleChange}
              placeholder="Número de pessoas"
            />
          </div>

          <Button disabled={loading} type="submit">
            {loading ? 'Criando...' : 'Criar Evento'}
          </Button>
        </form>

        <button
          className={styles.cancelBtn}
          onClick={() => navigate('/my-events')}
        >
          Cancelar
        </button>
      </div>
    </div>
  )
}
