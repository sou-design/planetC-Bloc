event handling
isEnterKey: aKey
	^ #( #enter #return #keypadEnter ) anySatisfy: [ :each |
		(KeyboardKey respondsTo: each) and: [ aKey = (KeyboardKey perform: each) ] ]