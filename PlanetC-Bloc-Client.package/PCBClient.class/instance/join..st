connection
join: aName
	| trimmed |
	trimmed := aName trimBoth.
	trimmed size < 3 ifTrue: [ ^ self showError: 'Your name must have at least 3 letters' ].
	name := trimmed.
	self disconnect.
	connection := (PCBConnection url: url name: name token: (self class tokenFor: name))
		whenMessageDo: [ :message | self defer: [ self receive: message ] ];
		whenStatusChangedDo: [ :status | self defer: [ self connectionStatus: status ] ];
		yourself.
	view := #connecting.
	self show: 'Connecting to ' , url , '...'.
	connection start.
	self startTicker.
	self notifyChanged