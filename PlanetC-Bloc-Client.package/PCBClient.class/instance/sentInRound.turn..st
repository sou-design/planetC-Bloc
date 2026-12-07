turns
sentInRound: aRound turn: aTurn
	^ lastAction notNil and: [ lastAction first = aRound and: [ lastAction second = aTurn ] ]