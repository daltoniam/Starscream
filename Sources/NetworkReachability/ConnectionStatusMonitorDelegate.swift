//
//  ConnectionStatusMonitorDelegate.swift
//

import Foundation
import Network

/// Receives updates about network connection status changes.
public protocol ConnectionStatusMonitorDelegate: AnyObject {

    /// Called when the connection status changes.
    /// - Parameter connectionChanged: The new connection status.
    func connectionChanged(_ connectionChanged: ConnectionStatus)

    /// Called with the current connection status.
    /// - Parameter currentStatus: The current path status.
    func currentStatus(_ currentStatus: NWPath.Status)
}
