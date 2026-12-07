turns
defaultInstructions
	self isHousehold ifTrue: [
		turn = 'ranger' ifTrue: [ ^ 'Waiting for the Ranger to protect zones...' ].
		turn = 'households' ifFalse: [ ^ 'Waiting for the game master to start the next turn...' ].
		locked ifTrue: [ ^ 'Waiting for the round to resolve...' ].
		^ 'Click a cell to send a harvester there, right-click (or shift-click) to take one back, then send.' ].
	self isRanger ifTrue: [
		turn = 'households' ifTrue: [ ^ 'Waiting for Households to move their harvesters...' ].
		turn = 'ranger' ifFalse: [ ^ 'Waiting for the game master to start the next turn...' ].
		locked ifTrue: [ ^ 'Waiting for Households to take their turn...' ].
		^ 'Click up to ' , self class maxProtectedZones printString , ' cells to protect, then send.' ].
	role = 'GameMaster' ifTrue: [
		^ 'This name has the GameMaster role. In Cormas, give it the Household or Ranger role, then join again.' ].
	^ 'You have no role in this game. Ask the game master to give you a role in Cormas, then join again.'