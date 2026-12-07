accessing
tokenFor: aName
	"One token per player name and image: the server gives the role back to the same token"

	Tokens ifNil: [ Tokens := Dictionary new ].
	^ Tokens at: aName ifAbsentPut: [ UUID new asString ]