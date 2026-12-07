building
addRow: anArray kind: aKind highlighted: aBoolean
	1 to: columnCount do: [ :i |
		self
			addCell: (anArray at: i ifAbsent: [ '' ])
			kind: aKind
			highlighted: aBoolean ]