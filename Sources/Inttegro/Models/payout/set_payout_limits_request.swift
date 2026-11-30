import Foundation

public struct PayoutAmountRangeInput: Codable, Sendable, Equatable {
    public var min: Int64
    public var max: Int64
    public init(min: Int64, max: Int64) { self.min = min; self.max = max }
}

public struct PayoutAmountLimitsInput: Codable, Sendable, Equatable {
    public var ghs: PayoutAmountRangeInput
    public init(ghs: PayoutAmountRangeInput) { self.ghs = ghs }
}

public struct PayoutLimitsInput: Codable, Sendable, Equatable {
    public var amount: PayoutAmountLimitsInput
    public init(amount: PayoutAmountLimitsInput) { self.amount = amount }
}

public struct SetPayoutLimitsRequest: Codable, Sendable, Equatable {
    public var limits: PayoutLimitsInput
    public init(limits: PayoutLimitsInput) { self.limits = limits }
}
