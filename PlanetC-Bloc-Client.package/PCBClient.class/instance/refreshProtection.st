board
refreshProtection
	"What the server says, plus the zones the Ranger is choosing"

	| choosing |
	choosing := self isRanger and: [ turn = 'ranger' ].
	cells withIndexDo: [ :cell :index |
		cell protected: ((serverProtection at: index)
			or: [ choosing and: [ protectedSelection includes: index ] ]) ]