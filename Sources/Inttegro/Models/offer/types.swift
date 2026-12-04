import Foundation

public struct OfferProfile: Codable, Sendable, Equatable {
    public var name: String
    public var about: String?
    public init(name: String, about: String? = nil) {
        self.name = name
        self.about = about
    }
}

public enum OfferBenefitType: String, Codable, Sendable, Equatable {
    case percentOff = "percent_off"
    case amountOff = "amount_off"
}

public struct CouponPercentOff: Codable, Sendable, Equatable {
    public var percentage: String
    public init(percentage: String) { self.percentage = percentage }
}

public struct CouponAmountOffParams: Codable, Sendable, Equatable {
    public var amount: AmountParams
    public init(amount: AmountParams) { self.amount = amount }
}

public struct CouponAmountOff: Codable, Sendable, Equatable {
    public var amount: Amount
    public init(amount: Amount) { self.amount = amount }
}

public struct CouponBenefitParams: Codable, Sendable, Equatable {
    public var type: OfferBenefitType
    public var percentOff: CouponPercentOff?
    public var amountOff: CouponAmountOffParams?
    public init(percentOff: CouponPercentOff) {
        self.type = .percentOff
        self.percentOff = percentOff
        self.amountOff = nil
    }
    public init(amountOff: CouponAmountOffParams) {
        self.type = .amountOff
        self.percentOff = nil
        self.amountOff = amountOff
    }
    private enum CodingKeys: String, CodingKey {
        case type
        case percentOff = "percent_off"
        case amountOff = "amount_off"
    }
}

public struct CouponBenefit: Codable, Sendable, Equatable {
    public var type: OfferBenefitType
    public var percentOff: CouponPercentOff?
    public var amountOff: CouponAmountOff?
    private enum CodingKeys: String, CodingKey {
        case type
        case percentOff = "percent_off"
        case amountOff = "amount_off"
    }
}

public enum CouponDurationUnit: String, Codable, Sendable, Equatable { case day }

public struct CouponDuration: Codable, Sendable, Equatable {
    public var value: Int
    public var unit: CouponDurationUnit
    public init(value: Int, unit: CouponDurationUnit = .day) {
        self.value = value
        self.unit = unit
    }
}

public struct CouponPromoDefaults: Codable, Sendable, Equatable {
    public var duration: CouponDuration
    public init(duration: CouponDuration) { self.duration = duration }
}

public struct Coupon: Codable, Sendable, Equatable {
    public var id: String
    public var code: String
    public var profile: OfferProfile
    public var active: Bool
    public var benefits: [CouponBenefit]
    public var promoDefaults: CouponPromoDefaults
    public var createdAt: Date
    public var reference: String?
    public var customData: CustomData?
    public var updatedAt: Date?
    public var archivedAt: Date?
    private enum CodingKeys: String, CodingKey {
        case id, code, profile, active, benefits, reference
        case promoDefaults = "promo_defaults"
        case createdAt = "created_at"
        case customData = "custom_data"
        case updatedAt = "updated_at"
        case archivedAt = "archived_at"
    }
}

public struct CreateCouponRequest: Codable, Sendable, Equatable {
    public var code: String
    public var profile: OfferProfile
    public var benefits: [CouponBenefitParams]
    public var promoDefaults: CouponPromoDefaults
    public var reference: String?
    public var customData: CustomData?
    public init(code: String, profile: OfferProfile, benefits: [CouponBenefitParams], promoDefaults: CouponPromoDefaults, reference: String? = nil, customData: CustomData? = nil) {
        self.code = code
        self.profile = profile
        self.benefits = benefits
        self.promoDefaults = promoDefaults
        self.reference = reference
        self.customData = customData
    }
    private enum CodingKeys: String, CodingKey {
        case code, profile, benefits, reference
        case promoDefaults = "promo_defaults"
        case customData = "custom_data"
    }
}

