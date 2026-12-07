handlers
handleRegistered: aDictionary
	name := (self payloadOf: aDictionary) at: 'name' ifAbsent: [ name ].
	connected := true.
	role ifNil: [
		view := #waiting.
		self show: '' ]