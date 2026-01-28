import React, { useState, useEffect } from 'react'
import { useParams, useNavigate } from 'react-router-dom'
import { eventsAPI } from '../services/api'
import { Input, Button, Loading } from '../components/index'
import styles from './EditEvent.module.css'

export default function EditEvent() {
  const { id } = useParams()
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
  const [loading, setLoading] = useState(true)
  const [saving, setSaving] = useState(false)
  const [generalError, setGeneralError] = useState('')

  const categories = ['Música', 'Esporte', 'Cultura', 'Gastronomia', 'Tecnologia']

  useEffect(() => {
    fetchEvent()
  }, [id])

  const fetchEvent = async () => {
    try {
      const response = await eventsAPI.getById(id)
      const event = response.data
      setFormData({
        title: event.title,
        description: event.description,
        category: event.category,
        date: event.date,
        location: event.location || '',
        price: event.price || '',
        capacity: event.capacity || ''
      })
    } catch (err) {
      setGeneralError('Evento não encontrado')
      console.error(err)
    } finally {
      setLoading(false)
    }
  }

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

    setSaving(true)
    setGeneralError('')
    try {
      const eventData = {
        ...formData,
        price: formData.price ? parseFloat(formData.price) : 0,
        capacity: formData.capacity ? parseInt(formData.capacity) : null
      }
      await eventsAPI.update(id, eventData)
      navigate('/my-events')
    } catch (error) {
      setGeneralError(
        error.response?.data?.message || 'Erro ao atualizar evento'
      )
    } finally {
      setSaving(false)
    }
  }

  if (loading) return <Loading />

  return (
    <div className={styles.container}>
      <div className={styles.card}>
        <h1>Editar Evento</h1>
        {generalError && <div className={styles.error}>{generalError}</div>}
        <form onSubmit={handleSubmit}>
          <Input
            label="Título do Evento"
            type="text"
            name="title"
            value={formData.title}
            onChange={handleChange}
            error={errors.title}
          />

          <div className={styles.formGroup}>
            <label>Descrição</label>
            <textarea
              name="description"
              value={formData.description}
              onChange={handleChange}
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
          />

          <div className={styles.row}>
            <Input
              label="Preço (opcional)"
              type="number"
              name="price"
              value={formData.price}
              onChange={handleChange}
              step="0.01"
            />

            <Input
              label="Capacidade (opcional)"
              type="number"
              name="capacity"
              value={formData.capacity}
              onChange={handleChange}
            />
          </div>

          <Button disabled={saving} type="submit">
            {saving ? 'Salvando...' : 'Salvar Alterações'}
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
