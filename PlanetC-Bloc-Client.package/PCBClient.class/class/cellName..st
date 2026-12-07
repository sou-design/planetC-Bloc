accessing
cellName: anId
	"1 -> 'A1', 6 -> 'A2', 7 -> 'B2'"

	^ ('ABCDE' at: anId - 1 \\ self columns + 1) asString , (anId - 1 // self columns + 1) printString