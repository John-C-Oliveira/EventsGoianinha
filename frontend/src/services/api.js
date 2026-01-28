import axios from 'axios'

const API_BASE_URL = import.meta.env.VITE_API_URL || 'http://localhost:3000/api'

const api = axios.create({
  baseURL: API_BASE_URL,
  headers: {
    'Content-Type': 'application/json'
  }
})

// Adicionar token nas requisições
api.interceptors.request.use(
  (config) => {
    const token = localStorage.getItem('token')
    if (token) {
      config.headers.Authorization = `Bearer ${token}`
    }
    return config
  },
  (error) => Promise.reject(error)
)

// Interceptor para erro de autenticação
api.interceptors.response.use(
  (response) => response,
  (error) => {
    if (error.response?.status === 401) {
      localStorage.removeItem('token')
      localStorage.removeItem('user')
      window.location.href = '/login'
    }
    return Promise.reject(error)
  }
)

export const authAPI = {
  login: (email, password) =>
    api.post('/auth/login', { email, password }),
  register: (name, email, password, establishmentType) =>
    api.post('/auth/register', { name, email, password, establishmentType }),
  logout: () => {
    localStorage.removeItem('token')
    localStorage.removeItem('user')
  }
}

export const eventsAPI = {
  getAll: (filters = {}) =>
    api.get('/events', { params: filters }),
  getById: (id) =>
    api.get(`/events/${id}`),
  create: (eventData) =>
    api.post('/events', eventData),
  update: (id, eventData) =>
    api.put(`/events/${id}`, eventData),
  delete: (id) =>
    api.delete(`/events/${id}`),
  getByEstablishment: (establishmentId) =>
    api.get(`/events/establishment/${establishmentId}`)
}

export const favoritesAPI = {
  getAll: () =>
    api.get('/favorites'),
  addFavorite: (eventId) =>
    api.post('/favorites', { eventId }),
  removeFavorite: (eventId) =>
    api.delete(`/favorites/${eventId}`)
}

export default api
