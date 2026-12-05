//
//  server.js
//  WebSocketLiveMessaging
//
//  Created by Almira Khafizova on 05.12.26.
//

//import the WebSocketServer class from the ws package so the program can create a WebSocket server.
const { WebSocketServer } = require('ws');
//a new WebSocket server, listens on port 8080.
const wss = new WebSocketServer({ port: 8080 });

//This sets up an event listener for new client connections.
//When a client connects, the callback function runs, and socket represents that connected client.
wss.on('connection', (socket) => {
  console.log('client connected');
  
  socket.on('message', (data) => socket.send(`echo: ${data}`));
  
  //This starts a repeating timer.
  //Every 2000 milliseconds (2 seconds), the server sends the client a message like tick 173... containing the current timestamp from Date.now().
  const ticker = setInterval(() => socket.send(`tick ${Date.now()}`), 2000);
  //This listens for the moment when the client disconnects.
  socket.on('close', () => {
    //This stops the repeating timer so the server no longer keeps sending tick messages after the client is gone.
    clearInterval(ticker);
    console.log('client gone');
  });
});
