testing
showsBirds
	"Households see the birds only when the game master shows them"

	^ self isHousehold not or: [ birdsVisible ]