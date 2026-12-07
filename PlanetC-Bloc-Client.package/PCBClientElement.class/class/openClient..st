instance creation
openClient: aClient
	| element space |
	element := self new
		client: aClient;
		yourself.
	space := BlSpace new.
	space title: 'PlanetC Player'.
	space extent: 1200 @ 820.
	space root addChild: element.
	space addEventHandlerOn: BlSpaceClosedEvent do: [ :anEvent | aClient close ].
	space show.
	^ element