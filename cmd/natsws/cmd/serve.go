package cmd

import (
	"fmt"
	"os"

	"github.com/landru29/natsws/internal/app"
	"github.com/spf13/cobra"
)

var (
	natsURL string
)

var serveCmd = &cobra.Command{
	Use:   "serve",
	Short: "Start the NATS to WebSocket server",
	RunE: func(cmd *cobra.Command, args []string) error {
		application := app.NewApp(natsURL, "0.0.0.0:8000", "./static")
		if err := application.Start(); err != nil {
			return fmt.Errorf("failed to start server: %w", err)
		}
		return nil
	},
}

func init() {
	serveCmd.Flags().StringVar(&natsURL, "nats-url", os.Getenv("NATS_URI"), "NATS server URL")
}
