handlers
handleRejected: aDictionary
	(self reasonOf: aDictionary) = 'name-taken' ifFalse: [ ^ self ].
	self leave.
	self showError: 'This name is already used by a connected player. Choose another name.'