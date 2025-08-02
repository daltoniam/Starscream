//
//  ConnectionStatusMonitorProtocol.swift
//

import Foundation

/// Defines an interface for starting and stopping network monitoring.
public protocol ConnectionStatusMonitorProtocol {

    /// Starts monitoring the network status.
    func start()

    /// Stops monitoring the network status.
    func stop()
}
