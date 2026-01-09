//
//  GoKartTests.swift
//  GoKartTests
//
//  Created by Naresh Kumar    on 07/01/26.
//

import XCTest
@testable import GoKart

@MainActor
final class GoKartTests: XCTestCase {
    
    var cartViewModel: CartViewModel!
    
    func makeMockSession() -> URLSession {
        let config = URLSessionConfiguration.ephemeral
        config.protocolClasses = [MockURLProtocol.self]
        return URLSession(configuration: config)
    }


    override func setUpWithError() throws {
        // Put setup code here. This method is called before the invocation of each test method in the class.
        cartViewModel = CartViewModel()
    }

    override func tearDownWithError() throws {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
    }

    func testAddSameProduct_IncreasesQuantity() {
        let product = Product.mock

        cartViewModel.addToCart(product: product)
        cartViewModel.addToCart(product: product)

        XCTAssertEqual(cartViewModel.items.count, 1)
        XCTAssertEqual(cartViewModel.items.first?.quantity, 2)
    }

    func testRemoveItem_RemovesFromCart() {
        let product = Product.mock

        cartViewModel.addToCart(product: product)
        XCTAssertEqual(cartViewModel.items.count, 1)

        let cartItem = cartViewModel.items.first!
        cartViewModel.remove(item: cartItem)

        XCTAssertEqual(cartViewModel.items.count, 0)
    }
    
    func testItem_TotalCost(){
        let product = Product.mock
        
        cartViewModel.addToCart(product: product)
        cartViewModel.addToCart(product: product)
        let total = cartViewModel.totalPrice
        XCTAssertEqual(total, 998)
    }
    
    func testFetchProducts_WhenStatusCode200_ReturnsProducts() async throws {

            // Arrange
            let json = """
            {
              "products": [],
              "total": 0,
              "skip": 0,
              "limit": 30
            }
            """.data(using: .utf8)!

            MockURLProtocol.mockData = json
            MockURLProtocol.mockResponse = HTTPURLResponse(
                url: URL(string: "https://dummyjson.com/products")!,
                statusCode: 200,
                httpVersion: nil,
                headerFields: nil
            )

            let session = makeMockSession()

            // Act
            let response = try await ProductService.fetchProducts(session: session)

            // Assert
            XCTAssertEqual(response.products.count, 30)
        }
    
    func testFetchData_ReturnsSuccess() {
        let expectation = XCTestExpectation(description: "Fetch data")

        cartViewModel.fetchData { result in
            XCTAssertEqual(result, "Success")
            expectation.fulfill()
        }

        wait(for: [expectation], timeout: 8)
    }
    
    func testOddOrEven_WithMultipleInputs() {
        let testCases: [(input: Int, expected: String)] = [
            (2, "EVEN"),
            (3, "ODD"),
            (10, "EVEN"),
            (7, "ODD")
        ]

        for test in testCases {
            let result = cartViewModel.oddOrEven(num: test.input)
            XCTAssertEqual(result, test.expected, "Failed for input \(test.input)")
        }
    }



    func testPerformanceExample() throws {
        // This is an example of a performance test case.
        measure {
            // Put the code you want to measure the time of here.
        }
    }

}
