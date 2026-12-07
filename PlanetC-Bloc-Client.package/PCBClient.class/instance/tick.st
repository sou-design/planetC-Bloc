private
tick
	| changed |
	changed := turnEndsAt notNil.
	(self isPlaying and: [ notice notEmpty and: [ noticeAt notNil and: [ (DateAndTime now - noticeAt) asSeconds >= 4 ] ] ])
		ifTrue: [
			notice := ''.
			changed := true ].
	changed ifTrue: [ self notifyChanged ]