initialization
initializePresenters
	nameInput := self newTextInput
		placeholder: 'Player name (3 letters or more)';
		yourself.
	openButton := self newButton
		label: 'Open a Bloc player';
		icon: (self iconNamed: #add);
		action: [ self openPlayer ];
		yourself.
	playersTable := self newTable
		addColumn: (SpStringTableColumn title: 'Player' evaluated: [ :element | element client name asString ]);
		addColumn: (SpStringTableColumn title: 'Role on the server' evaluated: [ :element | self serverRoleOf: element ]);
		addColumn: (SpStringTableColumn title: 'Window' evaluated: [ :element | self statusOf: element ]);
		yourself.
	closeButton := self newButton
		label: 'Close selected';
		icon: (self iconNamed: #delete);
		action: [ playersTable selectedItem ifNotNil: [ :element | self closePlayer: element ] ];
		yourself.
	closeAllButton := self newButton
		label: 'Close all';
		action: [ self closeAllPlayers ];
		yourself.
	refreshButton := self newButton
		help: 'Refresh';
		icon: (self iconNamed: #refresh);
		action: [ self refresh ];
		yourself.
	statusLabel := self newLabel.
	self refresh