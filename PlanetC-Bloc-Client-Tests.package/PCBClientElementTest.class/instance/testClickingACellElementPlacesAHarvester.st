tests
testClickingACellElementPlacesAHarvester
	| cellElement |
	self start: 'Household' turn: 'households'.
	cellElement := element cellElements at: 4.
	element clickOnCell: cellElement cell.
	self assert: (cellElement cell countOf: client me) equals: 1