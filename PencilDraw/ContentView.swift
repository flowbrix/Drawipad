import SwiftUI
import PencilKit
import PhotosUI

struct ContentView: View {
    @StateObject private var layerManager = LayerManager()
    @StateObject private var projectManager = ProjectManager()
    @State private var toolPicker = PKToolPicker()

    @State private var showingLayerPanel = false
    @State private var showingGallery = false
    @State private var showingColoringPages = false
    @State private var showingSaveDialog = false
    @State private var showingExportSheet = false
    @State private var showingImagePicker = false
    @State private var showingNewProjectConfirm = false

    @State private var projectName = ""
    @State private var currentProjectId: UUID?

    @State private var backgroundImage: UIImage?
    @State private var backgroundOpacity: Double = 1.0
    @State private var currentColoringPageId: String?

    @State private var exportItems: [Any] = []
    @State private var selectedImage: UIImage?
    @State private var showingExportOptions = false

    @State private var canvasSize: CGSize = .zero

    var body: some View {
        GeometryReader { geometry in
            ZStack {
                Color.white

                Color.clear
                    .onAppear { canvasSize = geometry.size }
                    .onChange(of: geometry.size) { newSize in canvasSize = newSize }

                if let bgImage = backgroundImage {
                    Image(uiImage: bgImage)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .opacity(backgroundOpacity)
                        .frame(width: geometry.size.width, height: geometry.size.height)
                }

                ForEach(layerManager.layers) { layer in
                    DrawingCanvasView(
                        layerId: layer.id,
                        drawing: Binding(
                            get: {
                                layerManager.layers.first { $0.id == layer.id }?.drawing ?? PKDrawing()
                            },
                            set: { newDrawing in
                                layerManager.updateDrawing(newDrawing, forLayerId: layer.id)
                            }
                        ),
                        isActive: layer.id == layerManager.activeLayerId && !layer.isLocked,
                        isVisible: layer.isVisible,
                        toolPicker: toolPicker
                    )
                }

                VStack {
                    TopToolbarView(
                        onGallery: { showingGallery = true },
                        onBackgrounds: { showingColoringPages = true },
                        onSave: {
                            projectName = currentProjectId != nil ? projectName : "Mon dessin"
                            showingSaveDialog = true
                        },
                        onExport: { showingExportOptions = true },
                        onNew: { showingNewProjectConfirm = true }
                    )

                    Spacer()

                    ToolbarView(
                        layerManager: layerManager,
                        showingLayerPanel: $showingLayerPanel,
                        onClearLayer: { layerManager.clearActiveLayer() }
                    )
                }

                if showingLayerPanel {
                    Color.black.opacity(0.3)
                        .ignoresSafeArea()
                        .onTapGesture { showingLayerPanel = false }

                    LayerPanelView(
                        layerManager: layerManager,
                        isShowing: $showingLayerPanel
                    )
                    .transition(.move(edge: .trailing))
                }

                if showingSaveDialog {
                    SaveProjectDialog(
                        isShowing: $showingSaveDialog,
                        projectName: $projectName,
                        onSave: { saveCurrentProject() }
                    )
                }
            }
            .animation(.easeInOut(duration: 0.25), value: showingLayerPanel)
        }
        .sheet(isPresented: $showingGallery) {
            GalleryView(
                projectManager: projectManager,
                isShowing: $showingGallery,
                onLoadProject: { projectId in
                    loadProject(projectId)
                }
            )
        }
        .sheet(isPresented: $showingColoringPages) {
            ColoringPagesView(
                isShowing: $showingColoringPages,
                onSelectPage: { page in
                    setColoringPage(page)
                },
                onSelectTracingImage: {
                    showingImagePicker = true
                },
                onClearBackground: {
                    backgroundImage = nil
                    currentColoringPageId = nil
                    backgroundOpacity = 1.0
                }
            )
        }
        .sheet(isPresented: $showingExportSheet) {
            ShareSheet(items: exportItems)
        }
        .sheet(isPresented: $showingImagePicker) {
            ImagePicker(selectedImage: $selectedImage)
        }
        .alert("Nouveau dessin ?", isPresented: $showingNewProjectConfirm) {
            Button("Annuler", role: .cancel) {}
            Button("Nouveau", role: .destructive) {
                newProject()
            }
        } message: {
            Text("Le dessin actuel non sauvegardé sera perdu.")
        }
        .confirmationDialog("Exporter le dessin", isPresented: $showingExportOptions) {
            Button("Image PNG") {
                exportPNG(canvasSize: canvasSize)
            }
            Button("Document PDF") {
                exportPDF(canvasSize: canvasSize)
            }
            Button("Annuler", role: .cancel) {}
        }
        .onChange(of: selectedImage) { newImage in
            if let image = newImage {
                backgroundImage = image
                backgroundOpacity = 0.3
                currentColoringPageId = nil
            }
        }
    }

    // MARK: - Actions

    private func setColoringPage(_ page: ColoringPage) {
        currentColoringPageId = page.id
        backgroundImage = page.image(size: CGSize(width: 2048, height: 2048))
        backgroundOpacity = 1.0
    }

    private func saveCurrentProject() {
        guard !projectName.isEmpty else { return }
        let tracingData = backgroundOpacity < 1.0 && currentColoringPageId == nil
            ? backgroundImage?.pngData()
            : nil

        if let id = projectManager.saveProject(
            id: currentProjectId,
            name: projectName,
            layers: layerManager.layers,
            coloringPageId: currentColoringPageId,
            tracingImageData: tracingData,
            tracingOpacity: backgroundOpacity
        ) {
            currentProjectId = id
        }
    }

    private func loadProject(_ projectId: UUID) {
        guard let project = projectManager.loadProject(id: projectId) else { return }

        let loadedLayers = projectManager.loadLayers(for: projectId)
        layerManager.loadProject(layers: loadedLayers)

        currentProjectId = projectId
        projectName = project.metadata.name
        currentColoringPageId = project.coloringPageId

        if let coloringId = project.coloringPageId,
           let page = ColoringPages.page(byId: coloringId) {
            backgroundImage = page.image(size: CGSize(width: 2048, height: 2048))
            backgroundOpacity = 1.0
        } else if let tracingData = project.tracingImageData,
                  let image = UIImage(data: tracingData) {
            backgroundImage = image
            backgroundOpacity = project.tracingOpacity
        } else {
            backgroundImage = nil
            backgroundOpacity = 1.0
        }
    }

    private func newProject() {
        layerManager.resetProject()
        currentProjectId = nil
        projectName = ""
        backgroundImage = nil
        currentColoringPageId = nil
        backgroundOpacity = 1.0
    }

    private func exportPNG(canvasSize: CGSize) {
        let size = canvasSize == .zero ? CGSize(width: 2048, height: 2048) : canvasSize
        if let url = ExportManager.exportPNG(layers: layerManager.layers, canvasSize: size) {
            exportItems = [url]
            showingExportSheet = true
        }
    }

    private func exportPDF(canvasSize: CGSize) {
        let size = canvasSize == .zero ? CGSize(width: 2048, height: 2048) : canvasSize
        if let url = ExportManager.exportPDF(layers: layerManager.layers, canvasSize: size) {
            exportItems = [url]
            showingExportSheet = true
        }
    }
}
