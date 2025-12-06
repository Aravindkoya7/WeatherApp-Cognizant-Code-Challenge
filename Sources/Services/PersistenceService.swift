import Foundation

protocol PersistenceServiceProtocol {
    var lastCity: String? { get set }
}

final class PersistenceService: PersistenceServiceProtocol {

    private let key = "lastCity"

    var lastCity: String? {
        get { UserDefaults.standard.string(forKey: key) }
        set { UserDefaults.standard.setValue(newValue, forKey: key) }
    }
}
