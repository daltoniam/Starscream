//
//  ConnectionStatusMonitor.swift
//

import Foundation
import Network

/// Monitors the device's network connection status.
final class ConnectionStatusMonitor: ConnectionStatusMonitorProtocol {

    /// Internal path monitor instance.
    private var monitor: NWPathMonitor

    /// Queue for network monitoring callbacks.
    private let queue = DispatchQueue(label: "com.starscream.networkMonitor")

    /// Interface types to check for active usage.
    private let interfaceTypes: [NWInterface.InterfaceType] = [
        .wifi,
        .cellular,
        .wiredEthernet,
        .loopback,
        .other
    ]

    /// Delegate that receives connection updates.
    public weak var delegate: ConnectionStatusMonitorDelegate?

    /// Creates a new connection monitor.
    /// - Parameter monitor: A custom `NWPathMonitor` (defaults to new instance).
    init(monitor: NWPathMonitor = NWPathMonitor()) {
        self.monitor = monitor
        self.monitor.pathUpdateHandler = { [weak self] path in
            guard let self else {
                return
            }
            let connectionChanged = ConnectionStatus(
                status: path.status,
                usesInterfaceType: self.getConnectionType(from: path)
            )
            self.delegate?.currentStatus(path.status)
            self.delegate?.connectionChanged(connectionChanged)
        }
    }

    /// Starts monitoring the connection status.
    func start() {
        monitor.start(queue: queue)
    }

    /// Stops monitoring the connection status.
    func stop() {
        monitor.cancel()
    }

    /// Determines the active interface type from a given path.
    /// - Parameter path: The current network path.
    /// - Returns: The active interface type, if any.
    private func getConnectionType(from path: NWPath) -> NWInterface.InterfaceType? {
        interfaceTypes.first(where: { path.usesInterfaceType($0) })
    }
}
