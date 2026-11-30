import Foundation

/// A payout limit expressed in the currency's smallest unit.
public struct PayoutLimitValue: Codable, Sendable, Equatable {
    public var value: Int64
    public init(value: Int64) { self.value = value }
}
