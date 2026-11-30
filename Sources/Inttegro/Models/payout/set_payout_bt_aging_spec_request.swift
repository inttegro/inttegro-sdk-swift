import Foundation

public enum PayoutBTAgingSpecID: String, Codable, Sendable, Equatable {
    case immediate = "bt_aging_spec_immediate"
    case hourly24 = "bt_aging_spec_24_hourly"
    case hourly48 = "bt_aging_spec_48_hourly"
    case hourly168 = "bt_aging_spec_168_hourly"
}

public struct PayoutBTAgingSpecSelection: Codable, Sendable, Equatable {
    public var id: PayoutBTAgingSpecID
    public init(id: PayoutBTAgingSpecID) { self.id = id }
}

public struct SetPayoutBTAgingSpecRequest: Codable, Sendable, Equatable {
    public var btAgingSpec: PayoutBTAgingSpecSelection
    public init(btAgingSpec: PayoutBTAgingSpecSelection) { self.btAgingSpec = btAgingSpec }
    private enum CodingKeys: String, CodingKey { case btAgingSpec = "bt_aging_spec" }
}
