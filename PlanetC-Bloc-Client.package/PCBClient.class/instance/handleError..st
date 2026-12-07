handlers
handleError: aDictionary
	self showError: 'Error: ' , (self reasonOf: aDictionary) asString