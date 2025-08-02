//
//  NetworkReachability.swift
//

import Foundation
import SystemConfiguration
import Network

/// A delegate for receiving reachability state changes.
public protocol NetworkReachabilityDelegate: AnyObject {

    /// Called when a reconnect is suggested.
    /// - Parameters:
    ///   - reachability: The reachability instance.
    ///   - state: The new reconnect state.
    func networkReachability(
        _ reachability: NetworkReachability,
        didChangeSocketState state: ReconnectSocketState
    )

    /// Called when network availability changes.
    /// - Parameters:
    ///   - reachability: The reachability instance.
    ///   - availability: The updated availability state.
    func networkReachability(
        _ reachability: NetworkReachability,
        didChangeAvailability availability: NetworkAvailability
    )
}

/// Monitors network reachability and availability changes.
public class NetworkReachability {

    /// Shared global reachability instance.
    public static let shared: NetworkReachability = {
        let conectionMonitor = ConnectionStatusMonitor()
        let networkReachability = NetworkReachability(conectionMonitor: conectionMonitor)
        conectionMonitor.delegate = networkReachability
        return networkReachability
    }()

    /// Low-level SC network reachability reference.
    private var reachability: SCNetworkReachability?

    /// Last known interface type.
    private var previousConnectionType: NWInterface.InterfaceType?

    /// Last known network status.
    private var previousStatus: NWPath.Status = .satisfied

    /// The connection monitor used for status updates.
    private var conectionMonitor: ConnectionStatusMonitorProtocol

    /// The delegate to receive reachability updates.
    public weak var delegate: NetworkReachabilityDelegate?

    /// Creates a new reachability manager with a connection monitor.
    /// - Parameter conectionMonitor: The monitor to observe.
    private init(conectionMonitor: ConnectionStatusMonitorProtocol) {
        reachability = SCNetworkReachabilityCreateWithName(nil, "www.google.com")
        self.conectionMonitor = conectionMonitor
        self.conectionMonitor.start()
    }

    deinit {
        conectionMonitor.stop()
    }
}

extension NetworkReachability: ConnectionStatusMonitorDelegate {

    /// Handles updates to current network path status.
    /// - Parameter currentStatus: The new path status.
    public func currentStatus(_ currentStatus: NWPath.Status) {
        guard previousStatus != currentStatus else {
            previousStatus = currentStatus
            return
        }

        previousStatus = currentStatus

        switch currentStatus {
        case .satisfied:
            delegate?.networkReachability(self, didChangeAvailability: .available)
        case .unsatisfied:
            delegate?.networkReachability(self, didChangeAvailability: .unavailable)
        default:
            break
        }
    }

    /// Handles connection type changes.
    /// - Parameter connectionStatus: The updated connection state.
    public func connectionChanged(_ connectionStatus: ConnectionStatus) {
        guard let newConnectionType = connectionStatus.usesInterfaceType else {
            previousConnectionType = .other
            return
        }

        guard let previousConnectionType else {
            previousConnectionType = newConnectionType
            return
        }

        guard previousConnectionType != newConnectionType else {
            return
        }

        delegate?.networkReachability(self, didChangeSocketState: .reconnect)
        self.previousConnectionType = newConnectionType
    }
}
