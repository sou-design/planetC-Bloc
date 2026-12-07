building
addLine
	columnCount timesRepeat: [
		self addChild: (BlElement new
			background: (Color fromHexString: 'D8D0BF');
			margin: (BlInsets top: 4 bottom: 4);
			constraintsDo: [ :c |
				c horizontal exact: columnWidth.
				c vertical exact: 1 ];
			yourself) ]