import Foundation

/// Closed set of currency-specific payout limits returned by the API.
public struct PayoutAmountLimitsByCurrency: Codable, Sendable, Equatable {
    public var ghs: PayoutAmountLimits
    public init(ghs: PayoutAmountLimits) { self.ghs = ghs }
}
