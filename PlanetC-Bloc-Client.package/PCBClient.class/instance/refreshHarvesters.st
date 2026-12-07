board
refreshHarvesters
	"What the server says, plus the harvesters I am placing and have not sent yet"

	cells withIndexDo: [ :cell :index |
		| counts pending |
		counts := serverCounts at: index.
		pending := locked
			ifTrue: [ 0 ]
			ifFalse: [ placement count: [ :each | each = index ] ].
		cell counts: {
			me -> (counts key + pending).
			others -> counts value } ]