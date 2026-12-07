handlers
handleShowBirds: aDictionary
	birdsVisible := (aDictionary at: 'show' ifAbsent: [ false ]) == true