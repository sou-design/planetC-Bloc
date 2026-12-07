messages
handle: aDictionary
	| selector |
	selector := self class handlers
		at: (aDictionary at: 'type' ifAbsent: [ ^ self ])
		ifAbsent: [ ^ self ].
	self perform: selector with: aDictionary.
	self notifyChanged