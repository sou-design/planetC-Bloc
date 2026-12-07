accessing
countOf: aHousehold
	^ counts at: aHousehold ifAbsent: [ 0 ]