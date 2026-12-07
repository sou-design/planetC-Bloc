accessing
timerText
	| seconds |
	seconds := self secondsLeft ifNil: [ ^ '' ].
	^ 'Time left: ' , (seconds // 60) printString , ':' , ((seconds \\ 60) printString padLeftTo: 2 with: $0)