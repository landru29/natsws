#!/bin/bash

# Script pour tester la connexion WebSocket et envoyer des messages NATS

set -e

echo "=== NATS WebSocket Bridge - Test Script ==="
echo ""

# Vérifier les prérequis
echo "Vérification des prérequis..."
if ! command -v nats &> /dev/null; then
    echo "⚠️  NATS CLI n'est pas installé. Installez-le avec:"
    echo "   brew install nats-io/nats-tools/nats"
    echo "   ou consultez https://github.com/nats-io/natscli"
fi

if ! command -v curl &> /dev/null; then
    echo "❌ curl est requis"
    exit 1
fi

echo "✓ Prérequis vérifiés"
echo ""

# Vérifier le serveur NATS
echo "Vérification du serveur NATS..."
if curl -s nats://localhost:4222 &> /dev/null || nc -z localhost 4222 2>/dev/null; then
    echo "✓ Serveur NATS est accessible"
else
    echo "❌ Serveur NATS n'est pas accessible sur localhost:4222"
    echo "   Lancez-le avec: make nats-start"
    exit 1
fi
echo ""

# Vérifier le serveur Go
echo "Vérification du serveur HTTP..."
if curl -s http://localhost:8000 &> /dev/null; then
    echo "✓ Serveur HTTP est accessible sur http://localhost:8000"
else
    echo "❌ Serveur HTTP n'est pas accessible sur http://localhost:8000"
    echo "   Lancez-le avec: go run ./cmd/natsws/main.go serve"
    exit 1
fi
echo ""

# Envoyer des messages de test
echo "Envoi de messages de test..."
if command -v nats &> /dev/null; then
    echo "Envoi d'un message sur le sujet 'foo'..."
    nats pub foo "Test message foo - $(date)" 2>/dev/null || echo "Note: nats CLI non disponible, utilisez un autre client"

    echo "Envoi d'un message sur le sujet 'bar'..."
    nats pub bar "Test message bar - $(date)" 2>/dev/null || echo "Note: nats CLI non disponible, utilisez un autre client"
else
    echo "⚠️  NATS CLI non disponible pour envoyer des messages de test"
fi

echo ""
echo "✓ Test terminé!"
echo ""
echo "Ouvrez http://localhost:8000 dans votre navigateur pour voir les messages"
