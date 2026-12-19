import SwiftUI
import PencilKit

struct GalleryView: View {
    @ObservedObject var projectManager: ProjectManager
    @Binding var isShowing: Bool
    let onLoadProject: (UUID) -> Void

    @State private var projectToDelete: ProjectMetadata?
    @State private var showingDeleteAlert = false

    private let columns = [
        GridItem(.adaptive(minimum: 160), spacing: 16)
    ]

    var body: some View {
        NavigationView {
            ScrollView {
                if projectManager.savedProjects.isEmpty {
                    VStack(spacing: 20) {
                        Image(systemName: "folder.open")
                            .font(.system(size: 64))
                            .foregroundColor(.gray)
                        Text("Aucun dessin sauvegardé")
                            .font(.system(size: 20, weight: .medium, design: .rounded))
                            .foregroundColor(.gray)
                        Text("Dessinez quelque chose puis appuyez sur \"Sauvegarder\"")
                            .font(.system(size: 16, design: .rounded))
                            .foregroundColor(.gray)
                            .multilineTextAlignment(.center)
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .padding(.top, 100)
                } else {
                    LazyVGrid(columns: columns, spacing: 16) {
                        ForEach(projectManager.savedProjects) { project in
                            ProjectCardView(
                                project: project,
                                thumbnail: projectManager.loadThumbnail(for: project.id),
                                onTap: {
                                    onLoadProject(project.id)
                                    isShowing = false
                                },
                                onDelete: {
                                    projectToDelete = project
                                    showingDeleteAlert = true
                                }
                            )
                        }
                    }
                    .padding()
                }
            }
            .navigationTitle("Mes Dessins")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Fermer") {
                        isShowing = false
                    }
                }
            }
        }
        .alert("Supprimer ce dessin ?", isPresented: $showingDeleteAlert) {
            Button("Annuler", role: .cancel) {}
            Button("Supprimer", role: .destructive) {
                if let project = projectToDelete {
                    projectManager.deleteProject(id: project.id)
                }
            }
        } message: {
            Text("Cette action est irréversible.")
        }
        .onAppear {
            projectManager.loadAllProjects()
        }
    }
}

struct ProjectCardView: View {
    let project: ProjectMetadata
    let thumbnail: UIImage?
    let onTap: () -> Void
    let onDelete: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color(.systemGray6))
                    .frame(height: 160)

                if let thumbnail = thumbnail {
                    Image(uiImage: thumbnail)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(height: 160)
                        .cornerRadius(12)
                } else {
                    Image(systemName: "photo")
                        .font(.system(size: 40))
                        .foregroundColor(.gray)
                }
            }

            Text(project.name)
                .font(.system(size: 16, weight: .semibold, design: .rounded))
                .lineLimit(1)

            HStack {
                Text("\(project.layerCount) calque\(project.layerCount > 1 ? "s" : "")")
                    .font(.system(size: 12, design: .rounded))
                    .foregroundColor(.gray)
                Spacer()
                Text(project.modifiedAt, style: .date)
                    .font(.system(size: 12, design: .rounded))
                    .foregroundColor(.gray)
            }
        }
        .padding(12)
        .background(Color(.systemBackground))
        .cornerRadius(16)
        .shadow(color: .black.opacity(0.1), radius: 4, x: 0, y: 2)
        .onTapGesture(perform: onTap)
        .contextMenu {
            Button(role: .destructive, action: onDelete) {
                Label("Supprimer", systemImage: "trash")
            }
        }
    }
}
