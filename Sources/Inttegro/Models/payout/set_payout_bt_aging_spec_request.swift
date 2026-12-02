import Foundation

/// Canonical balance-transaction aging rules accepted by the payout API.
public enum PayoutBTAgingSpecID: String, Codable, Sendable, Equatable {
    case immediate = "bt_aging_spec_immediate"
    case hourly24 = "bt_aging_spec_24_hourly"
    case hourly48 = "bt_aging_spec_48_hourly"
    case hourly168 = "bt_aging_spec_168_hourly"
}

/// Selects one canonical payout aging rule.
public struct PayoutBTAgingSpecSelection: Codable, Sendable, Equatable {
    /// Stable public identifier for the rule to apply.
    public var id: PayoutBTAgingSpecID
    public init(id: PayoutBTAgingSpecID) { self.id = id }
}

/// Request for changing payout balance-transaction aging.
public struct SetPayoutBTAgingSpecRequest: Codable, Sendable, Equatable {
    /// Rule to use for future payout eligibility checks.
    public var btAgingSpec: PayoutBTAgingSpecSelection
    public init(btAgingSpec: PayoutBTAgingSpecSelection) { self.btAgingSpec = btAgingSpec }
    private enum CodingKeys: String, CodingKey { case btAgingSpec = "bt_aging_spec" }
}
