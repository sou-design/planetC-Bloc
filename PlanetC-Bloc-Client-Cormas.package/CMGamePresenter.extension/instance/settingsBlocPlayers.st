*PlanetC-Bloc-Client-Cormas
settingsBlocPlayers
	<fancyNotebookPageOrder: 11>

	^ SpNotebookPage
		title: 'Bloc players'
		icon: CMIcons playIcon
		provider: [
			| page |
			page := self instantiate: PCBBlocPlayersPresenter on: self game.
			whenWindowIsClosedHooks add: [ page closeAllPlayers ].
			page ]