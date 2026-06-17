.PHONY: help build run dev test clean frontend-build frontend-dev

help:
	@echo "NATS WebSocket Bridge - Makefile"
	@echo ""
	@echo "Targets:"
	@echo "  make frontend-deps    - Installer les dépendances frontend"
	@echo "  make frontend-build   - Builder l'application React"
	@echo "  make frontend-dev     - Démarrer le serveur Vite en développement"
	@echo "  make go-build         - Compiler le serveur Go"
	@echo "  make go-run           - Exécuter le serveur Go"
	@echo "  make nats-start       - Démarrer un serveur NATS avec Docker"
	@echo "  make dev              - Mode développement (builder frontend et lancer le serveur)"
	@echo "  make clean            - Nettoyer les fichiers générés"

frontend-deps:
	cd frontend && npm install

frontend-build: frontend-deps
	cd frontend && npm run build

frontend-dev:
	cd frontend && npm run dev

go-build:
	go build -o bin/natsws ./cmd/natsws/main.go

go-run: frontend-build
	go run ./cmd/natsws/main.go serve

go-run-dev:
	go run ./cmd/natsws/main.go serve --static ./static

nats-start:
	docker run -d --name nats-server -p 4222:4222 -p 8222:8222 nats:latest

nats-stop:
	docker stop nats-server && docker rm nats-server

dev: frontend-build
	go run ./cmd/natsws/main.go serve

clean:
	rm -rf static/
	rm -rf frontend/node_modules
	rm -rf bin/
	rm -f go.sum
