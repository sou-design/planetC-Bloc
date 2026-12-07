accessing
deferBlock: aBlock
	"aBlock: [ :anActionBlock | ... ] runs anActionBlock in the UI process"

	deferBlock := aBlock