connection open/close
stop
	"Stop for good: no reconnection"

	running := false.
	self closeSocket.
	{ readProcess. heartbeatProcess } do: [ :each |
		(each notNil and: [ each ~~ Processor activeProcess ]) ifTrue: [ each terminate ] ].
	readProcess := nil.
	heartbeatProcess := nil