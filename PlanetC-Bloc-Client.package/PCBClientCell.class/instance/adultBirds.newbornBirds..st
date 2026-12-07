updating
adultBirds: adults newbornBirds: newborns
	(adultBirds = adults and: [ newbornBirds = newborns ]) ifTrue: [ ^ self ].
	adultBirds := adults.
	newbornBirds := newborns.
	self notifyChanged