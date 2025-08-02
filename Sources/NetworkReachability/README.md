# NetworkReachability

A comprehensive network monitoring system for iOS applications that provides real-time network connectivity status and interface type detection.

## Overview

The NetworkReachability module provides a robust solution for monitoring network connectivity changes in iOS applications. It uses Apple's Network framework to detect network status changes, interface type switches, and provides delegate-based notifications for network events.

## Features

- **Real-time network monitoring** using `NWPathMonitor`
- **Interface type detection** (Wi-Fi, Cellular, Ethernet, etc.)
- **Delegate-based notifications** for network events
- **Automatic reconnection suggestions** when network conditions improve
- **Thread-safe operations** with proper queue management
- **Memory-efficient** with weak delegate references

## Architecture

The module consists of several components working together:

```
NetworkReachability (Main Coordinator)
├── ConnectionStatusMonitor (Network Monitoring)
├── ConnectionStatusMonitorProtocol (Interface)
├── ConnectionStatusMonitorDelegate (Notifications)
├── ConnectionStatus (Data Model)
├── NetworkAvailability (Status Enum)
└── ReconnectSocketState (Reconnection State)
```

## Components

### NetworkReachability

The main coordinator class that manages network monitoring and provides a unified interface for network status updates.

**Key Features:**
- Singleton pattern for global access
- Delegate-based notifications
- Automatic status change detection
- Interface type tracking

```swift
// Get the shared instance
let reachability = NetworkReachability.shared

// Set delegate to receive updates
reachability.delegate = self
```

### ConnectionStatusMonitor

A concrete implementation that monitors network path changes using `NWPathMonitor`.

**Key Features:**
- Monitors multiple interface types
- Provides real-time status updates
- Thread-safe operations
- Automatic path change detection

### ConnectionStatusMonitorProtocol

Defines the interface for network monitoring operations.

```swift
public protocol ConnectionStatusMonitorProtocol {
    func start()
    func stop()
}
```

### ConnectionStatusMonitorDelegate

Receives network status change notifications.

```swift
public protocol ConnectionStatusMonitorDelegate: AnyObject {
    func connectionChanged(_ connectionChanged: ConnectionStatus)
    func currentStatus(_ currentStatus: NWPath.Status)
}
```

### Data Models

#### ConnectionStatus

Represents the current network connection state:

```swift
public struct ConnectionStatus {
    public let status: NWPath.Status
    public let usesInterfaceType: NWInterface.InterfaceType?
}
```

#### NetworkAvailability

Describes network availability state:

```swift
public enum NetworkAvailability {
    case available
    case unavailable
}
```

#### ReconnectSocketState

Indicates when reconnection should be attempted:

```swift
public enum ReconnectSocketState {
    case reconnect
}
```

## Usage

### Basic Setup

1. **Get the shared instance:**
```swift
let reachability = NetworkReachability.shared
```

2. **Implement the delegate:**
```swift
class MyClass: NetworkReachabilityDelegate {
    func networkReachability(_ reachability: NetworkReachability, didChangeSocketState state: ReconnectSocketState) {
        switch state {
        case .reconnect:
            // Handle reconnection suggestion
            reconnectWebSocket()
        }
    }
    
    func networkReachability(_ reachability: NetworkReachability, didChangeAvailability availability: NetworkAvailability) {
        switch availability {
        case .available:
            // Network is available
            enableNetworkFeatures()
        case .unavailable:
            // Network is unavailable
            disableNetworkFeatures()
        }
    }
}
```

3. **Set the delegate:**
```swift
reachability.delegate = self
```

### Integration with WebSocket

The NetworkReachability module is designed to work seamlessly with WebSocket connections:

```swift
class WebSocketManager: NetworkReachabilityDelegate {
    private let reachability = NetworkReachability.shared
    private var webSocket: WebSocket?
    
    init() {
        reachability.delegate = self
    }
    
    func networkReachability(_ reachability: NetworkReachability, didChangeSocketState state: ReconnectSocketState) {
        switch state {
        case .reconnect:
            // Automatically reconnect when network improves
            reconnectWebSocket()
        }
    }
    
    func networkReachability(_ reachability: NetworkReachability, didChangeAvailability availability: NetworkAvailability) {
        let isAvailable = availability == .available
        // Update UI or connection state based on availability
        updateConnectionState(isAvailable)
    }
}
```

## Supported Interface Types

The module monitors the following network interface types:

- **Wi-Fi** (`.wifi`)
- **Cellular** (`.cellular`)
- **Wired Ethernet** (`.wiredEthernet`)
- **Loopback** (`.loopback`)
- **Other** (`.other`)

## Thread Safety

All network monitoring operations are performed on a dedicated dispatch queue (`com.starscream.networkMonitor`) to ensure thread safety. Delegate callbacks are dispatched to the main queue for UI updates.

## Memory Management

The module uses weak delegate references to prevent retain cycles and ensure proper memory management. Always set the delegate to `nil` when the observing object is deallocated.

## Requirements

- iOS 12.0+
- macOS 10.14+
- watchOS 5.0+
- tvOS 12.0+

## Dependencies

- Foundation
- Network (iOS 12.0+)
- SystemConfiguration

## Example

See the `NativeEngine` class in the Engine module for a complete example of how to integrate NetworkReachability with WebSocket connections.

## License

This module is part of the Starscream WebSocket library and is licensed under the Apache License, Version 2.0. 
