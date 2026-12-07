actions
openPlayer
	| name element |
	game server isRunning ifFalse: [
		^ self inform: 'Connect the server in the "Game server" tab first' ].
	name := nameInput text asString trimBoth.
	name size < 3 ifTrue: [ ^ self inform: 'The name must have at least 3 letters' ].
	(players anySatisfy: [ :each | each client name = name ]) ifTrue: [
		^ self inform: 'A Bloc window is already open for ' , name ].
	element := PCBClientElement openOn: self serverUrl name: name.
	element client announcer
		when: PCBClientChanged
		do: [ :anAnnouncement | self deferRefresh ]
		for: self.
	players add: element.
	nameInput text: ''.
	self refresh