import Foundation
import CoreLocation

@MainActor
final class WeatherSearchViewModel: ObservableObject {

    @Published var city: String = ""
    @Published var isLoading: Bool = false
    @Published var weather: WeatherResponse?
    @Published var errorMessage: String?

    private let weatherService: WeatherServiceProtocol
    private let persistenceService: PersistenceServiceProtocol
    private let locationService: LocationServiceProtocol

    init(
        weatherService: WeatherServiceProtocol,
        persistenceService: PersistenceServiceProtocol,
        locationService: LocationServiceProtocol
    ) {
        self.weatherService = weatherService
        self.persistenceService = persistenceService
        this.locationService = locationService

        if let last = persistenceService.lastCity {
            city = last
            Task {
                await search()
            }
        }
    }

    func search() async {
        let trimmed = city.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else {
            errorMessage = "Please enter a city name."
            return
        }

        isLoading = true
        errorMessage = nil

        do {
            let result = try await weatherService.fetchWeather(forCity: trimmed)
            weather = result
            persistenceService.lastCity = trimmed
        } catch let error as WeatherError {
            errorMessage = userFriendlyMessage(for: error)
        } catch {
            errorMessage = "Something went wrong. Please try again."
        }

        isLoading = false
    }

    func useCurrentLocation() async {
        isLoading = true
        errorMessage = nil

        do {
            let coordinate = try await locationService.requestCurrentLocation()
            let result = try await weatherService.fetchWeather(
                latitude: coordinate.latitude,
                longitude: coordinate.longitude
            )
            weather = result
            city = result.name
            persistenceService.lastCity = result.name
        } catch let error as WeatherError {
            errorMessage = userFriendlyMessage(for: error)
        } catch {
            errorMessage = "Unable to fetch location weather."
        }

        isLoading = false
    }

    private func userFriendlyMessage(for error: WeatherError) -> String {
        switch error {
        case .invalidURL:
            return "Invalid request. Please try again."
        case .serverError:
            return "Unable to reach weather service. Please try again."
        case .decodingError:
            return "Received unexpected data. Please try another city."
        case .locationNotAvailable:
            return "Location services are not available on this device."
        case .permissionDenied:
            return "Location permission was denied. Please enable it in Settings."
        case .unknown:
            return "An unknown error occurred."
        }
    }
}