public struct LookupCouponRequest: Codable, Sendable, Equatable {
    public var couponId: String
    public init(couponId: String) { self.couponId = couponId }
    private enum CodingKeys: String, CodingKey { case couponId = "coupon_id" }
}
public typealias CouponActionRequest = LookupCouponRequest

public struct UpdateCouponRequest: Codable, Sendable, Equatable {
    public var couponId: String
    public var profile: OfferProfile?
    public var reference: String?
    public var promoDefaults: CouponPromoDefaults?
    public init(couponId: String, profile: OfferProfile? = nil, reference: String? = nil, promoDefaults: CouponPromoDefaults? = nil) {
        self.couponId = couponId
        self.profile = profile
        self.reference = reference
        self.promoDefaults = promoDefaults
    }
    private enum CodingKeys: String, CodingKey {
        case couponId = "coupon_id"
        case profile, reference
        case promoDefaults = "promo_defaults"
    }
}

public struct PageCouponsRequest: Codable, Sendable, Equatable {
    public var pageNumber: Int
    public var pageSize: Int?
    public init(pageNumber: Int, pageSize: Int? = nil) {
        self.pageNumber = pageNumber
        self.pageSize = pageSize
    }
    private enum CodingKeys: String, CodingKey {
        case pageNumber = "page_number"
        case pageSize = "page_size"
    }
}

public struct CouponPage: Codable, Sendable, Equatable {
    public var number: Int
    public var size: Int
    public var coupons: [Coupon]
}

public struct DiscountMinimumOrderAmountParams: Codable, Sendable, Equatable {
    public var amount: AmountParams
    public init(amount: AmountParams) { self.amount = amount }
}

public struct DiscountMinimumOrderAmount: Codable, Sendable, Equatable {
    public var amount: Amount
}

public struct DiscountConditionParams: Codable, Sendable, Equatable {
    public var type: String
    public var minimumOrderAmount: DiscountMinimumOrderAmountParams
    public init(minimumOrderAmount: DiscountMinimumOrderAmountParams) {
        self.type = "minimum_order_amount"
        self.minimumOrderAmount = minimumOrderAmount
    }
    private enum CodingKeys: String, CodingKey {
        case type
        case minimumOrderAmount = "minimum_order_amount"
    }
}

public struct DiscountCondition: Codable, Sendable, Equatable {
    public var type: String
    public var minimumOrderAmount: DiscountMinimumOrderAmount
    private enum CodingKeys: String, CodingKey {
        case type
        case minimumOrderAmount = "minimum_order_amount"
    }
}

public struct DiscountLineItemType: Codable, Sendable, Equatable {
    public var type: String
    public init(type: String) { self.type = type }
}

public struct DiscountProductType: Codable, Sendable, Equatable {
    public var type: String
    public init(type: String) { self.type = type }
}

public struct DiscountIDs: Codable, Sendable, Equatable {
    public var ids: [String]
    public init(ids: [String]) { self.ids = ids }
}

public struct DiscountAppliesTo: Codable, Sendable, Equatable {
    public var type: String
    public var lineItemType: DiscountLineItemType?
    public var productType: DiscountProductType?
    public var product: DiscountIDs?
    public var bundle: DiscountIDs?
    public init(type: String, lineItemType: DiscountLineItemType? = nil, productType: DiscountProductType? = nil, product: DiscountIDs? = nil, bundle: DiscountIDs? = nil) {
        self.type = type
        self.lineItemType = lineItemType
        self.productType = productType
        self.product = product
        self.bundle = bundle
    }
    private enum CodingKeys: String, CodingKey {
        case type, product, bundle
        case lineItemType = "line_item_type"
        case productType = "product_type"
    }
}

public enum DiscountAmountApplication: String, Codable, Sendable, Equatable {
    case once
    case perUnit = "per_unit"
}

