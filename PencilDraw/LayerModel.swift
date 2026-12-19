import Foundation
import PencilKit

struct LayerModel: Identifiable {
    let id: UUID
    var name: String
    var isVisible: Bool = true
    var isLocked: Bool = false
    var drawing: PKDrawing = PKDrawing()

    init(id: UUID = UUID(), name: String) {
        self.id = id
        self.name = name
    }
}
