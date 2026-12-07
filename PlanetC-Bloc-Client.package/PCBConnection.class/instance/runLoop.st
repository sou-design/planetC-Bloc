private
runLoop
	[ running ] whileTrue: [
		[ self openSocket.
		attempts := 0.
		self readMessages ]
			on: Error
			do: [ :e | self log: 'Connection error: ' , e messageText asString ].
		self closeSocket.
		running ifTrue: [
			onStatus value: #disconnected.
			(Delay forMilliseconds: self reconnectDelay) wait.
			attempts := attempts + 1 ] ]