public struct DiscountPercentOffParams: Codable, Sendable, Equatable {
    public var percentage: String
    public var maximumAmount: AmountParams?
    public init(percentage: String, maximumAmount: AmountParams? = nil) {
        self.percentage = percentage
        self.maximumAmount = maximumAmount
    }
    private enum CodingKeys: String, CodingKey {
        case percentage
        case maximumAmount = "maximum_amount"
    }
}

public struct DiscountAmountOffParams: Codable, Sendable, Equatable {
    public var amount: AmountParams
    public var application: DiscountAmountApplication
    public init(amount: AmountParams, application: DiscountAmountApplication) {
        self.amount = amount
        self.application = application
    }
}

public struct DiscountBenefitParams: Codable, Sendable, Equatable {
    public var type: OfferBenefitType
    public var percentOff: DiscountPercentOffParams?
    public var amountOff: DiscountAmountOffParams?
    public init(percentOff: DiscountPercentOffParams) {
        self.type = .percentOff
        self.percentOff = percentOff
        self.amountOff = nil
    }
    public init(amountOff: DiscountAmountOffParams) {
        self.type = .amountOff
        self.percentOff = nil
        self.amountOff = amountOff
    }
    private enum CodingKeys: String, CodingKey {
        case type
        case percentOff = "percent_off"
        case amountOff = "amount_off"
    }
}

public struct DiscountPercentOff: Codable, Sendable, Equatable {
    public var percentage: String
    public var maximumAmount: Amount?
    private enum CodingKeys: String, CodingKey {
        case percentage
        case maximumAmount = "maximum_amount"
    }
}

public struct DiscountAmountOff: Codable, Sendable, Equatable {
    public var amount: Amount
    public var application: DiscountAmountApplication
}

public struct DiscountBenefit: Codable, Sendable, Equatable {
    public var type: OfferBenefitType
    public var percentOff: DiscountPercentOff?
    public var amountOff: DiscountAmountOff?
    private enum CodingKeys: String, CodingKey {
        case type
        case percentOff = "percent_off"
        case amountOff = "amount_off"
    }
}

public struct Discount: Codable, Sendable, Equatable {
    public var id: String
    public var profile: OfferProfile
    public var conditions: [DiscountCondition]
    public var appliesTo: [DiscountAppliesTo]
    public var benefit: DiscountBenefit
    public var active: Bool
    public var createdAt: Date
    public var reference: String?
    public var customData: CustomData?
    public var updatedAt: Date?
    public var archivedAt: Date?
    private enum CodingKeys: String, CodingKey {
        case id, profile, conditions, benefit, active, reference
        case appliesTo = "applies_to"
        case createdAt = "created_at"
        case customData = "custom_data"
        case updatedAt = "updated_at"
        case archivedAt = "archived_at"
    }
}

public struct CreateDiscountRequest: Codable, Sendable, Equatable {
    public var profile: OfferProfile
    public var conditions: [DiscountConditionParams]
    public var appliesTo: [DiscountAppliesTo]
    public var benefit: DiscountBenefitParams
    public var reference: String?
    public var customData: CustomData?
    public init(profile: OfferProfile, conditions: [DiscountConditionParams], appliesTo: [DiscountAppliesTo], benefit: DiscountBenefitParams, reference: String? = nil, customData: CustomData? = nil) {
        self.profile = profile
        self.conditions = conditions
        self.appliesTo = appliesTo
        self.benefit = benefit
        self.reference = reference
        self.customData = customData
    }
    private enum CodingKeys: String, CodingKey {
        case profile, conditions, benefit, reference
        case appliesTo = "applies_to"
        case customData = "custom_data"
    }
}

public struct LookupDiscountRequest: Codable, Sendable, Equatable {
    public var discountId: String
    public init(discountId: String) { self.discountId = discountId }
    private enum CodingKeys: String, CodingKey { case discountId = "discount_id" }
}
public typealias DiscountActionRequest = LookupDiscountRequest

public struct AssignDiscountCatalogTarget: Codable, Sendable, Equatable {
    public var type: String
    public var id: String
    public init(type: String, id: String) { self.type = type; self.id = id }
}

