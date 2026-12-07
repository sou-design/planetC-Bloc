updating
protected: aBoolean
	protected = aBoolean ifTrue: [ ^ self ].
	aBoolean
		ifTrue: [ self protect ]
		ifFalse: [ self unprotect ]