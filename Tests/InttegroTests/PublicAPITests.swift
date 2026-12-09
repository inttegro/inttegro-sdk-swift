import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import XCTest
@testable import Inttegro

final class PublicAPITests: XCTestCase {
    func testCustomerFingerprintIsRequiredAndRoundTrips() throws {
        let data = Data(#"{"balance":{},"created_at":"2026-09-16T00:00:00Z","guest":false,"id":"cu_123","name":"Ama","fingerprint":"cfp_v1_app_buyer"}"#.utf8)
        let customer = try JSONDecoder.inttegro.decode(Customer.self, from: data)
        XCTAssertEqual(customer.fingerprint, "cfp_v1_app_buyer")
        let encoded = try JSONSerialization.jsonObject(with: JSONEncoder.inttegro.encode(customer)) as! [String: Any]
        XCTAssertEqual(encoded["fingerprint"] as? String, "cfp_v1_app_buyer")
    }

    func testCustomDataControlsMutationAndPatchRemoval() throws {
        var data = try CustomData(["campaign": "launch"])
        try data.set("vip", for: "segment")
        var patch = CustomDataPatch()
        try patch.unset("legacy")

        XCTAssertEqual(data["segment"], "vip")
        XCTAssertEqual(patch["legacy"], .null)
        XCTAssertThrowsError(try data.set("value", for: String(repeating: "x", count: 257)))
    }

    func testClientExposesTypedResources() throws {
        let client = try Client(apiKey: "sk_test_example")
        _ = client.orders
        _ = client.financialAccounts
        _ = client.childrenPolicies
        _ = client.coupons
        _ = client.discounts
        _ = client.operatingPolicies
        _ = client.promotions
        let amount = AmountParams(currency: .ghs, value: 5_000)
        XCTAssertEqual(amount.value, 5_000)
    }

    func testOfferRequestsPreserveTypedWireShapes() throws {
        let profile = OfferProfile(name: "Launch offer")
        let coupon = CreateCouponRequest(
            code: "WELCOME10",
            profile: profile,
            benefits: [CouponBenefitParams(percentOff: CouponPercentOff(percentage: "10"))],
            promoDefaults: CouponPromoDefaults(duration: CouponDuration(value: 30))
        )
        let discount = CreateDiscountRequest(
            profile: profile,
            conditions: [],
            appliesTo: [DiscountAppliesTo(type: "order")],
            benefit: DiscountBenefitParams(
                percentOff: DiscountPercentOffParams(percentage: "15")
            )
        )
        let promotion = CreatePromotionRequest(
            type: .coupon,
            profile: profile,
            schedule: PromotionScheduleParams(
                startsAt: Date(timeIntervalSince1970: 1_765_000_000),
                visibility: .public
            ),
            activation: PromotionActivation(mode: .automatic),
            priority: 10,
            coupon: OfferTargetReference(id: "co_123")
        )

        let couponJSON = try JSONSerialization.jsonObject(
            with: JSONEncoder.inttegro.encode(coupon)
        ) as! [String: Any]
        let discountJSON = try JSONSerialization.jsonObject(
            with: JSONEncoder.inttegro.encode(discount)
        ) as! [String: Any]
        let promotionJSON = try JSONSerialization.jsonObject(
            with: JSONEncoder.inttegro.encode(promotion)
        ) as! [String: Any]

        XCTAssertEqual(
            (((couponJSON["promo_defaults"] as! [String: Any])["duration"] as! [String: Any])["unit"] as? String),
            "day"
        )
        XCTAssertEqual(
            ((discountJSON["applies_to"] as! [[String: Any]]).first?["type"] as? String),
            "order"
        )
        XCTAssertEqual(promotionJSON["type"] as? String, "coupon")
        XCTAssertEqual(
            (promotionJSON["coupon"] as! [String: Any])["id"] as? String,
            "co_123"
        )
    }

    func testOperatingPolicySelectionUsesPublicWireShape() throws {
        let named = try JSONSerialization.jsonObject(
            with: JSONEncoder.inttegro.encode(OperatingPolicySelection.id("op_123"))
        ) as! [String: Any]
        XCTAssertEqual(named["id"] as? String, "op_123")

        let inline = try JSONSerialization.jsonObject(
            with: JSONEncoder.inttegro.encode(
                OperatingPolicySelection.inline(OperatingPolicyCapabilitiesInput())
            )
        ) as! [String: Any]
        XCTAssertNotNil(inline["capabilities"] as? [String: Any])
    }

    func testBalanceSnapshotExposesGHSStatically() throws {
        let data = Data(#"{"ghs":{"available":{"amount":1000},"includes_transactions_before":"2026-09-09T12:00:00Z","pending":{"amount":200},"refund":{"amount":50},"reserved":{"amount":100}}}"#.utf8)
        let balance = try JSONDecoder.inttegro.decode(BalanceSnapshot.self, from: data)

        XCTAssertEqual(balance.ghs.available.amount, 1_000)
        XCTAssertEqual(
            balance.ghs.includesTransactionsBefore,
            ISO8601DateFormatter().date(from: "2026-09-09T12:00:00Z")
        )
        let encoded = try JSONSerialization.jsonObject(with: JSONEncoder.inttegro.encode(balance)) as! [String: Any]
        XCTAssertEqual(
            (encoded["ghs"] as! [String: Any])["includes_transactions_before"] as? String,
            "2026-09-09T12:00:00.000Z"
        )
    }

    func testBalanceTransactionExposesAllPublicAllocations() throws {
	let data = Data(#"{"id":"bt_1","type":"payment","payment_id":"py_1","order_id":"or_1","amount":{"currency":"ghs","value":2500,"available":1500,"pending":1000,"spent":0},"available_amount":{"currency":"ghs","value":1500},"pending_amount":{"currency":"ghs","value":1000},"spent_amount":{"currency":"ghs","value":0},"allocations":[{"id":"bta_1","type":"payout","status":"pending","payout":{"id":"po_1","amount":{"currency":"ghs","value":1000}},"created_at":"2026-09-09T12:01:00Z","updated_at":"2026-09-09T12:01:00Z"}],"created_at":"2026-09-09T12:00:00Z"}"#.utf8)
	let transaction = try JSONDecoder.inttegro.decode(BalanceTransaction.self, from: data)

	XCTAssertEqual(transaction.amount.available, 1_500)
	XCTAssertEqual(transaction.amount.pending, 1_000)
	XCTAssertEqual(transaction.amount.spent, 0)
	XCTAssertEqual(transaction.availableAmount?.value, 1_500)
	XCTAssertEqual(transaction.allocations?.first?.type, .payout)
	XCTAssertEqual(transaction.allocations?.first?.status, .pending)
	XCTAssertEqual(transaction.allocations?.first?.payout?.id, "po_1")
    }

    func testPurchaseIntentExposesNestedResponseTypes() throws {
        let data = Data(#"{"allow_variants":false,"created_at":"2026-09-09T12:00:00Z","id":"sale_123","merchant":{"organization_name":"Tea House Ltd"},"presentation":{"buy_page":{"text":{"checkout_section_title":"Support this cause"}}},"product":{"active":true,"created_at":"2026-09-09T11:00:00Z","dimensions":{"digital":{"bytes":1024}},"id":"prod_123","name":"Tea guide","type":"digital"},"quantity":{"min":1},"status":"active","usage":{"order":{"created_at":"2026-09-09T12:02:00Z","id":"or_123"},"single_use":true}}"#.utf8)
        let intent = try JSONDecoder.inttegro.decode(PurchaseIntent.self, from: data)

        XCTAssertEqual(intent.merchant?.organizationName, "Tea House Ltd")
        XCTAssertEqual(intent.product?.dimensions?.digital?.bytes, 1_024)
        XCTAssertEqual(intent.usage.order?.id, "or_123")
        XCTAssertEqual(intent.presentation?.buyPage?.text?.checkoutSectionTitle, "Support this cause")
        XCTAssertTrue(intent.isSingleUse)
        XCTAssertEqual(intent.usedOrderID, "or_123")

        let request = CreatePurchaseIntentRequest(
            presentation: CreatePurchaseIntentPresentation(
                buyPage: CreatePurchaseIntentPresentationBuyPage(
                    text: CreatePurchaseIntentPresentationBuyPageText(
                        amountFieldLabel: "Your contribution"
                    )
                )
            ),
            quantity: CreatePurchaseIntentRequestQuantity(min: 1)
        )
        let encoded = try JSONSerialization.jsonObject(with: JSONEncoder.inttegro.encode(request)) as! [String: Any]
        let presentation = encoded["presentation"] as! [String: Any]
        let buyPage = presentation["buy_page"] as! [String: Any]
        let text = buyPage["text"] as! [String: Any]
        XCTAssertEqual(text["amount_field_label"] as? String, "Your contribution")

        let update = UpdatePurchaseIntentRequest(
            id: "sale_123",
            presentation: UpdatePurchaseIntentPresentation(
                buyPage: UpdatePurchaseIntentPresentationBuyPage(
                    text: UpdatePurchaseIntentPresentationBuyPageText(
                        checkoutSectionTitle: "Contribute now",
                        amountFieldLabel: .some(nil)
                    )
                )
            )
        )
        let updateJSON = try JSONSerialization.jsonObject(with: JSONEncoder.inttegro.encode(update)) as! [String: Any]
        let updatePresentation = updateJSON["presentation"] as! [String: Any]
        let updateBuyPage = updatePresentation["buy_page"] as! [String: Any]
        let updateText = updateBuyPage["text"] as! [String: Any]
        XCTAssertEqual(updateText["checkout_section_title"] as? String, "Contribute now")
        XCTAssertTrue(updateText["amount_field_label"] is NSNull)
        XCTAssertNil(updateText["primary_action_label"])
    }

    func testPayoutSettingsExposeKnownDestinationsStatically() throws {
        let data = Data(#"{"destinations":{"ghs":"fa_123"},"fx_enabled":true,"id":"settings_123","limits":{"amount":{"ghs":{"min":{"value":25000},"max":{"value":9999999}}}}}"#.utf8)
        let settings = try JSONDecoder.inttegro.decode(PayoutSettingsMutation.self, from: data)

        XCTAssertEqual(settings.destinations?.ghs, "fa_123")
        XCTAssertEqual(settings.fxEnabled, true)
        XCTAssertEqual(settings.limits.amount.ghs.min.value, 25_000)
        XCTAssertEqual(settings.limits.amount.ghs.max.value, 9_999_999)
    }

    func testPayoutContributionExposesTypedAllocationStatus() throws {
        let data = Data(#"{"allocated_amount":{"currency":"ghs","value":12500},"amount":{"currency":"ghs","value":20000},"id":"bt_123","status":"reserved"}"#.utf8)
        let contribution = try JSONDecoder.inttegro.decode(PayoutBalanceTransaction.self, from: data)

        XCTAssertEqual(contribution.status, .reserved)
        let encoded = try JSONSerialization.jsonObject(with: JSONEncoder.inttegro.encode(contribution)) as! [String: Any]
        XCTAssertEqual(encoded["status"] as? String, "reserved")
    }

    func testRefundSettlementUsesTheDiscriminatorAndMaskedSnapshot() throws {
        let data = Data(#"{"created_at":"2026-09-09T12:00:00Z","id":"rf_123","line_items":[{"id":"rli_123","order_line_item_id":"oli_123","order_line_item":{"id":"oli_123","type":"product","quantity":2,"product":{"id":"prod_123","name":"Premium subscription"}},"original_amount_paid":{"currency":"ghs","value":2000},"refund_amount":{"currency":"ghs","value":1000}}],"order_id":"or_123","reason":"requested_by_customer","settlement":{"type":"payment_method","payment_method":{"id":"pm_123","type":"bank_account","bank_account":{"type":"ghana_bank_account","ghana_bank_account":{"account_number":"****1234","last4":"1234"}}}},"status":"pending","total":{"currency":"ghs","value":1000}}"#.utf8)
        let refund = try JSONDecoder.inttegro.decode(Refund.self, from: data)

        guard case .paymentMethod(let paymentMethod) = refund.settlement,
              case .bankAccount(_, let bankAccount) = paymentMethod,
              case .ghanaBankAccount(let ghanaBankAccount) = bankAccount else {
            return XCTFail("Expected a bank-account payment-method settlement")
        }
        XCTAssertEqual(ghanaBankAccount.accountNumber, "****1234")
        guard case .product(_, let quantity, let product) = refund.lineItems[0].orderLineItem else {
            return XCTFail("Expected a product order-line snapshot")
        }
        XCTAssertEqual(quantity, 2)
        XCTAssertEqual(product.id, "prod_123")

        let invalidOffline = Data(#"{"type":"offline","payment_method":{"id":"pm_123","type":"mobile_money"}}"#.utf8)
        XCTAssertThrowsError(try JSONDecoder.inttegro.decode(RefundSettlement.self, from: invalidOffline))
        let missingMethod = Data(#"{"type":"payment_method"}"#.utf8)
        XCTAssertThrowsError(try JSONDecoder.inttegro.decode(RefundSettlement.self, from: missingMethod))
    }

    func testResourceSemanticsAnswerLocalQuestions() throws {
        let paymentData = Data(#"{"amount":{"currency":"ghs","value":1000},"id":"py_123","initiated_at":"2026-09-09T12:00:00Z","next_action":{"type":"redirect"},"statement_descriptor":"INTTEGRO","status":"requires_action"}"#.utf8)
        let payment = try JSONDecoder.inttegro.decode(Payment.self, from: paymentData)
        XCTAssertTrue(payment.requiresAction)
        XCTAssertFalse(payment.isTerminal)
        XCTAssertEqual(payment.requiredAction?.type, .redirect)

        let productData = Data(#"{"active":true,"created_at":"2026-09-09T12:00:00Z","id":"prod_123","name":"Tea guide","published_at":"2026-09-09T12:00:00Z","type":"digital"}"#.utf8)
        let product = try JSONDecoder.inttegro.decode(Product.self, from: productData)
        XCTAssertTrue(product.isPublished)
        XCTAssertTrue(product.wasEverPublished)

        let methodData = Data(#"{"active":true,"created_at":"2026-09-09T12:00:00Z","customer_id":"cu_123","fingerprint":"fp_123","id":"pm_123","type":"mobile_money","verified_at":"2026-09-09T12:00:00Z"}"#.utf8)
        let method = try JSONDecoder.inttegro.decode(PaymentMethod.self, from: methodData)
        XCTAssertTrue(method.isVerified)
        XCTAssertTrue(method.isReusable)
    }

    func testWireEnvelopeIsUnwrappedIntoDomainValue() async throws {
        let configuration = URLSessionConfiguration.ephemeral
        configuration.protocolClasses = [MockURLProtocol.self]
        let session = URLSession(configuration: configuration)
        let client = try Client(apiKey: "sk_test_example", session: session)
        let app = try await client.apps.lookup()
        XCTAssertEqual(app.id, "app_test")
    }
}

private final class MockURLProtocol: URLProtocol, @unchecked Sendable {
    override class func canInit(with request: URLRequest) -> Bool { true }
    override class func canonicalRequest(for request: URLRequest) -> URLRequest { request }
    override func startLoading() {
        let body = Data(#"{"app":{"id":"app_test","name":"Test","created_at":"2026-09-07T00:00:00Z","capabilities":{}}}"#.utf8)
        let response = HTTPURLResponse(url: request.url!, statusCode: 200, httpVersion: nil, headerFields: ["Content-Type": "application/json"])!
        client?.urlProtocol(self, didReceive: response, cacheStoragePolicy: .notAllowed)
        client?.urlProtocol(self, didLoad: body)
        client?.urlProtocolDidFinishLoading(self)
    }
    override func stopLoading() {}
}
