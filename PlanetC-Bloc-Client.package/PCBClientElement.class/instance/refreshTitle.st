updating
refreshTitle
	self isAttachedToSceneGraph ifFalse: [ ^ self ].
	self space title: (client isPlaying
		ifTrue: [ 'PlanetC - ' , client roleText ]
		ifFalse: [ 'PlanetC Player' ])