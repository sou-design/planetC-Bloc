helpers
message: aType with: someAssociations
	^ (Dictionary newFrom: someAssociations)
		at: 'type' put: aType;
		yourself