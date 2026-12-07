messages
reasonOf: aDictionary
	^ (self payloadOf: aDictionary) at: 'reason' ifAbsent: [ aDictionary at: 'reason' ifAbsent: [ 'unknown' ] ]