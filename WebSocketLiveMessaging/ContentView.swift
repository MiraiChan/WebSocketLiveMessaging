//
//  ContentView.swift
//  WebSocketLiveMessaging
//
//  Created by Almira Khafizova on 02.12.26.
//

import SwiftUI

struct ContentView: View {
  @State private var client = SocketClient()
  @State private var draft = ""
  
  private let url = URL(string: "wss://echo.websocket.org")!
  var body: some View {
    VStack {
      List(client.messages, id: \.self) {
        Text($0).monospaced()
      }
      HStack {
        TextField("Messages", text: $draft)
          .textFieldStyle(.roundedBorder)
        Button("Send") {
          Task { await
            client.send(draft);
            draft = "" }
        }
        .buttonStyle(.borderedProminent)
        Button("Receive") {
          Task { await client.receiveOnce() }
        }
        .buttonStyle(.bordered)
      }
    }
    .padding()
    .task {
      client.connect(to: url)
    }
  }
}

#Preview {
  ContentView()
}

