accessing
householdsHere
	^ (counts keys select: [ :each | (counts at: each) > 0 ]) asArray