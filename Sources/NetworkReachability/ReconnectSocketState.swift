//
//  ReconnectSocketState.swift
// 

import Foundation

/// Describes the current network availability state for socket connection.
///
/// This enumeration is used to notify about changes in network connectivity status
/// and manage socket reconnection logic in the application.
///
public enum ReconnectSocketState {
    /// The network connection is restored.
    ///
    /// This state indicates the device has regained network connectivity
    /// (through Wi-Fi, cellular data, etc.) and socket reconnection should be attempted.
    case reconnect
}
