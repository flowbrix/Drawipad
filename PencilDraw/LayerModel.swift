import Foundation
import PencilKit

struct LayerModel: Identifiable {
    let id = UUID()
    var name: String
    var isVisible: Bool = true
    var isLocked: Bool = false
    var drawing: PKDrawing = PKDrawing()

    init(name: String) {
        self.name = name
    }
}
