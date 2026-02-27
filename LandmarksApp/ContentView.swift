import SwiftUI
import LandmarksFeature
import LandmarksDomain
import ReservationsFeature
import ReservationsDomain

struct ContentView: View {
    @Environment(\.isReservationsEnabled) private var isReservationsEnabled

    var body: some View {
        TabView {
            Tab("Landmarks", systemImage: "map") {
                NavigationStack {
                    LandmarkListView()
                }
            }

            if isReservationsEnabled {
                Tab("Reservations", systemImage: "calendar") {
                    ReservationsTab()
                }
            }
        }
    }
}

struct ReservationsTab: View {
    @State private var navigationPath = NavigationPath()

    var body: some View {
        NavigationStack(path: $navigationPath) {
            ReservationListView(
                onLandmarkTapped: { landmarkId in
                    navigationPath.append(
                        LandmarkDestination(id: landmarkId)
                    )
                }
            )
            .navigationDestination(for: LandmarkDestination.self) { dest in
                LandmarkDetailView(landmarkId: dest.id)
            }
        }
    }
}

struct LandmarkDestination: Hashable {
    let id: Int
}

extension EnvironmentValues {
    @Entry var isReservationsEnabled: Bool = true
}

#Preview("Full App - Mock Data") {
    ContentView()
        .withServiceEnvironment(.mock)
        .environment(\.reservationService, .mock)
}
