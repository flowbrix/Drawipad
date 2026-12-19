import SwiftUI
import PencilKit

struct ContentView: View {
    @StateObject private var layerManager = LayerManager()
    @State private var toolPicker = PKToolPicker()
    @State private var showingLayerPanel = false

    var body: some View {
        ZStack {
            Color.white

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
        }
        .animation(.easeInOut(duration: 0.25), value: showingLayerPanel)
    }
}
