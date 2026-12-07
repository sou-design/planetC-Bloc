actions
sendAction: aDictionary
	lastAction := { round. turn. aDictionary }.
	self lock.
	(self sendNow: aDictionary) ifFalse: [
		^ self showError: 'Connection lost. Your choice will be sent when the connection is back.' ].
	self notifyChanged