import SwiftUI
import LandmarksDomain

public struct LandmarkDetailView: View {
    @Environment(\.landmarkService) private var service
    @State private var landmark: Landmark?

    let landmarkId: Int

    public init(landmarkId: Int) {
        self.landmarkId = landmarkId
    }

    public var body: some View {
        Group {
            if let landmark {
                ScrollView {
                    VStack(alignment: .leading, spacing: 16) {
                        Text(landmark.name)
                            .font(.largeTitle)
                            .fontWeight(.bold)

                        HStack {
                            Text(landmark.park)
                            Spacer()
                            if landmark.isFavorite {
                                Image(systemName: "star.fill")
                                    .foregroundStyle(.yellow)
                            }
                        }
                        .font(.subheadline)
                        .foregroundStyle(.secondary)

                        Divider()

                        Text("About")
                            .font(.title2)
                            .fontWeight(.bold)

                        Text(landmark.description)

                        HStack {
                            Label(landmark.city, systemImage: "mappin.circle")
                            Text(", \(landmark.state)")
                        }
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                    }
                    .padding()
                }
            } else {
                ProgressView()
            }
        }
        .navigationTitle(landmark?.name ?? "Loading...")
        #if os(iOS)
        .navigationBarTitleDisplayMode(.inline)
        #endif
        .task {
            do {
                landmark = try await service.fetchLandmark(landmarkId)
            } catch {
                // handle error
            }
        }
    }
}

#Preview {
    NavigationStack {
        LandmarkDetailView(landmarkId: 1001)
    }
    .environment(\.landmarkService, .mock)
}
