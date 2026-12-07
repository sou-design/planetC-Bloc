tests
testTheCellElementShowsTheBiomassOfTheServer
	| cellElement |
	cellElement := element cellElements at: 1.
	client handle: (Dictionary newFrom: { 'type' -> 'biomass'. 'values' -> (Array new: 20 withAll: 3) }).
	self assert: cellElement background paint color equals: (cellElement biomassColors at: 4)