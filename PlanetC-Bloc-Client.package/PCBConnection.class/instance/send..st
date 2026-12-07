protocol
send: aDictionary
	"Answer true if the message left. CMGameClient>>sendMessage: encodes it to JSON"

	| current |
	current := player.
	(current notNil and: [ current isConnected ]) ifFalse: [ ^ false ].
	mutex critical: [ current sendMessage: aDictionary ].
	^ current isConnected