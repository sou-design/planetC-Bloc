I am the Bloc window of one PlanetC player: the replacement of the web player (index.html + app.js).

I am built from the generic components of PlanetC-Bloc:
- PCBCellElement draws each zone (biomass colour, protection border, harvester chips, birds);
- PCBCellEventListener turns clicks into #clickOnCell: / #secondaryClickOnCell:, which I pass to my PCBClient;
- PCBButtonElement for Join, Move harvesters / Protect zones;
- PCBTextFieldElement for the name and PCBTableElement for the results.

Open a player window on a running PlanetC game server:
	PCBClientElement openOn: 'ws://localhost:8080/ws'.
	PCBClientElement openOn: 'ws://192.168.1.20:8080/ws' name: 'alice'.