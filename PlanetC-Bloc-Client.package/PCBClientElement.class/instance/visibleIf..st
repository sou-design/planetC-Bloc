private
visibleIf: aBoolean
	^ aBoolean
		ifTrue: [ BlVisibility visible ]
		ifFalse: [ BlVisibility gone ]