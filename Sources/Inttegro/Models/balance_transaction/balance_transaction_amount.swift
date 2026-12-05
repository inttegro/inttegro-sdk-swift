// Generated typed Inttegro domain or request value. Do not edit manually.
import Foundation

/// Typed Inttegro domain value.
public struct BalanceTransactionAmount: Codable, Sendable, Equatable {
    public var currency: String
    public var value: Int
    /// Payment-only balance partition. Nil on refund and payout transactions.
    public var available: Int?
    /// Payment-only balance partition. Nil on refund and payout transactions.
    public var pending: Int?
    /// Payment-only balance partition. Nil on refund and payout transactions.
    public var spent: Int?

    public init(
        currency: String,
        value: Int,
        available: Int? = nil,
        pending: Int? = nil,
        spent: Int? = nil
    ) {
        self.currency = currency
        self.value = value
        self.available = available
        self.pending = pending
        self.spent = spent
    }
}
