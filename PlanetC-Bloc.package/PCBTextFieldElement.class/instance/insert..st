event handling
insert: aString
	| allowed |
	allowed := (aString ifNil: [ '' ]) select: [ :each | each isLetter or: [ each isDigit or: [ ' -_.' includes: each ] ] ].
	allowed ifEmpty: [ ^ self ].
	self text: text , allowed