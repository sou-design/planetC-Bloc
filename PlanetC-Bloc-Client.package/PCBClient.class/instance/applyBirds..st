board
applyBirds: values
	values withIndexDo: [ :entry :index |
		index <= cells size ifTrue: [
			(cells at: index)
				adultBirds: (entry at: 'adults' ifAbsent: [ 0 ])
				newbornBirds: (entry at: 'newborns' ifAbsent: [ 0 ]) ] ]