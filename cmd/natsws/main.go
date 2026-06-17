package main

import (
	"log"
	"os"

	"github.com/landru29/natsws/cmd/natsws/cmd"
)

func main() {
	if err := cmd.RootCmd.Execute(); err != nil {
		log.Printf("Error: %v\n", err)
		os.Exit(1)
	}
}
