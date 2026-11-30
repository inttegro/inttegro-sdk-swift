// Generated typed Inttegro domain or request value. Do not edit manually.
import Foundation

/// Inclusive payout amount range.
public struct PayoutAmountLimits: Codable, Sendable, Equatable {
    public var min: PayoutLimitValue
    public var max: PayoutLimitValue

    public init(min: PayoutLimitValue, max: PayoutLimitValue) {
        self.min = min
        self.max = max
    }
}
