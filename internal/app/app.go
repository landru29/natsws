package app

import (
	"context"
	"fmt"
	"log"
	"net/http"
	"sync"

	"github.com/landru29/natsws/internal/nats"
	"github.com/landru29/natsws/internal/server"
	natsclient "github.com/nats-io/nats.go"
)

type App struct {
	natsURL    string
	listenAddr string
	staticDir  string
	nc         *natsclient.Conn
	wsHub      *server.Hub
	mu         sync.Mutex
}

func NewApp(natsURL, listenAddr, staticDir string) *App {
	return &App{
		natsURL:    natsURL,
		listenAddr: listenAddr,
		staticDir:  staticDir,
		wsHub:      server.NewHub(),
	}
}

func (a *App) Start() error {
	// Connect to NATS
	nc, err := natsclient.Connect(a.natsURL)
	if err != nil {
		return fmt.Errorf("failed to connect to NATS: %w", err)
	}
	a.nc = nc
	log.Printf("Connected to NATS at %s", a.natsURL)

	// Start WebSocket hub
	go a.wsHub.Run()

	// Subscribe to NATS subjects
	subscriber := nats.NewSubscriber(nc, a.wsHub)
	if err := subscriber.Subscribe(context.Background()); err != nil {
		return fmt.Errorf("failed to subscribe to NATS: %w", err)
	}
	log.Println("Subscribed to NATS subjects: foo, bar")

	// Setup HTTP routes
	http.HandleFunc("/ws", func(w http.ResponseWriter, r *http.Request) {
		server.ServeWS(a.wsHub, w, r)
	})

	// Serve static files
	fs := http.FileServer(http.Dir(a.staticDir))
	http.Handle("/", fs)

	log.Printf("Starting HTTP server on http://%s", a.listenAddr)
	if err := http.ListenAndServe(a.listenAddr, nil); err != nil {
		return fmt.Errorf("HTTP server error: %w", err)
	}

	return nil
}
