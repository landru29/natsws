# NATS to WebSocket Bridge

Une application qui relie les messages NATS à des clients WebSocket, avec une interface React en temps réel.

## Architecture

- **Backend**: Serveur Go avec Cobra CLI qui:
  - Établit une connexion WebSocket sur `http://localhost:8000/ws`
  - Souscrit aux sujets NATS `foo` et `bar`
  - Diffuse les messages NATS aux clients WebSocket
  - Sert les fichiers statiques depuis le dossier `static`

- **Frontend**: Application React avec Vite qui:
  - Se connecte au serveur WebSocket
  - Affiche les messages en temps réel
  - Gère les états de connexion (connecté, en attente, déconnecté)

## Installation

### Prérequis

- Go 1.23+
- Node.js 18+
- NATS server en cours d'exécution sur `nats://localhost:4222`

### Configuration du backend

```bash
# Installer les dépendances Go
go mod download
```

### Configuration du frontend

```bash
cd frontend
npm install
```

## Utilisation

### Démarrage du backend

```bash
go run ./cmd/natsws/main.go serve
```

Options disponibles:
- `--nats-url`: URL du serveur NATS (défaut: `nats://localhost:4222`)
- `--listen`: Adresse d'écoute HTTP (défaut: `localhost:8000`)
- `--static`: Chemin vers le dossier des fichiers statiques (défaut: `./static`)

### Build du frontend

```bash
cd frontend
npm run build
```

Cela générera les fichiers statiques dans le dossier `static/`.

### Développement frontend

```bash
cd frontend
npm run dev
```

Cela lance un serveur Vite sur `http://localhost:5173` avec proxy WebSocket configuré.

## Flux de données

1. Un producteur NATS envoie des messages sur les sujets `foo` ou `bar`
2. Le serveur Go reçoit les messages via sa souscription NATS
3. Les messages sont convertis en JSON et diffusés à tous les clients WebSocket
4. L'interface React reçoit les messages et les affiche en temps réel

## Structure du projet

```
.
├── cmd/
│   └── natsws/
│       ├── main.go          # Point d'entrée
│       └── cmd/
│           ├── root.go      # Configuration Cobra
│           └── serve.go     # Commande serve
├── internal/
│   ├── app/
│   │   └── app.go           # Logique principale
│   ├── nats/
│   │   └── subscriber.go    # Souscription NATS
│   └── server/
│       ├── hub.go           # Gestion des clients WebSocket
│       ├── client.go        # Logique client WebSocket
│       └── ws.go            # Handler WebSocket
├── frontend/
│   ├── src/
│   │   ├── main.jsx         # Point d'entrée React
│   │   ├── App.jsx          # Composant principal
│   │   └── App.css          # Styles
│   ├── index.html
│   ├── vite.config.js
│   └── package.json
├── static/                  # Fichiers générés (à créer après build)
├── go.mod
└── README.md
```

## Exemple d'utilisation

### Avec NATS CLI

```bash
# Terminal 1: Démarrer le serveur Go
go run ./cmd/natsws/main.go serve

# Terminal 2: Ouvrir l'application dans le navigateur
open http://localhost:8000

# Terminal 3: Publier des messages NATS
nats pub foo "Hello foo"
nats pub bar "Hello bar"
```

Les messages apparaîtront instantanément dans l'interface React.
