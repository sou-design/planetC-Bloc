messages
receive: aDictionary
	"A message from the server, in the UI process"

	[ self handle: aDictionary ]
		on: Error
		do: [ :e | ('[PlanetC player] cannot handle ' , aDictionary printString , ': ' , e messageText asString) traceCr ]