helpers
startAs: aRole
	client handle: (self message: 'gameStarted' payload: { 'role' -> aRole })