import React from 'react'
import { Link, useNavigate } from 'react-router-dom'
import styles from './Header.module.css'

export default function Header({ user, onLogout }) {
  const navigate = useNavigate()

  const handleLogout = () => {
    onLogout()
    navigate('/login')
  }

  return (
    <header className={styles.header}>
      <div className={styles.container}>
        <Link to="/" className={styles.logo}>
          🎉 Events Goianinha
        </Link>
        <nav className={styles.nav}>
          {user ? (
            <>
              <span className={styles.user}>{user.name}</span>
              <Link to="/my-events">Meus Eventos</Link>
              <Link to="/favorites">Favoritos</Link>
              <button className={styles.logoutBtn} onClick={handleLogout}>
                Sair
              </button>
            </>
          ) : (
            <>
              <Link to="/login">Login</Link>
              <Link to="/register">Cadastro</Link>
            </>
          )}
        </nav>
      </div>
    </header>
  )
}
