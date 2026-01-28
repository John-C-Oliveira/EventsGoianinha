import React, { useState } from 'react'
import { useNavigate, Link } from 'react-router-dom'
import { authAPI } from '../services/api'
import { Input, Button } from '../components/index'
import styles from './Register.module.css'

export default function Register() {
  const navigate = useNavigate()
  const [formData, setFormData] = useState({
    name: '',
    email: '',
    password: '',
    establishmentType: 'estabelecimento'
  })
  const [errors, setErrors] = useState({})
  const [loading, setLoading] = useState(false)
  const [generalError, setGeneralError] = useState('')

  const handleChange = (e) => {
    const { name, value } = e.target
    setFormData((prev) => ({ ...prev, [name]: value }))
    setErrors((prev) => ({ ...prev, [name]: '' }))
  }

  const validateForm = () => {
    const newErrors = {}
    if (!formData.name) newErrors.name = 'Nome é obrigatório'
    if (!formData.email) newErrors.email = 'Email é obrigatório'
    else if (!/\S+@\S+\.\S+/.test(formData.email))
      newErrors.email = 'Email inválido'
    if (!formData.password) newErrors.password = 'Senha é obrigatória'
    else if (formData.password.length < 6)
      newErrors.password = 'Senha deve ter no mínimo 6 caracteres'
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
      await authAPI.register(
        formData.name,
        formData.email,
        formData.password,
        formData.establishmentType
      )
      navigate('/login')
    } catch (error) {
      setGeneralError(
        error.response?.data?.message || 'Erro ao criar conta'
      )
    } finally {
      setLoading(false)
    }
  }

  return (
    <div className={styles.container}>
      <div className={styles.card}>
        <h1>Cadastro</h1>
        {generalError && <div className={styles.error}>{generalError}</div>}
        <form onSubmit={handleSubmit}>
          <Input
            label="Nome"
            type="text"
            name="name"
            value={formData.name}
            onChange={handleChange}
            error={errors.name}
            placeholder="Seu nome"
          />
          <Input
            label="Email"
            type="email"
            name="email"
            value={formData.email}
            onChange={handleChange}
            error={errors.email}
            placeholder="seu@email.com"
          />
          <Input
            label="Senha"
            type="password"
            name="password"
            value={formData.password}
            onChange={handleChange}
            error={errors.password}
            placeholder="Sua senha"
          />
          <div className={styles.formGroup}>
            <label>Tipo de Estabelecimento</label>
            <select
              name="establishmentType"
              value={formData.establishmentType}
              onChange={handleChange}
              className={styles.select}
            >
              <option value="estabelecimento">Estabelecimento</option>
              <option value="usuario">Usuário</option>
            </select>
          </div>
          <Button disabled={loading} type="submit">
            {loading ? 'Cadastrando...' : 'Cadastrar'}
          </Button>
        </form>
        <p className={styles.login}>
          Já tem conta? <Link to="/login">Faça login</Link>
        </p>
      </div>
    </div>
  )
}
