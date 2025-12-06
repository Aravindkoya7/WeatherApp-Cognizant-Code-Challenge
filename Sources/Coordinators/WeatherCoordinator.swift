import UIKit
import SwiftUI

final class WeatherCoordinator {

    private let navigationController: UINavigationController
    private let weatherService: WeatherServiceProtocol
    private let persistenceService: PersistenceServiceProtocol
    private let locationService: LocationServiceProtocol

    init(
        navigationController: UINavigationController,
        weatherService: WeatherServiceProtocol,
        persistenceService: PersistenceServiceProtocol,
        locationService: LocationServiceProtocol
    ) {
        self.navigationController = navigationController
        self.weatherService = weatherService
        self.persistenceService = persistenceService
        self.locationService = locationService
    }

    func start() {
        let viewModel = WeatherSearchViewModel(
            weatherService: weatherService,
            persistenceService: persistenceService,
            locationService: locationService
        )
        let rootView = SearchView(viewModel: viewModel)
        let hostingController = UIHostingController(rootView: rootView)
        hostingController.title = "Weather"
        navigationController.viewControllers = [hostingController]
    }
}
