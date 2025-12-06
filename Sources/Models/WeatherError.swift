import Foundation

enum WeatherError: Error {
    case invalidURL
    case serverError
    case decodingError
    case locationNotAvailable
    case permissionDenied
    case unknown
}
