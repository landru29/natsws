import { useEffect, useState } from 'react'
import './App.css'

function App() {
  const [messages, setMessages] = useState([])
  const [status, setStatus] = useState('Connecting...')
  const [ws, setWs] = useState(null)

  useEffect(() => {
    // Construct WebSocket URL
    const protocol = window.location.protocol === 'https:' ? 'wss:' : 'ws:'
    const wsUrl = `${protocol}//${window.location.host}/ws`

    const websocket = new WebSocket(wsUrl)

    websocket.onopen = () => {
      console.log('WebSocket connected')
      setStatus('Connected')
    }

    websocket.onmessage = (event) => {
      try {
        const message = JSON.parse(event.data)
        console.log('Received message:', message)
        setMessages((prevMessages) => [
          {
            id: Date.now(),
            ...message,
            receivedAt: new Date().toLocaleTimeString(),
          },
          ...prevMessages,
        ])
      } catch (error) {
        console.error('Error parsing message:', error)
      }
    }

    websocket.onerror = (error) => {
      console.error('WebSocket error:', error)
      setStatus('Error')
    }

    websocket.onclose = () => {
      console.log('WebSocket disconnected')
      setStatus('Disconnected')
      // Try to reconnect after 3 seconds
      setTimeout(() => {
        window.location.reload()
      }, 3000)
    }

    setWs(websocket)

    return () => {
      websocket.close()
    }
  }, [])

  return (
    <div className="app">
      <header className="app-header">
        <h1>NATS WebSocket Bridge</h1>
        <div className={`status ${status.toLowerCase()}`}>
          <span className="status-dot"></span>
          {status}
        </div>
      </header>

      <main className="app-main">
        <div className="messages-container">
          <h2>Messages</h2>
          {messages.length === 0 ? (
            <p className="empty-message">Waiting for messages...</p>
          ) : (
            <div className="messages-list">
              {messages.map((msg) => (
                <div key={msg.id} className="message-item">
                  <div className="message-header">
                    <span className={`subject ${msg.subject}`}>{msg.subject}</span>
                    <span className="timestamp">{msg.receivedAt}</span>
                  </div>
                  <div className="message-body">
                    <pre>{msg.data}</pre>
                  </div>
                </div>
              ))}
            </div>
          )}
        </div>
      </main>

      <footer className="app-footer">
        <p>Total messages received: {messages.length}</p>
      </footer>
    </div>
  )
}

export default App
