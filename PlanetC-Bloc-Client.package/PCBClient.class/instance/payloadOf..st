messages
payloadOf: aDictionary
	^ aDictionary at: 'payload' ifAbsent: [ Dictionary new ]