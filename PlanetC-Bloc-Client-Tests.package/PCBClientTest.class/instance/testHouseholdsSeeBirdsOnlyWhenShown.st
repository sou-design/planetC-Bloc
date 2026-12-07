tests
testHouseholdsSeeBirdsOnlyWhenShown
	self startAs: 'Household'.
	self deny: client showsBirds.
	client handle: (self message: 'showBirds' with: { 'show' -> true }).
	self assert: client showsBirds