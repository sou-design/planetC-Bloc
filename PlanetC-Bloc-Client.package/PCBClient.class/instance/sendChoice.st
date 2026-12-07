actions
sendChoice
	"The action button: send the harvesters or the protected zones"

	self canMoveHarvesters ifTrue: [
		^ self sendAction: (Dictionary new
			at: 'type' put: 'move';
			at: 'harvesterCells' put: placement copy;
			yourself) ].
	self canProtectZones ifTrue: [
		^ self sendAction: (Dictionary new
			at: 'type' put: 'protect';
			at: 'cells' put: protectedSelection asArray;
			yourself) ].
	self showError: 'You can only send your choice during your turn'