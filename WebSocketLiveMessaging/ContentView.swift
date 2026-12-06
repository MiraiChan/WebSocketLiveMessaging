//
//  ContentView.swift
//  WebSocketLiveMessaging
//
//  Created by Almira Khafizova on 02.12.26.
//

import SwiftUI

struct ContentView: View {
  @Environment(\.scenePhase) private var scenePhase
  @State private var client = SocketClient()
  @State private var draft = ""
  
  private let url = URL(string: "ws://localhost.8080")!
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
      }
    }
    .padding()
    .onChange(of: scenePhase) { _, phase in
      if phase == .active {
        Task {
          client.connect(to: url)
          await client.listen()
        }
      }
    }
    .task {
      client.connect(to: url)
      await client.listen()
    }
  }
}

#Preview {
  ContentView()
}
