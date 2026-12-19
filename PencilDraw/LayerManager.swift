import Foundation
import PencilKit
import SwiftUI

class LayerManager: ObservableObject {
    @Published var layers: [LayerModel] = []
    @Published var activeLayerId: UUID?

    private let maxLayers = 10

    init() {
        addLayer(named: "Calque 1")
    }

    var activeLayer: LayerModel? {
        layers.first { $0.id == activeLayerId }
    }

    var activeLayerIndex: Int {
        layers.firstIndex { $0.id == activeLayerId } ?? 0
    }

    func addLayer(named name: String? = nil) {
        guard layers.count < maxLayers else { return }
        let layerName = name ?? "Calque \(layers.count + 1)"
        let newLayer = LayerModel(name: layerName)
        layers.append(newLayer)
        activeLayerId = newLayer.id
    }

    func deleteLayer(id: UUID) {
        guard layers.count > 1 else { return }
        layers.removeAll { $0.id == id }
        if activeLayerId == id {
            activeLayerId = layers.last?.id
        }
    }

    func toggleVisibility(id: UUID) {
        if let index = layers.firstIndex(where: { $0.id == id }) {
            layers[index].isVisible.toggle()
        }
    }

    func toggleLock(id: UUID) {
        if let index = layers.firstIndex(where: { $0.id == id }) {
            layers[index].isLocked.toggle()
        }
    }

    func selectLayer(id: UUID) {
        activeLayerId = id
    }

    func moveLayerUp(id: UUID) {
        guard let index = layers.firstIndex(where: { $0.id == id }),
              index < layers.count - 1 else { return }
        layers.swapAt(index, index + 1)
    }

    func moveLayerDown(id: UUID) {
        guard let index = layers.firstIndex(where: { $0.id == id }),
              index > 0 else { return }
        layers.swapAt(index, index - 1)
    }

    func updateDrawing(_ drawing: PKDrawing, forLayerId id: UUID) {
        if let index = layers.firstIndex(where: { $0.id == id }) {
            layers[index].drawing = drawing
        }
    }

    func clearActiveLayer() {
        guard let id = activeLayerId else { return }
        updateDrawing(PKDrawing(), forLayerId: id)
    }

    // MARK: - Project Loading

    func loadProject(layers newLayers: [LayerModel]) {
        layers = newLayers
        activeLayerId = layers.first?.id
        if layers.isEmpty {
            addLayer(named: "Calque 1")
        }
    }

    func resetProject() {
        layers = []
        addLayer(named: "Calque 1")
    }
}
