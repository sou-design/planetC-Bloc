private
readMessages
	"CMGameClient>>readMessage blocks until a frame arrives and answers it parsed (nil if it is not JSON)"

	| current |
	[ running and: [ (current := player) notNil and: [ current isConnected ] ] ] whileTrue: [
		[ self received: current readMessage ]
			on: ConnectionTimedOut
			do: [ :e | "No frame for a while: the heartbeat decides if the link is dead" ] ]