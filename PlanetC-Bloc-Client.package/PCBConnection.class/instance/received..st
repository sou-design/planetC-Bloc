private
received: aParsedMessage
	"Some server messages are a JSON string holding JSON: decode the string once more"

	| message |
	lastMessageAt := DateAndTime now.
	aParsedMessage ifNil: [ ^ self ].
	message := [ self class decode: aParsedMessage ]
		on: Error
		do: [ :e |
			self log: 'Bad JSON from the server: ' , aParsedMessage printString.
			nil ].
	message isDictionary ifFalse: [ ^ self ].
	onMessage value: message