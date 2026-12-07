accessing
trayText
	self canMoveHarvesters ifFalse: [ ^ '' ].
	^ 'Harvesters at home: ' , self harvestersAtHome printString , ' of ' , placement size printString