I am the state of one PlanetC player, seen from a Bloc window.

I am the Pharo port of the web player (PlanetC/web/app.js): I receive the messages of the
PlanetC game server through a PCBConnection, keep what the player must see, and send the
player's choices back ({"type":"move","harvesterCells":[...]} or {"type":"protect","cells":[...]}).

The board is made of PCBClientCell, so it is drawn by the generic PCBCellElement of PlanetC-Bloc.
Clicks come from the generic PCBCellEventListener: #clickOnCell: and #secondaryClickOnCell:.

Every change is announced with PCBClientChanged. Messages from the network are applied through
#deferBlock, which a PCBClientElement sets so that they are applied in the Bloc UI process.

Example:
	(PCBClient url: 'ws://localhost:8080/ws') join: 'alice'