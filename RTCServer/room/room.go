package room

import (
	"lin.rtc/pkg/sfu"
	"lin.rtc/ws"
)

type Room struct {
	Id      string
	Clients []ws.Client
	Session *sfu.Session
}
