import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            ExercisesView()
                .tabItem {
                    Label("Ejercicios", systemImage: "dumbbell")
                }

            RoutineView()
                .tabItem {
                    Label("Mi rutina", systemImage: "list.bullet.clipboard")
                }
        }
        .tint(.green)
    }
}

#Preview {
    ContentView()
}
