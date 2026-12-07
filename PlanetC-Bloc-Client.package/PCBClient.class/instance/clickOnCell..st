actions
clickOnCell: aCell
	"Sent by PCBCellEventListener (through PCBClientElement)"

	self canMoveHarvesters ifTrue: [ ^ self placeHarvesterOn: aCell ].
	self canProtectZones ifTrue: [ ^ self toggleProtectionOf: aCell ]