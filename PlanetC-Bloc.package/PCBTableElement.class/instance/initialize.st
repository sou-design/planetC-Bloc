initialization
initialize
	super initialize.
	columnCount := 1.
	columnWidth := 110.
	self
		background: Color transparent;
		border: (BlBorder paint: (Color fromHexString: 'D8D0BF') width: 1);
		geometry: (BlRoundedRectangleGeometry cornerRadius: 8);
		padding: (BlInsets all: 8);
		margin: (BlInsets top: 8 bottom: 8);
		constraintsDo: [ :c |
			c horizontal fitContent.
			c vertical fitContent ]