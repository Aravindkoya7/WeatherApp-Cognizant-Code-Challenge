import XCTest
@testable import WeatherApp

final class WeatherSearchViewModelTests: XCTestCase {

    func testSearchSuccessPopulatesWeather() async {
        let service = MockWeatherService()
        let persistence = InMemoryPersistenceService()
        let locationService = MockLocationService()
        let viewModel = WeatherSearchViewModel(
            weatherService: service,
            persistenceService: persistence,
            locationService: locationService
        )

        viewModel.city = "Chicago"
        await viewModel.search()

        XCTAssertNotNil(viewModel.weather)
        XCTAssertNil(viewModel.errorMessage)
        XCTAssertFalse(viewModel.isLoading)
        XCTAssertEqual(persistence.lastCity, "Chicago")
    }

    func testSearchEmptyCityShowsError() async {
        let service = MockWeatherService()
        let persistence = InMemoryPersistenceService()
        let locationService = MockLocationService()
        let viewModel = WeatherSearchViewModel(
            weatherService: service,
            persistenceService: persistence,
            locationService: locationService
        )

        viewModel.city = "   "
        await viewModel.search()

        XCTAssertNil(viewModel.weather)
        XCTAssertNotNil(viewModel.errorMessage)
    }
}

// MARK: - Test Doubles

final class MockWeatherService: WeatherServiceProtocol {
    func fetchWeather(forCity city: String) async throws -> WeatherResponse {
        WeatherResponse(
            name: city,
            main: Main(temp: 72, feels_like: 70, humidity: 40),
            weather: [Weather(main: "Clear", description: "clear sky", icon: "01d")]
        )
    }

    func fetchWeather(latitude: Double, longitude: Double) async throws -> WeatherResponse {
        WeatherResponse(
            name: "LocationCity",
            main: Main(temp: 65, feels_like: 63, humidity: 50),
            weather: [Weather(main: "Clouds", description: "few clouds", icon: "02d")]
        )
    }
}

final class InMemoryPersistenceService: PersistenceServiceProtocol {
    var lastCity: String?
}

final class MockLocationService: LocationServiceProtocol {

    var authorizationStatus: CLAuthorizationStatus = .authorizedWhenInUse

    func requestLocationPermission() {
        // no-op
    }

    func requestCurrentLocation() async throws -> CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: 41.8781, longitude: -87.6298) // Chicago
    }
}
