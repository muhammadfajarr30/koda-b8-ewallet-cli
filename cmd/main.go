package main

import (
	"context"
	"fmt"
	"koda-b8-ewallet-cli/config"
	"log"
)

func main() {

	conn, err := config.Conn()

	if err != nil {
		log.Fatal(err)
	}
	defer conn.Close(context.Background())
	fmt.Println("berhasil connect")
}
