package nats

import (
	"context"
	"encoding/json"
	"fmt"
	"log"
	"time"

	"github.com/landru29/natsws/internal/server"
	natsclient "github.com/nats-io/nats.go"
)

type Subscriber struct {
	nc  *natsclient.Conn
	hub *server.Hub
}

type Message struct {
	Subject   string `json:"subject"`
	Data      string `json:"data"`
	Timestamp int64  `json:"timestamp"`
}

func NewSubscriber(nc *natsclient.Conn, hub *server.Hub) *Subscriber {
	return &Subscriber{
		nc:  nc,
		hub: hub,
	}
}

func (s *Subscriber) Subscribe(ctx context.Context) error {
	subjects := []string{"foo", "bar"}

	for _, subject := range subjects {
		_, err := s.nc.Subscribe(subject, func(msg *natsclient.Msg) {
			s.handleMessage(subject, msg)
		})
		if err != nil {
			return fmt.Errorf("failed to subscribe to %s: %w", subject, err)
		}
	}

	return nil
}

func (s *Subscriber) handleMessage(subject string, msg *natsclient.Msg) {
	log.Printf("Received NATS message on %s: %s", subject, string(msg.Data))

	// Create a JSON message to send to WebSocket clients
	wsMessage := Message{
		Subject:   subject,
		Data:      string(msg.Data),
		Timestamp: time.Now().Unix(),
	}

	jsonData, err := json.Marshal(wsMessage)
	if err != nil {
		log.Printf("Error marshaling message: %v", err)
		return
	}

	// Broadcast to all connected WebSocket clients
	s.hub.Broadcast(jsonData)
}
