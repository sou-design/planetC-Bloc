initialization
initialize
	super initialize.
	self
		layout: (BlLinearLayout vertical cellSpacing: 10; yourself);
		background: (Color fromHexString: 'F3EFE6');
		padding: (BlInsets all: 24);
		constraintsDo: [ :c |
			c horizontal matchParent.
			c vertical matchParent ]