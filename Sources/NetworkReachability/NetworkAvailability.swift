//
//  NetworkAvailable.swift
//  

import Foundation

/// The availability state of the network.
///
/// This enumeration describes whether the network is currently available or not.
/// It is used to notify about changes in network connectivity within the application.
/// 
public enum NetworkAvailability {
    /// The network is available.
    ///
    /// This state indicates that the device is connected to a network (e.g., Wi-Fi, cellular)
    /// and can perform network requests.
    case available

    /// The network is unavailable.
    ///
    /// This state indicates that the device is not connected to a network
    /// or the network is unavailable for use (e.g., no internet connection).
    case unavailable
}
