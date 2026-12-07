helpers
message: aType payload: someAssociations
	^ Dictionary new
		at: 'type' put: aType;
		at: 'payload' put: (Dictionary newFrom: someAssociations);
		yourself