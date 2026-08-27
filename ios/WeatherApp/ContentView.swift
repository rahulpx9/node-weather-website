import SwiftUI

struct ContentView: View {
    @State private var city = "San Francisco"
    @State private var temperatureCelsius = 18

    var body: some View {
        VStack(spacing: 12) {
            Text(city)
                .font(.title)
            Text("\(temperatureCelsius)°C")
                .font(.system(size: 48, weight: .bold))
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
