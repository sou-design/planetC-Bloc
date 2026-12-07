building
buildChart
	| x plt p |
	x := 0.0 to: 2 count: 100.
	plt := RSCompositeChart new.
	p := RSLinePlot new x: x y: (x raisedTo: 2).
	plt add: p.
	p := RSLinePlot new x: x y: (x raisedTo: 3).
	plt add: p.
	p := RSLinePlot new x: x y: (x raisedTo: 4).
	plt add: p.
	plt xlabel: 'X Axis'.
	plt ylabel: 'Y Axis'.
	plt title: 'Hello World'.
	plt container: RSCanvas new.
	plt container useBlocHost.
	plt build.
	^ plt container host canvasElement