results
refreshResults
	resultBox removeChildren.
	client finalResults ifNotNil: [ :final |
		^ self addResults: final title: 'Final results' withMembers: true ].
	client roundResult ifNotNil: [ :result | self addRoundResult: result ].
	client charts ifNotNil: [ :results | self addResults: results title: 'Results so far' withMembers: false ]