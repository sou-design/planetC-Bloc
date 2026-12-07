board
applyHarvesters: values
	"values: for each cell, { { 'household' -> name. 'count' -> n } ... }"

	self applyCounts: (values collect: [ :entries |
		| mine theOthers |
		mine := 0.
		theOthers := 0.
		(entries ifNil: [ #() ]) do: [ :entry |
			(entry at: 'household' ifAbsent: [ '' ]) = name
				ifTrue: [ mine := mine + (entry at: 'count' ifAbsent: [ 0 ]) ]
				ifFalse: [ theOthers := theOthers + (entry at: 'count' ifAbsent: [ 0 ]) ] ].
		mine -> theOthers ])