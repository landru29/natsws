package cmd

import (
	"github.com/spf13/cobra"
)

var RootCmd = &cobra.Command{
	Use:   "natsws",
	Short: "NATS to WebSocket bridge server",
	Long: `A server that bridges NATS messages to WebSocket clients.
It subscribes to NATS subjects (foo, bar) and broadcasts messages to connected WebSocket clients.`,
}

func init() {
	RootCmd.AddCommand(serveCmd)
	RootCmd.AddCommand(publishCmd)
}
