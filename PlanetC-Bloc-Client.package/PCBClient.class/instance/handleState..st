handlers
handleState: aDictionary
	"The whole picture, sent on (re)connection and after each change of phase"

	| roundNumber turnName phase sent |
	self handleGameStarted: (Dictionary new
		at: 'payload' put: (Dictionary new at: 'role' put: (aDictionary at: 'role'); yourself);
		yourself).
	self harvesterCount: (aDictionary at: 'harvesterCount' ifAbsent: [ 0 ]).
	self applyBiomass: (aDictionary at: 'biomass' ifAbsent: [ #() ]).
	self applyBirds: (aDictionary at: 'birds' ifAbsent: [ #() ]).
	self applyProtection: (aDictionary at: 'protection' ifAbsent: [ #() ]).
	self applyCounts: ((aDictionary at: 'harvesters' ifAbsent: [ #() ]) collect: [ :each |
		(each at: 'mine' ifAbsent: [ 0 ]) -> (each at: 'others' ifAbsent: [ 0 ]) ]).
	(aDictionary at: 'finalResults' ifAbsent: [ nil ]) ifNotNil: [ :final | ^ self handleGameOver: final ].
	(aDictionary at: 'roundResult' ifAbsent: [ nil ]) ifNotNil: [ :result | self handleRoundResult: result ].
	roundNumber := aDictionary at: 'round' ifAbsent: [ 0 ].
	turnName := aDictionary at: 'turn' ifAbsent: [ '' ].
	phase := aDictionary at: 'phase' ifAbsent: [ '' ].
	turnName isEmptyOrNil ifFalse: [
		sent := (self sentInRound: roundNumber turn: turnName)
			ifTrue: [ lastAction ]
			ifFalse: [ nil ].
		lastAction := nil.
		self handleRound: (self roundMessage: roundNumber).
		self handleTurn: ((self roundMessage: roundNumber)
			at: 'turn' put: turnName;
			at: 'seconds' put: (aDictionary at: 'secondsLeft' ifAbsent: [ 0 ]);
			yourself).
		lastAction := sent.
		(aDictionary at: 'submitted' ifAbsent: [ false ]) == true
			ifTrue: [ self lock ]
			ifFalse: [
				sent ifNotNil: [
					self sendNow: sent third.
					self lock ] ].
		^ self ].
	(#( 'rangerDone' 'householdsDone' ) includes: phase) ifTrue: [
		self handleRound: (self roundMessage: roundNumber).
		^ self handleTurnEnded: aDictionary ].
	phase = 'newBiomass' ifTrue: [ ^ self handleRound: (self roundMessage: roundNumber) ].
	phase = 'regenerated' ifTrue: [ ^ self handleRegenerated: (self roundMessage: roundNumber) ].
	roundNumber > 0 ifTrue: [ self handleRoundEnded: (self roundMessage: roundNumber) ]