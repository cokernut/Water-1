package models

type Message struct {
	SendId      string `json:"sendId,omitempty"`
	TargetId    string `json:"targetId,omitempty"`
	MessageId   string `json:"messageId,omitempty"`
	MessageType int32  `json:"messageType,omitempty"`
	Content     string `json:"content,omitempty"`
	Extend      string `json:"extend,omitempty"`
	Time        string `json:"time"`
	State		int32  `json:"state,omitempty"`
}