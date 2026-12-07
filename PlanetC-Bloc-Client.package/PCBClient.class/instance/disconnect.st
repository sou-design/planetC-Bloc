connection
disconnect
	connection ifNotNil: [ :c | c stop ].
	connection := nil.
	connected := false