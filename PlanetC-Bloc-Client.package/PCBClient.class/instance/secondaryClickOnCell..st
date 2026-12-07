actions
secondaryClickOnCell: aCell
	"Right click or shift click: one of my harvesters on this cell goes back home"

	| index |
	self canMoveHarvesters ifFalse: [ ^ self ].
	index := (placement size to: 1 by: -1)
		detect: [ :i | (placement at: i) = aCell id ]
		ifNone: [ ^ self ].
	placement at: index put: nil.
	self refreshHarvesters.
	self notifyChanged