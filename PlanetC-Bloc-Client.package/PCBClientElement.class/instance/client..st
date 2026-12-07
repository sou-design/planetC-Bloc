accessing
client: aClient
	client := aClient.
	client deferBlock: [ :aBlock | self inUIProcessDo: aBlock ].
	client announcer when: PCBClientChanged send: #onClientChanged: to: self.
	bannerLabel := BlTextElement new.
	self addChild: bannerLabel.
	self addChild: self buildLoginBox.
	self addChild: self buildWaitingBox.
	self addChild: self buildGameBox.
	noticeLabel := BlTextElement new.
	self addChild: noticeLabel.
	self refresh