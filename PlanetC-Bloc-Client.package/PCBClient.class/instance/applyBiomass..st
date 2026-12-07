board
applyBiomass: values
	values withIndexDo: [ :value :index |
		index <= cells size ifTrue: [ (cells at: index) level: value ] ]