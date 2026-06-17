package cmd

import (
	"fmt"
	"log"
	"os"

	"github.com/nats-io/nats.go"
	"github.com/spf13/cobra"
)

var publishCmd = &cobra.Command{
	Use:   "publish <subject> <message>",
	Short: "Publish a message to a NATS subject",
	Long: `Publish a message to a NATS subject.

Example:
  natsws publish foo "Hello foo"
  natsws publish bar "Hello bar"`,
	Args: cobra.ExactArgs(2),
	RunE: func(cmd *cobra.Command, args []string) error {
		subject := args[0]
		message := args[1]

		// Connect to NATS
		nc, err := nats.Connect(natsURL)
		if err != nil {
			return fmt.Errorf("failed to connect to NATS: %w", err)
		}
		defer nc.Close()

		// Publish the message
		if err := nc.Publish(subject, []byte(message)); err != nil {
			return fmt.Errorf("failed to publish message: %w", err)
		}

		log.Printf("Message published to subject '%s': %s", subject, message)
		return nil
	},
}

func init() {
	publishCmd.Flags().StringVar(&natsURL, "nats-url", os.Getenv("NATS_URI"), "NATS server URL")
}
