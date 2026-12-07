updating
level: aNumber
	"Biomass level sent by the server, rounded and kept between 0 and 3"

	| level |
	level := ((aNumber ifNil: [ 0 ]) rounded max: 0) min: 3.
	biomass = level ifTrue: [ ^ self ].
	self biomass: level