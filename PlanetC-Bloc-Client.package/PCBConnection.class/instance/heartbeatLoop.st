private
heartbeatLoop
	[ running ] whileTrue: [
		(Delay forMilliseconds: self heartbeatMilliseconds) wait.
		self isConnected ifTrue: [
			(DateAndTime now - lastMessageAt) asMilliSeconds > self deadAfterMilliseconds
				ifTrue: [ self closeSocket ]
				ifFalse: [ self send: (Dictionary new at: 'type' put: 'ping'; yourself) ] ] ]