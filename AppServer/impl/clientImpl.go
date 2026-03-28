package impl

import "water/protocol"

var ClientMap map[int]IClient = make(map[int]IClient, 0)

type IClient interface {
	SendMessage(message *protocol.Common)
}