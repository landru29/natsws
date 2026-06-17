#!/bin/bash

# Guide de démarrage rapide

set -e

echo "╔════════════════════════════════════════════════════════════════╗"
echo "║   NATS WebSocket Bridge - Guide de démarrage                  ║"
echo "╚════════════════════════════════════════════════════════════════╝"
echo ""

# Step 1: Install dependencies
echo "ÉTAPE 1: Installation des dépendances"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

if [ ! -d "frontend/node_modules" ]; then
    echo "📦 Installation des dépendances Node.js..."
    make frontend-deps
    echo "✓ Dépendances Node.js installées"
else
    echo "✓ Dépendances Node.js déjà installées"
fi

echo ""

# Step 2: Build frontend
echo "ÉTAPE 2: Build du frontend React"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "🏗️  Compilation du frontend..."
make frontend-build
echo "✓ Frontend compilé vers /static"

echo ""

# Step 3: Start NATS
echo "ÉTAPE 3: Démarrage du serveur NATS"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

if docker ps --format "{{.Names}}" | grep -q "nats-server"; then
    echo "✓ Serveur NATS déjà en cours d'exécution"
else
    echo "🐳 Démarrage du serveur NATS..."
    make nats-start
    sleep 2
    echo "✓ Serveur NATS démarré"
fi

echo ""

# Step 4: Start Go server
echo "ÉTAPE 4: Démarrage du serveur Go"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "🚀 Démarrage du serveur sur http://localhost:8000..."
echo ""
make go-run
