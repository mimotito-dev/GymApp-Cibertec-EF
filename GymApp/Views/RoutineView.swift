import SwiftUI

struct RoutineView: View {
    @State private var viewModel = RoutineViewModel()

    var body: some View {
        NavigationStack {
            Group {
                if let error = viewModel.errorMessage {
                    ContentUnavailableView("No se pudo cargar tu rutina",
                                           systemImage: "exclamationmark.triangle",
                                           description: Text(error))
                } else if viewModel.items.isEmpty {
                    ContentUnavailableView("Tu rutina está vacía",
                                           systemImage: "dumbbell",
                                           description: Text("Agrega ejercicios desde la pestaña Ejercicios."))
                } else {
                    List(viewModel.items) { item in
                        HStack(spacing: 14) {
                            RoutineImage(urlString: item.imageURL)
                            VStack(alignment: .leading, spacing: 5) {
                                Text(item.name)
                                    .font(.headline)
                                Text(item.category)
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                                Text(item.addedAt, style: .date)
                                    .font(.caption)
                                    .foregroundStyle(.tertiary)
                            }
                        }
                        .padding(.vertical, 5)
                    }
                    .listStyle(.insetGrouped)
                }
            }
            .navigationTitle("Mi rutina")
            .onAppear { viewModel.startListening() }
            .onDisappear { viewModel.stopListening() }
        }
    }
}

private struct RoutineImage: View {
    let urlString: String?

    var body: some View {
        if let urlString, let url = URL(string: urlString) {
            AsyncImage(url: url) { image in
                image.resizable().scaledToFill()
            } placeholder: {
                Image(systemName: "dumbbell")
                    .foregroundStyle(.secondary)
            }
            .frame(width: 64, height: 64)
            .clipShape(RoundedRectangle(cornerRadius: 10))
        } else {
            Image(systemName: "dumbbell")
                .font(.title2)
                .frame(width: 64, height: 64)
                .background(Color(.secondarySystemBackground))
                .clipShape(RoundedRectangle(cornerRadius: 10))
        }
    }
}
