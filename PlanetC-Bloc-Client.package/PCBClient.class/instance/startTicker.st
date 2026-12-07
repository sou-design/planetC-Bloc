private
startTicker
	"Once a second: the countdown and the messages that fade out"

	ticker ifNotNil: [ ^ self ].
	ticker := [
		[ true ] whileTrue: [
			(Delay forSeconds: 1) wait.
			self defer: [ self tick ] ] ]
		forkAt: Processor userBackgroundPriority
		named: 'PlanetC player: ticker'