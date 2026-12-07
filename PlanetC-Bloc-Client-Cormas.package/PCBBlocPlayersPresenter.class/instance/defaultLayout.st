layout
defaultLayout
	^ SpBoxLayout newTopToBottom
		borderWidth: 5;
		spacing: 10;
		add: (SpBoxLayout newLeftToRight
			spacing: 4;
			add: nameInput;
			add: openButton expand: false;
			yourself) expand: false;
		add: statusLabel expand: false;
		add: playersTable;
		add: (SpBoxLayout newLeftToRight
			spacing: 2;
			add: closeButton;
			add: closeAllButton;
			add: refreshButton width: 40;
			yourself) expand: false;
		yourself