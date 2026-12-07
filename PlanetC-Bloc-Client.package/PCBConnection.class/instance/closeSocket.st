private
closeSocket
	| current |
	mutex critical: [
		current := player.
		player := nil ].
	current ifNotNil: [ [ current disconnect ] on: Error do: [ :e | "already closed" ] ]