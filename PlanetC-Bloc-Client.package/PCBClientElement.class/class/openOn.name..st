instance creation
openOn: aUrlString name: aName
	| element |
	element := self openOn: aUrlString.
	element client join: aName.
	^ element