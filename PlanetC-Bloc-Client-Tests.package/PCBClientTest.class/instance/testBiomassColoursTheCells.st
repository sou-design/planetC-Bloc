tests
testBiomassColoursTheCells
	client handle: (self message: 'biomass' with: { 'values' -> ((1 to: 20) collect: [ :i | i \\ 4 ]) }).
	self assert: (client cellNumbered: 3) biomass equals: 3.
	self assert: (client cellNumbered: 4) biomass equals: 0