#!/bin/bash

# Script pour publier des messages de test sur NATS

NATS_URL="${NATS_URL:-nats://localhost:4222}"
SUBJECT="${1:-foo}"
MESSAGE="${2:-Test message at $(date)}"

echo "Publishing message to NATS"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "NATS URL: $NATS_URL"
echo "Subject:  $SUBJECT"
echo "Message:  $MESSAGE"
echo ""

# Try using NATS CLI if available
if command -v nats &> /dev/null; then
    echo "Using NATS CLI..."
    nats pub "$SUBJECT" "$MESSAGE" --server "$NATS_URL"
    echo "✓ Message published"
else
    echo "ℹ️  NATS CLI not found. To use this script, install NATS CLI:"
    echo "   https://github.com/nats-io/natscli"
    echo ""
    echo "Alternative: Use 'nats pub' command directly:"
    echo "   nats pub $SUBJECT \"$MESSAGE\""
fi
