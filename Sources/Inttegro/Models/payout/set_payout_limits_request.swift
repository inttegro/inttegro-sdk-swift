import Foundation

/// Inclusive GHS payout range expressed in pesewas.
public struct PayoutAmountRangeInput: Codable, Sendable, Equatable {
    /// Smallest permitted payout amount. Must not exceed ``max``.
    public var min: Int64
    /// Largest permitted payout amount.
    public var max: Int64
    public init(min: Int64, max: Int64) { self.min = min; self.max = max }
}

/// Currency-specific ranges accepted by the payout limits operation.
public struct PayoutAmountLimitsInput: Codable, Sendable, Equatable {
    /// Inclusive range for Ghana cedi payouts.
    public var ghs: PayoutAmountRangeInput
    public init(ghs: PayoutAmountRangeInput) { self.ghs = ghs }
}

/// Typed payout limits to update.
public struct PayoutLimitsInput: Codable, Sendable, Equatable {
    /// Inclusive amount ranges keyed by supported currency.
    public var amount: PayoutAmountLimitsInput
    public init(amount: PayoutAmountLimitsInput) { self.amount = amount }
}

/// Request for updating the application's payout amount limits.
public struct SetPayoutLimitsRequest: Codable, Sendable, Equatable {
    /// Payout limit values to apply.
    public var limits: PayoutLimitsInput
    public init(limits: PayoutLimitsInput) { self.limits = limits }
}
