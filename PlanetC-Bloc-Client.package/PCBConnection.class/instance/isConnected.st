testing
isConnected
	| current |
	current := player.
	^ current notNil and: [ current isConnected ]