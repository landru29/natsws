# NATS WebSocket Bridge - Quick Start Guide

## 🚀 Démarrage Rapide

### Option 1: Démarrage automatisé (Recommandé)

```bash
chmod +x start.sh
./start.sh
```

Cela va:
1. Installer les dépendances Node.js
2. Builder l'application React
3. Démarrer un serveur NATS avec Docker
4. Démarrer le serveur Go

Puis ouvrez http://localhost:8000 dans votre navigateur.

### Option 2: Démarrage manuel

**Terminal 1 - Serveur NATS:**
```bash
make nats-start
# ou directement: docker run -p 4222:4222 -p 8222:8222 nats:latest
```

**Terminal 2 - Serveur Go:**
```bash
make frontend-build
make go-run
```

**Terminal 3 - Envoyer des messages (optionnel):**
```bash
# Installer NATS CLI: https://github.com/nats-io/natscli
nats pub foo "Hello foo"
nats pub bar "Hello bar"
```

## 🛠️ Commandes Principales

### Build
```bash
# Installer les dépendances
make frontend-deps    # Node.js
go mod download       # Go

# Builder
make frontend-build   # React -> /static
make go-build         # Go -> bin/natsws
```

### Développement
```bash
# Serveur Go avec frontend
make dev

# Ou frontend en hot-reload séparé
make frontend-dev     # Terminal 1
make go-run-dev       # Terminal 2
```

### Maintenance
```bash
make nats-start       # Démarrer NATS
make nats-stop        # Arrêter NATS
make clean            # Nettoyer les fichiers générés
```

## 🐳 Avec Docker Compose

```bash
# Démarrer l'application complète
docker-compose up

# Arrêter
docker-compose down
```

## 📝 Messages de Test

Une fois l'application en cours d'exécution:

```bash
# Avec NATS CLI
nats pub foo "Test message foo"
nats pub bar "Test message bar"

# Ou avec curl (exemple brut)
curl -X POST http://localhost:4222/publish -d '{...}'
```

Les messages apparaîtront instantanément dans l'interface!

## 🔍 Troubleshooting

**Port 8000 déjà utilisé:**
```bash
# Utiliser un autre port
go run ./cmd/natsws/main.go serve --listen localhost:8001
```

**Problème de connexion NATS:**
```bash
# Vérifier que NATS est accessible
nats --server nats://localhost:4222 server info
```

**Problème de build Node.js:**
```bash
# Effacer et réinstaller
rm -rf frontend/node_modules
make frontend-deps
```

## 📊 Architecture

```
Client Browser
    ↓
React App (WebSocket)
    ↓
Go WebSocket Server
    ↓
NATS Subscriber
    ↓
NATS Bus (foo, bar)
```

Les messages NATS sont convertis en JSON et diffusés en temps réel aux clients WebSocket.

## 📚 Documentation Complète

Voir [README.md](README.md) pour plus de détails sur l'architecture et la structure du projet.
