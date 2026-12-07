tests
testTheActionButtonFollowsTheTurn
	self start: 'Household' turn: 'households'.
	self assert: element gameBox visibility equals: BlVisibility visible.
	self assert: element actionButton visibility equals: BlVisibility visible.
	self assert: element actionButton label equals: 'Move harvesters'.
	element actionButton click.
	self assert: element actionButton visibility equals: BlVisibility gone