import Foundation
import PencilKit
import UIKit

struct ProjectMetadata: Codable, Identifiable {
    let id: UUID
    var name: String
    var createdAt: Date
    var modifiedAt: Date
    var layerCount: Int

    init(id: UUID = UUID(), name: String, layerCount: Int) {
        self.id = id
        self.name = name
        self.createdAt = Date()
        self.modifiedAt = Date()
        self.layerCount = layerCount
    }
}

struct SavedLayer: Codable {
    let id: UUID
    var name: String
    var isVisible: Bool
    var isLocked: Bool
    var drawingData: Data
}

struct SavedProject: Codable {
    var metadata: ProjectMetadata
    var layers: [SavedLayer]
    var coloringPageId: String?
    var tracingImageData: Data?
    var tracingOpacity: Double
}
