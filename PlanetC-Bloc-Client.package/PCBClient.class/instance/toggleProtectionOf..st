actions
toggleProtectionOf: aCell
	(protectedSelection includes: aCell id)
		ifTrue: [ protectedSelection remove: aCell id ]
		ifFalse: [
			protectedSelection size >= self class maxProtectedZones ifTrue: [
				^ self showError: 'You can only protect ' , self class maxProtectedZones printString , ' zones' ].
			protectedSelection add: aCell id ].
	self refreshProtection.
	self notifyChanged