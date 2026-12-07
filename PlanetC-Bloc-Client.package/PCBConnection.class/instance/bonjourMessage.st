private
bonjourMessage
	^ Dictionary new
		at: 'type' put: CMGameBonjourAction type;
		at: 'name' put: name;
		at: 'token' put: token;
		yourself