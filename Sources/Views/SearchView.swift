import SwiftUI

struct SearchView: View {

    @StateObject var viewModel: WeatherSearchViewModel

    var body: some View {
        GeometryReader { geometry in
            content
                .padding()
                .frame(
                    width: geometry.size.width,
                    height: geometry.size.height,
                    alignment: .top
                )
        }
    }

    private var content: some View {
        VStack(alignment: .leading, spacing: 16) {
            TextField("Enter US city", text: $viewModel.city)
                .textFieldStyle(.roundedBorder)
                .textInputAutocapitalization(.words)

            HStack {
                Button("Search") {
                    Task { await viewModel.search() }
                }
                .buttonStyle(.borderedProminent)

                Button("Use Current Location") {
                    Task { await viewModel.useCurrentLocation() }
                }
                .buttonStyle(.bordered)
            }

            if viewModel.isLoading {
                ProgressView("Loading…")
            }

            if let weather = viewModel.weather {
                WeatherDetailView(weather: weather)
            }

            if let error = viewModel.errorMessage {
                Text(error)
                    .foregroundColor(.red)
            }

            Spacer()
        }
        .navigationTitle("Weather")
    }
}
