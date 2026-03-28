package impl

import "lin.im/protocol"

var ClientMap map[string]IClient = make(map[string]IClient, 0)

type IClient interface {
	SendMessage(message *protocol.Common)
}
