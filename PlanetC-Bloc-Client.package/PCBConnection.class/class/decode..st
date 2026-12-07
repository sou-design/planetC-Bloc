decoding
decode: aString
	"The game server sends strings through STONJSON toString:, so some frames are a JSON string holding JSON"

	| decoded |
	decoded := aString isString
		ifTrue: [ STONJSON fromString: aString ]
		ifFalse: [ aString ].
	decoded isString ifTrue: [ decoded := STONJSON fromString: decoded ].
	^ decoded