board
applyProtection: values
	values withIndexDo: [ :value :index |
		index <= serverProtection size ifTrue: [ serverProtection at: index put: value == true ] ].
	self refreshProtection