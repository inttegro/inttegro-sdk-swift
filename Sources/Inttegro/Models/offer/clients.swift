import Foundation

public struct Coupons: Sendable {
    private let client: Client
    init(client: Client) { self.client = client }
    public func create(_ request: CreateCouponRequest, options: RequestOptions = .init()) async throws -> Coupon { try await client.request(method: "POST", path: "/coupons/create", body: request, options: options, operation: "coupons.create", field: "coupon", authenticated: true) }
    public func lookup(_ request: LookupCouponRequest, options: RequestOptions = .init()) async throws -> Coupon { try await client.request(method: "POST", path: "/coupons/lookup", body: request, options: options, operation: "coupons.lookup", field: "coupon", authenticated: true) }
    public func update(_ request: UpdateCouponRequest, options: RequestOptions = .init()) async throws -> Coupon { try await client.request(method: "POST", path: "/coupons/update", body: request, options: options, operation: "coupons.update", field: "coupon", authenticated: true) }
    public func page(_ request: PageCouponsRequest, options: RequestOptions = .init()) async throws -> CouponPage { try await client.request(method: "POST", path: "/coupons/page", body: request, options: options, operation: "coupons.page", field: "page", authenticated: true) }
    public func archive(_ request: CouponActionRequest, options: RequestOptions = .init()) async throws -> Coupon { try await client.request(method: "POST", path: "/coupons/archive", body: request, options: options, operation: "coupons.archive", field: "coupon", authenticated: true) }
}

public struct Discounts: Sendable {
    private let client: Client
    init(client: Client) { self.client = client }
    public func create(_ request: CreateDiscountRequest, options: RequestOptions = .init()) async throws -> Discount { try await client.request(method: "POST", path: "/discounts/create", body: request, options: options, operation: "discounts.create", field: "discount", authenticated: true) }
    public func lookup(_ request: LookupDiscountRequest, options: RequestOptions = .init()) async throws -> Discount { try await client.request(method: "POST", path: "/discounts/lookup", body: request, options: options, operation: "discounts.lookup", field: "discount", authenticated: true) }
    public func update(_ request: UpdateDiscountRequest, options: RequestOptions = .init()) async throws -> Discount { try await client.request(method: "POST", path: "/discounts/update", body: request, options: options, operation: "discounts.update", field: "discount", authenticated: true) }
    public func page(_ request: PageDiscountsRequest, options: RequestOptions = .init()) async throws -> DiscountPage { try await client.request(method: "POST", path: "/discounts/page", body: request, options: options, operation: "discounts.page", field: "page", authenticated: true) }
    public func archive(_ request: DiscountActionRequest, options: RequestOptions = .init()) async throws -> Discount { try await client.request(method: "POST", path: "/discounts/archive", body: request, options: options, operation: "discounts.archive", field: "discount", authenticated: true) }
}

public struct Promotions: Sendable {
    private let client: Client
    init(client: Client) { self.client = client }
    public func create(_ request: CreatePromotionRequest, options: RequestOptions = .init()) async throws -> Promotion { try await client.request(method: "POST", path: "/promos/create", body: request, options: options, operation: "promos.create", field: "promo", authenticated: true) }
    public func lookup(_ request: LookupPromotionRequest, options: RequestOptions = .init()) async throws -> Promotion { try await client.request(method: "POST", path: "/promos/lookup", body: request, options: options, operation: "promos.lookup", field: "promo", authenticated: true) }
    public func update(_ request: UpdatePromotionRequest, options: RequestOptions = .init()) async throws -> Promotion { try await client.request(method: "POST", path: "/promos/update", body: request, options: options, operation: "promos.update", field: "promo", authenticated: true) }
    public func page(_ request: PagePromotionsRequest, options: RequestOptions = .init()) async throws -> PromotionPage { try await client.request(method: "POST", path: "/promos/page", body: request, options: options, operation: "promos.page", field: "page", authenticated: true) }
    public func activate(_ request: PromotionActionRequest, options: RequestOptions = .init()) async throws -> Promotion { try await client.request(method: "POST", path: "/promos/activate", body: request, options: options, operation: "promos.activate", field: "promo", authenticated: true) }
    public func deactivate(_ request: PromotionActionRequest, options: RequestOptions = .init()) async throws -> Promotion { try await client.request(method: "POST", path: "/promos/deactivate", body: request, options: options, operation: "promos.deactivate", field: "promo", authenticated: true) }
    public func adjustSchedule(_ request: AdjustPromotionScheduleRequest, options: RequestOptions = .init()) async throws -> Promotion { try await client.request(method: "POST", path: "/promos/adjust_schedule", body: request, options: options, operation: "promos.adjust_schedule", field: "promo", authenticated: true) }
    public func archive(_ request: PromotionActionRequest, options: RequestOptions = .init()) async throws -> Promotion { try await client.request(method: "POST", path: "/promos/archive", body: request, options: options, operation: "promos.archive", field: "promo", authenticated: true) }
}
