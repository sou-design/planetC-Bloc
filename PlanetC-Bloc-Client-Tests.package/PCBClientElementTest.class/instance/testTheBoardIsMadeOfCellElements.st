tests
testTheBoardIsMadeOfCellElements
	self assert: element cellElements size equals: 20.
	self assert: (element cellElements allSatisfy: [ :each | each class = PCBCellElement ])