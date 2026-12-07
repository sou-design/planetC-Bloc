private
inUIProcessDo: aBlock
	self isAttachedToSceneGraph
		ifTrue: [ self enqueueTask: (BlTaskAction new action: aBlock; yourself) ]
		ifFalse: [ aBlock value ]