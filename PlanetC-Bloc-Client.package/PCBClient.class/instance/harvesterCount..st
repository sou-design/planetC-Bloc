board
harvesterCount: aNumber
	(aNumber isNil or: [ aNumber = 0 or: [ aNumber = placement size ] ]) ifTrue: [ ^ self ].
	placement := Array new: aNumber.
	self refreshHarvesters