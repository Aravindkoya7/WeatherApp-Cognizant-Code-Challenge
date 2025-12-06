import UIKit

final class AppCoordinator {

    private let window: UIWindow

    // Shared services (injected into child coordinators / view models)
    private lazy var weatherService: WeatherServiceProtocol = WeatherService(apiKey: "f4a914bf9a03464cc3d2856319c93c61")
    private lazy var persistenceService: PersistenceServiceProtocol = PersistenceService()
    private lazy var locationService: LocationServiceProtocol = LocationService()

    init(window: UIWindow) {
        self.window = window
    }

    func start() {
        let navigationController = UINavigationController()
        navigationController.navigationBar.prefersLargeTitles = true

        let weatherCoordinator = WeatherCoordinator(
            navigationController: navigationController,
            weatherService: weatherService,
            persistenceService: persistenceService,
            locationService: locationService
        )
        weatherCoordinator.start()

        window.rootViewController = navigationController
        window.makeKeyAndVisible()
    }
}
