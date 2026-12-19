import SwiftUI

struct ExercisesView: View {
    @State private var viewModel = ExercisesViewModel()

    private let columns = [GridItem(.flexible()), GridItem(.flexible())]

    var body: some View {
        NavigationStack {
            VStack(spacing: 12) {
                Picker("Categoría", selection: $viewModel.selectedCategory) {
                    ForEach(ExerciseCategory.allCases) { category in
                        Text(category.title).tag(category)
                    }
                }
                .pickerStyle(.menu)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal)

                content
            }
            .navigationTitle("Ejercicios")
            .task {
                await viewModel.loadExercises()
            }
            .onChange(of: viewModel.selectedCategory) { _, category in
                Task { await viewModel.loadExercises() }
            }
        }
    }

    @ViewBuilder
    private var content: some View {
        switch viewModel.state {
        case .loading:
            VStack(spacing: 12) {
                ProgressView()
                Text("Cargando ejercicios…")
                    .foregroundStyle(.secondary)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        case .error(let message):
            ContentUnavailableView {
                Label("No se pudieron cargar los ejercicios", systemImage: "wifi.exclamationmark")
            } description: {
                Text(message)
            } actions: {
                Button("Reintentar") {
                    Task { await viewModel.retry() }
                }
                .buttonStyle(.borderedProminent)
            }
        case .loaded(let exercises):
            if exercises.isEmpty {
                ContentUnavailableView("No hay ejercicios", systemImage: "dumbbell",
                                       description: Text("Prueba con otra categoría."))
            } else {
                ScrollView {
                    LazyVGrid(columns: columns, spacing: 14) {
                        ForEach(exercises) { exercise in
                            NavigationLink(value: exercise) {
                                ExerciseCardView(exercise: exercise)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding()
                }
                .navigationDestination(for: Exercise.self) { exercise in
                    ExerciseDetailView(exercise: exercise)
                }
            }
        }
    }
}

private struct ExerciseCardView: View {
    let exercise: Exercise

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            ExerciseImageView(url: exercise.imageURL, height: 125)
                .clipShape(RoundedRectangle(cornerRadius: 12))
            Text(exercise.name)
                .font(.headline)
                .foregroundStyle(.primary)
                .lineLimit(2)
                .multilineTextAlignment(.leading)
            Text(exercise.category)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .padding(10)
        .background(Color(.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}
