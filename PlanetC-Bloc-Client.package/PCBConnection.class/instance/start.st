connection open/close
start
	running ifTrue: [ ^ self ].
	running := true.
	readProcess := [ self runLoop ]
		forkAt: Processor userBackgroundPriority
		named: 'PlanetC player ' , name , ': read'.
	heartbeatProcess := [ self heartbeatLoop ]
		forkAt: Processor userBackgroundPriority
		named: 'PlanetC player ' , name , ': heartbeat'