public struct UpdateDiscountRequest: Codable, Sendable, Equatable {
    public var discountId: String
    public var profile: OfferProfile?
    public var reference: String?
    public var assignCatalogTarget: AssignDiscountCatalogTarget?
    public init(discountId: String, profile: OfferProfile? = nil, reference: String? = nil, assignCatalogTarget: AssignDiscountCatalogTarget? = nil) {
        self.discountId = discountId
        self.profile = profile
        self.reference = reference
        self.assignCatalogTarget = assignCatalogTarget
    }
    private enum CodingKeys: String, CodingKey {
        case discountId = "discount_id"
        case profile, reference
        case assignCatalogTarget = "assign_catalog_target"
    }
}

public struct PageDiscountsRequest: Codable, Sendable, Equatable {
    public var pageNumber: Int
    public var pageSize: Int?
    public init(pageNumber: Int, pageSize: Int? = nil) { self.pageNumber = pageNumber; self.pageSize = pageSize }
    private enum CodingKeys: String, CodingKey {
        case pageNumber = "page_number"
        case pageSize = "page_size"
    }
}

public struct DiscountPage: Codable, Sendable, Equatable {
    public var number: Int
    public var size: Int
    public var discounts: [Discount]
}

public enum PromotionTargetType: String, Codable, Sendable, Equatable { case coupon, discount }
public enum PromotionStatus: String, Codable, Sendable, Equatable { case scheduled, inactive, active, ended }
public enum PromotionActivationMode: String, Codable, Sendable, Equatable { case automatic, manual }
public enum PromotionVisibility: String, Codable, Sendable, Equatable { case `public`, `private` }

public struct PromotionSchedule: Codable, Sendable, Equatable {
    public var startsAt: Date
    public var endsAt: Date
    public var visibility: PromotionVisibility
    private enum CodingKeys: String, CodingKey {
        case startsAt = "starts_at"
        case endsAt = "ends_at"
        case visibility
    }
}

public struct PromotionScheduleParams: Codable, Sendable, Equatable {
    public var startsAt: Date
    public var endsAt: Date?
    public var visibility: PromotionVisibility
    public init(startsAt: Date, endsAt: Date? = nil, visibility: PromotionVisibility) {
        self.startsAt = startsAt
        self.endsAt = endsAt
        self.visibility = visibility
    }
    private enum CodingKeys: String, CodingKey {
        case startsAt = "starts_at"
        case endsAt = "ends_at"
        case visibility
    }
}

public struct PromotionActivation: Codable, Sendable, Equatable {
    public var mode: PromotionActivationMode
    public init(mode: PromotionActivationMode) { self.mode = mode }
}

public struct OfferTargetReference: Codable, Sendable, Equatable {
    public var id: String
    public init(id: String) { self.id = id }
}

public struct PromotionScheduleAdjustment: Codable, Sendable, Equatable {
    public var id: String
    public var previousEndsAt: Date
    public var endsAt: Date
    public var direction: String
    public var createdAt: Date
    public var reason: String?
    private enum CodingKeys: String, CodingKey {
        case id, direction, reason
        case previousEndsAt = "previous_ends_at"
        case endsAt = "ends_at"
        case createdAt = "created_at"
    }
}

public struct Promotion: Codable, Sendable, Equatable {
    public var id: String
    public var type: PromotionTargetType
    public var profile: OfferProfile
    public var schedule: PromotionSchedule
    public var activation: PromotionActivation
    public var priority: Int
    public var status: PromotionStatus
    public var createdAt: Date
    public var coupon: OfferTargetReference?
    public var discount: OfferTargetReference?
    public var customData: CustomData?
    public var updatedAt: Date?
    public var firstActivatedAt: Date?
    public var activatedAt: Date?
    public var deactivatedAt: Date?
    public var scheduleAdjustments: [PromotionScheduleAdjustment]?
    public var archivedAt: Date?
    private enum CodingKeys: String, CodingKey {
        case id, type, profile, schedule, activation, priority, status, coupon, discount
        case createdAt = "created_at"
        case customData = "custom_data"
        case updatedAt = "updated_at"
        case firstActivatedAt = "first_activated_at"
        case activatedAt = "activated_at"
        case deactivatedAt = "deactivated_at"
        case scheduleAdjustments = "schedule_adjustments"
        case archivedAt = "archived_at"
    }
}

