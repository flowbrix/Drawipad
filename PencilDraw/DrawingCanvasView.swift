import SwiftUI
import PencilKit

struct DrawingCanvasView: UIViewRepresentable {
    let layerId: UUID
    @Binding var drawing: PKDrawing
    let isActive: Bool
    let isVisible: Bool
    let toolPicker: PKToolPicker

    func makeUIView(context: Context) -> PKCanvasView {
        let canvasView = PKCanvasView()
        canvasView.drawingPolicy = .anyInput
        canvasView.backgroundColor = .clear
        canvasView.isOpaque = false
        canvasView.tool = PKInkingTool(.pen, color: .black, width: 5)
        canvasView.delegate = context.coordinator
        canvasView.drawing = drawing
        return canvasView
    }

    func updateUIView(_ canvasView: PKCanvasView, context: Context) {
        if canvasView.drawing != drawing {
            canvasView.drawing = drawing
        }

        canvasView.isHidden = !isVisible
        canvasView.isUserInteractionEnabled = isActive

        if isActive {
            if !canvasView.isFirstResponder {
                toolPicker.setVisible(true, forFirstResponder: canvasView)
                toolPicker.addObserver(canvasView)
                canvasView.becomeFirstResponder()
            }
        } else {
            if canvasView.isFirstResponder {
                canvasView.resignFirstResponder()
            }
            toolPicker.removeObserver(canvasView)
        }
    }

    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }

    class Coordinator: NSObject, PKCanvasViewDelegate {
        var parent: DrawingCanvasView

        init(_ parent: DrawingCanvasView) {
            self.parent = parent
        }

        func canvasViewDrawingDidChange(_ canvasView: PKCanvasView) {
            parent.drawing = canvasView.drawing
        }
    }
}
