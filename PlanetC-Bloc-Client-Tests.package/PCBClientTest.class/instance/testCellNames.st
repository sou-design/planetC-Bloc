tests
testCellNames
	self assert: (PCBClient cellName: 1) equals: 'A1'.
	self assert: (PCBClient cellName: 7) equals: 'B2'.
	self assert: (PCBClient cellName: 20) equals: 'E4'