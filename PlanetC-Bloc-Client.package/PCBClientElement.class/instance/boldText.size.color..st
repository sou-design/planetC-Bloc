private
boldText: aString size: aNumber color: aColor
	^ (aString asString asRopedText)
		fontSize: aNumber;
		bold;
		foreground: aColor;
		yourself