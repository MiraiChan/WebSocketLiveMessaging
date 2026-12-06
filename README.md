# WebSocketLiveMessaging

WebSocketLiveMessaging is a demo of two-way communication between a SwiftUI iOS app and a local Node.js server over WebSocket. The app lets you send text and see incoming and outgoing messages in a single list.

## How it works

- [`ContentView.swift`](WebSocketLiveMessaging/ContentView.swift) displays the message history, a text field, and a **Send** button.
- [`SocketClient.swift`](WebSocketLiveMessaging/SocketClient.swift) uses `URLSessionWebSocketTask` to connect to the server and send and receive messages.
- [`server.js`](server.js) runs a WebSocket server on port 8080 using the `ws` package. It replies to the sender with `echo: <message>` and sends `tick <timestamp>` to each connected client every two seconds.

## Run locally

You'll need Node.js with npm, Xcode, and an iPhone simulator running iOS 27.2 or later. The minimum iOS version is set in the Xcode project.

1. From the repository root, start the server and leave it running.

   ```bash
   npm ci
   node server.js
   ```

2. Open `WebSocketLiveMessaging.xcodeproj` in Xcode. In [`ContentView.swift`](WebSocketLiveMessaging/ContentView.swift), correct the connection URL by changing `ws://localhost.8080` to `ws://localhost:8080`.
3. Run the **WebSocketLiveMessaging** scheme in an iPhone simulator. The message list should show incoming `tick` messages. Type `Hello` and tap **Send** to verify that the server replies with `echo: Hello`.
