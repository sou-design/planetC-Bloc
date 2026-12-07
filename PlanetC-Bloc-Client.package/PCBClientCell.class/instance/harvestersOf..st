accessing
harvestersOf: aHousehold
	"PCBCellElement only uses the size of the answer"

	^ Array new: (counts at: aHousehold ifAbsent: [ 0 ])