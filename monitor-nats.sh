#!/bin/bash

# Script pour surveiller les messages NATS en temps réel

NATS_URL="${NATS_URL:-nats://localhost:4222}"

echo "NATS Message Monitor"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "NATS URL: $NATS_URL"
echo "Listening to subjects: foo, bar"
echo "Press Ctrl+C to stop"
echo ""

if command -v nats &> /dev/null; then
    # Subscribe to multiple subjects
    nats sub 'foo' 'bar' --server "$NATS_URL"
else
    echo "❌ NATS CLI not found"
    echo ""
    echo "Install NATS CLI to use this tool:"
    echo "   https://github.com/nats-io/natscli"
fi
