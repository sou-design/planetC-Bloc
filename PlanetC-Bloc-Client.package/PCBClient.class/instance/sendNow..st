connection
sendNow: aDictionary
	connection ifNil: [ ^ false ].
	^ connection send: aDictionary