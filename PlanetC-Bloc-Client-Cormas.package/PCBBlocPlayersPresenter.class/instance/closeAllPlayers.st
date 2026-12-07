actions
closeAllPlayers
	players copy do: [ :each | self closePlayer: each ]