running
setUp
	super setUp.
	client := PCBClient new.
	client connection: PCBFakeConnection new.
	element := PCBClientElement new
		client: client;
		yourself