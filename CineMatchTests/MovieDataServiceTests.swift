//
//  MovieDataServiceTests.swift
//  CineMatchTests
//

import Testing
@testable import CineMatch

struct MovieDataServiceTests {

    @Test func titlesWithIDsKeepsOrderAndSkipsUnknown() async throws {
        let service = MockMovieDataService()

        let titles = try await service.titles(withIDs: [1258, 999_999, 318])

        #expect(titles.map(\.id) == [1258, 318])
    }
}
