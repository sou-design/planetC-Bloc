running
setUp
	super setUp.
	connection := PCBFakeConnection new.
	client := PCBClient new.
	client connection: connection.
	client handle: (self message: 'registered' payload: { 'name' -> 'alice' })