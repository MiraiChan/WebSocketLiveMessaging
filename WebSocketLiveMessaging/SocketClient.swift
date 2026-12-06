//
//  SocketClient.swift
//  WebSocketLiveMessaging
//
//  Created by Almira Khafizova on 02.12.26.
//

import Foundation
@MainActor
@Observable

final class SocketClient {
  private var task: URLSessionWebSocketTask?
  var messages: [String] = []
  
  func connect(to url: URL) {
    task?.cancel(with: .goingAway, reason: nil)
    task = URLSession.shared.webSocketTask(with: url)
    task?.resume()
  }
  
  func send(_ text: String) async {
    try? await task?.send(.string(text))
    messages.append("->\(text)")
  }
  
  func receiveOnce() async {
    guard let message = try? await task?.receive() else { return }
    
    switch message {
    case .data(let data):
      messages.append("<- \(data.count) bytes")
    case .string(let text):
      messages.append("<- \(text)")
    @unknown default:
      break
    }
  }
  
  func listen() async {
    guard let task else { return }
    
    do {
      while true {
        let message = try await task.receive()
        if case .string(let text) = message {
          messages.append("<- \(text)")
        }
      }
    }
    catch {
      messages.append("disconnected - \(error.localizedDescription)")
    }
  }
}
