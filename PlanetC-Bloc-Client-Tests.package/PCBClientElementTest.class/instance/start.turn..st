helpers
start: aRole turn: aTurn
	client handle: (Dictionary newFrom: { 'type' -> 'registered'. 'payload' -> (Dictionary newFrom: { 'name' -> 'alice' }) }).
	client handle: (Dictionary newFrom: { 'type' -> 'gameStarted'. 'payload' -> (Dictionary newFrom: { 'role' -> aRole }) }).
	client handle: (Dictionary newFrom: { 'type' -> 'round'. 'round' -> 1 }).
	client handle: (Dictionary newFrom: { 'type' -> 'turn'. 'round' -> 1. 'turn' -> aTurn. 'seconds' -> 60 })