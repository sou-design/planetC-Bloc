I am the WebSocket link between a Bloc player and the Cormas game server (CMGameServer / PCGameServer).

I join the server as a player, like a phone does, and I reuse the generic classes of cormas-game-server:
- a CMGameClient wraps my WebSocket (the same class the server uses for each player): it sends and
  reads JSON messages;
- the message types come from CMGameBonjourAction, CMGameRegisteredOutput and CMGameStartedOutput.

I speak the same protocol as the web player (PlanetC/web/app.js):
- on open I send {"type":"bonjour","name":...,"token":...};
- every 5 seconds I send {"type":"ping"}; if nothing arrives for 15 seconds I drop the socket;
- when the socket drops I reconnect with the same name and token, so the server gives the role back.

Messages are decoded on my reading process and handed to the block given with #whenMessageDo:.
The server encodes some messages twice (a JSON string holding JSON): #decode: undoes that.

Example:
	(PCBConnection url: 'ws://localhost:8080/ws' name: 'alice' token: 'abc')
		whenMessageDo: [ :message | message traceCr ];
		start