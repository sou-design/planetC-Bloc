tests
testDecodeDoubleEncodedMessages
	self assert: ((PCBConnection decode: '"{\"type\": \"pong\"}"') at: 'type') equals: 'pong'.
	self assert: ((PCBConnection decode: '{"type": "round", "round": 2}') at: 'round') equals: 2