public struct CreatePromotionRequest: Codable, Sendable, Equatable {
    public var type: PromotionTargetType
    public var profile: OfferProfile
    public var schedule: PromotionScheduleParams
    public var activation: PromotionActivation
    public var priority: Int
    public var coupon: OfferTargetReference?
    public var discount: OfferTargetReference?
    public var customData: CustomData?
    public init(type: PromotionTargetType, profile: OfferProfile, schedule: PromotionScheduleParams, activation: PromotionActivation, priority: Int, coupon: OfferTargetReference? = nil, discount: OfferTargetReference? = nil, customData: CustomData? = nil) {
        self.type = type
        self.profile = profile
        self.schedule = schedule
        self.activation = activation
        self.priority = priority
        self.coupon = coupon
        self.discount = discount
        self.customData = customData
    }
    private enum CodingKeys: String, CodingKey {
        case type, profile, schedule, activation, priority, coupon, discount
        case customData = "custom_data"
    }
}

public struct LookupPromotionRequest: Codable, Sendable, Equatable {
    public var promoId: String
    public init(promoId: String) { self.promoId = promoId }
    private enum CodingKeys: String, CodingKey { case promoId = "promo_id" }
}
public typealias PromotionActionRequest = LookupPromotionRequest

public struct UpdatePromotionRequest: Codable, Sendable, Equatable {
    public var promoId: String
    public var profile: OfferProfile?
    public var schedule: PromotionScheduleParams?
    public var activation: PromotionActivation?
    public var priority: Int?
    public var customData: CustomData?
    public init(promoId: String, profile: OfferProfile? = nil, schedule: PromotionScheduleParams? = nil, activation: PromotionActivation? = nil, priority: Int? = nil, customData: CustomData? = nil) {
        self.promoId = promoId
        self.profile = profile
        self.schedule = schedule
        self.activation = activation
        self.priority = priority
        self.customData = customData
    }
    private enum CodingKeys: String, CodingKey {
        case promoId = "promo_id"
        case profile, schedule, activation, priority
        case customData = "custom_data"
    }
}

public struct AdjustPromotionScheduleRequest: Codable, Sendable, Equatable {
    public var promoId: String
    public var endsAt: Date
    public var reason: String?
    public init(promoId: String, endsAt: Date, reason: String? = nil) {
        self.promoId = promoId
        self.endsAt = endsAt
        self.reason = reason
    }
    private enum CodingKeys: String, CodingKey {
        case promoId = "promo_id"
        case endsAt = "ends_at"
        case reason
    }
}

public struct PagePromotionsRequest: Codable, Sendable, Equatable {
    public var pageNumber: Int
    public var pageSize: Int?
    public var includeTargets: Bool?
    public var targetType: PromotionTargetType?
    public var targetId: String?
    public init(pageNumber: Int, pageSize: Int? = nil, includeTargets: Bool? = nil, targetType: PromotionTargetType? = nil, targetId: String? = nil) {
        self.pageNumber = pageNumber
        self.pageSize = pageSize
        self.includeTargets = includeTargets
        self.targetType = targetType
        self.targetId = targetId
    }
    private enum CodingKeys: String, CodingKey {
        case pageNumber = "page_number"
        case pageSize = "page_size"
        case includeTargets = "include_targets"
        case targetType = "target_type"
        case targetId = "target_id"
    }
}

public struct PromotionPage: Codable, Sendable, Equatable {
    public var number: Int
    public var size: Int
    public var promos: [Promotion]
    public var coupons: [Coupon]
    public var discounts: [Discount]
}
