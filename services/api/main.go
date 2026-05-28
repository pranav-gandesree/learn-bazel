package main

import (
	"github.com/rs/zerolog/log"
	"github.com/pranav-gandesree/learn-bazel/libs/greeter"
)

func main() {
	msg := greeter.Hello("Bazel")
	log.Info().Msg(msg)
}
