import SwiftUI

struct WeatherDetailView: View {

    let weather: WeatherResponse

    var body: some View {
        VStack(spacing: 8) {
            Text(weather.name)
                .font(.title)
                .bold()

            Text("\(Int(weather.main.temp))°F")
                .font(.system(size: 48, weight: .medium))

            if let condition = weather.weather.first {
                Text(condition.description.capitalized)
                    .font(.subheadline)
            }

            HStack(spacing: 16) {
                VStack(alignment: .leading) {
                    Text("Feels like")
                        .font(.caption)
                    Text("\(Int(weather.main.feels_like))°F")
                        .font(.body)
                }
                VStack(alignment: .leading) {
                    Text("Humidity")
                        .font(.caption)
                    Text("\(weather.main.humidity)%")
                        .font(.body)
                }
            }
            .padding(.top, 8)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .accessibilityElement(children: .combine)
    }
}
