private
column
	^ BlElement new
		layout: (BlLinearLayout vertical cellSpacing: 10; yourself);
		constraintsDo: [ :c |
			c horizontal matchParent.
			c vertical fitContent ];
		yourself