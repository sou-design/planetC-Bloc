board
applyCounts: someAssociations
	"For each cell: mine -> others, as the server sees them"

	someAssociations withIndexDo: [ :each :index |
		index <= serverCounts size ifTrue: [ serverCounts at: index put: each ] ].
	self refreshHarvesters