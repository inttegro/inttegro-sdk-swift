// Generated typed Inttegro domain or request value. Do not edit manually.
import Foundation

/// Effective payout settings returned after a configuration change.
///
/// The API may omit fields unrelated to the operation. ``limits`` is always
/// present; changing the aging rule also returns the updated ``schedule``.
public struct PayoutSettingsMutation: Codable, Sendable, Equatable {
    /// Updated currency-to-financial-account assignments, when returned.
    public var destinations: PayoutDestinations?
    /// Updated foreign-exchange setting, when returned.
    public var fxEnabled: Bool?
    /// Payout settings identifier, when returned.
    public var id: String?
    /// Effective platform payout amount limits.
    public var limits: PayoutSettingsLimits
    /// Updated payout schedule, when returned.
    public var schedule: PayoutSettingsMutationSchedule?

    public init(
        limits: PayoutSettingsLimits,
        destinations: PayoutDestinations? = nil,
        fxEnabled: Bool? = nil,
        id: String? = nil,
        schedule: PayoutSettingsMutationSchedule? = nil
    ) {
        self.limits = limits
        self.destinations = destinations
        self.fxEnabled = fxEnabled
        self.id = id
        self.schedule = schedule
    }

    private enum CodingKeys: String, CodingKey {
        case destinations
        case fxEnabled = "fx_enabled"
        case id
        case limits
        case schedule
    }
}
