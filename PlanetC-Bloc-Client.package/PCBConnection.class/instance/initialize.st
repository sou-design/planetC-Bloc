initialization
initialize
	super initialize.
	mutex := Mutex new.
	running := false.
	attempts := 0.
	lastMessageAt := DateAndTime now.
	onMessage := [ :aDictionary | ].
	onStatus := [ :aSymbol | ]