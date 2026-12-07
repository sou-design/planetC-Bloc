private
stopTicker
	ticker ifNotNil: [ :p | p terminate ].
	ticker := nil