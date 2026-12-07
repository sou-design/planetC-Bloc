actions
placeHarvesterOn: aCell
	| index |
	index := placement indexOf: nil.
	index = 0 ifTrue: [ ^ self showError: 'All your harvesters are placed. Right-click a cell to take one back.' ].
	placement at: index put: aCell id.
	self refreshHarvesters.
	self notifyChanged