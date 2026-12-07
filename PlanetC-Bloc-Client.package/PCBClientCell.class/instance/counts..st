updating
counts: someAssociations
	"someAssociations: { household -> count. ... } in the order the chips are drawn"

	| newCounts |
	newCounts := OrderedDictionary new.
	someAssociations do: [ :each |
		each value > 0 ifTrue: [ newCounts at: each key put: each value ] ].
	newCounts = counts ifTrue: [ ^ self ].
	counts := newCounts.
	self notifyChanged