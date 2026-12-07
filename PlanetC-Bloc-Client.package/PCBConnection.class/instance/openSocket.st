private
openSocket
	"A CMGameClient, the cormas-game-server class for one player, on my side of the WebSocket"

	| newPlayer |
	newPlayer := (CMGameClient fromWebSocket: (ZnWebSocket to: url))
		name: name;
		yourself.
	mutex critical: [ player := newPlayer ].
	lastMessageAt := DateAndTime now.
	self send: self bonjourMessage.
	onStatus value: #connected