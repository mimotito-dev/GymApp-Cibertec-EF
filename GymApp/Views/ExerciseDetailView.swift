import SwiftUI

struct ExerciseDetailView: View {
    let exercise: Exercise
    @State private var viewModel = ExerciseDetailViewModel()

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                ExerciseImageView(url: exercise.imageURL, height: 240)
                    .clipShape(RoundedRectangle(cornerRadius: 18))

                VStack(alignment: .leading, spacing: 8) {
                    Text(exercise.name)
                        .font(.title2.bold())
                    Label(exercise.category, systemImage: "tag")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }

                VStack(alignment: .leading, spacing: 8) {
                    Text("Músculos")
                        .font(.headline)
                    if exercise.muscles.isEmpty {
                        Text("No especificados")
                            .foregroundStyle(.secondary)
                    } else {
                        Text(exercise.muscles.joined(separator: ", "))
                            .foregroundStyle(.secondary)
                    }
                }

                VStack(alignment: .leading, spacing: 8) {
                    Text("Descripción")
                        .font(.headline)
                    Text(exercise.summary)
                        .foregroundStyle(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                }

                Button {
                    Task { await viewModel.add(exercise) }
                } label: {
                    Label(viewModel.isSaved ? "En mi rutina" :
                            (viewModel.isSaving ? "Guardando…" : "Agregar a mi rutina"),
                          systemImage: viewModel.isSaved ? "checkmark.circle.fill" : "plus.circle.fill")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .disabled(viewModel.isSaved || viewModel.isSaving)
                .padding(.top, 8)

                if let error = viewModel.errorMessage {
                    Text(error)
                        .font(.footnote)
                        .foregroundStyle(.red)
                }
            }
            .padding()
        }
        .navigationTitle("Detalle")
        .navigationBarTitleDisplayMode(.inline)
        .task {
            await viewModel.checkSaved(exercise)
        }
    }
}
