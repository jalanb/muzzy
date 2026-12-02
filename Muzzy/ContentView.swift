import SwiftUI

struct ContentView: View {
    let tracks = Track.loadAll()

    var body: some View {
        GeometryReader { screen in
            ZStack {
                Color.black
                ForEach(tracks) { track in
                    Circle()
                        .fill(Color(hue: track.hue, saturation: track.saturation, brightness: track.brightness))
                        .frame(width: 140, height: 140)
                        .blur(radius: 30)
                        .opacity(0.8)
                        // The map: left to right is hue, bottom to top is brightness.
                        .position(x: track.hue * screen.size.width,
                                  y: (1 - track.brightness) * screen.size.height)
                }
            }
        }
        .ignoresSafeArea()
    }
}
