actions
closePlayer: anElement
	anElement client announcer unsubscribe: self.
	anElement client close.
	anElement isAttachedToSceneGraph ifTrue: [ anElement space close ].
	players remove: anElement ifAbsent: [ ].
	self refresh