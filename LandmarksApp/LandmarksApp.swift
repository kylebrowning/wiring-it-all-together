import SwiftUI
import LandmarksDomain
import LandmarksFeature
import ReservationsDomain
import ReservationsFeature
import Toolkit

@main
struct LandmarksApp: App {
    let services: ServiceEnvironment = .live(
        client: .default,
        baseURL: URL(string: "https://api.example.com")!
    )

    var body: some Scene {
        WindowGroup {
            ContentView()
                .withServiceEnvironment(services)
                .environment(
                    \.reservationService,
                    .live(
                        client: .default,
                        baseURL: URL(string: "https://api.example.com")!
                    )
                )
        }
    }
}
