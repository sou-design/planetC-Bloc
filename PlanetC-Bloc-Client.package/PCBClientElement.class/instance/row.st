private
row
	^ BlElement new
		layout: (BlLinearLayout horizontal cellSpacing: 10; yourself);
		constraintsDo: [ :c |
			c horizontal fitContent.
			c vertical fitContent ];
		yourself