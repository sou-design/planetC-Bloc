accessing
text: aString
	text := (aString ifNil: [ '' ]) first: ((aString ifNil: [ '' ]) size min: maxSize).
	self updateText