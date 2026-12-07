building
headers: anArray
	columnCount := anArray size max: 1.
	self layout: (BlGridLayout horizontal columnCount: columnCount; yourself).
	anArray do: [ :each | self addCell: each kind: #header highlighted: false ]