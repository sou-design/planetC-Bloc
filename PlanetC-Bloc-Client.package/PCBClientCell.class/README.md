I am a PCBCell that mirrors one zone of the server's grid for a Bloc player.

I do not run any rule: the server owns the game. I only hold what the server last said
(biomass, protection, birds, how many harvesters of each household are here), so that
the generic PCBCellElement can draw me exactly like a cell of the local game.

Harvesters are counted, not modelled: #householdsHere and #harvestersOf: answer what
PCBCellElement needs to draw its chips.