private
text: aString size: aNumber
	^ (aString asString asRopedText)
		fontSize: aNumber;
		yourself