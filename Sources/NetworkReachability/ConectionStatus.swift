//
//  ConnectionStatus.swift
//

import Foundation
import Network

/// Represents the current network connection status.
public struct ConnectionStatus {

    /// The overall connection status.
    public let status: NWPath.Status

    /// The active network interface type, if any.
    public let usesInterfaceType: NWInterface.InterfaceType?

    /// Creates a new `ConnectionStatus` instance.
    /// - Parameters:
    ///   - status: The current connection status.
    ///   - usesInterfaceType: The active interface type, if available.
    public init(
        status: NWPath.Status,
        usesInterfaceType: NWInterface.InterfaceType?
    ) {
        self.status = status
        self.usesInterfaceType = usesInterfaceType
    }
}
