import Foundation
import PencilKit
import UIKit

class ExportManager {

    static func compositeImage(layers: [LayerModel], size: CGSize) -> UIImage? {
        let renderer = UIGraphicsImageRenderer(size: size)
        return renderer.image { context in
            UIColor.white.setFill()
            context.fill(CGRect(origin: .zero, size: size))

            for layer in layers where layer.isVisible {
                let rect = CGRect(origin: .zero, size: size)
                let image = layer.drawing.image(from: layer.drawing.bounds, scale: UIScreen.main.scale)
                image.draw(in: rect)
            }
        }
    }

    static func compositeImage(layers: [LayerModel], canvasSize: CGSize, exportSize: CGSize) -> UIImage? {
        let renderer = UIGraphicsImageRenderer(size: exportSize)
        return renderer.image { context in
            UIColor.white.setFill()
            context.fill(CGRect(origin: .zero, size: exportSize))

            let scaleX = exportSize.width / canvasSize.width
            let scaleY = exportSize.height / canvasSize.height
            let scale = min(scaleX, scaleY)

            let scaledWidth = canvasSize.width * scale
            let scaledHeight = canvasSize.height * scale
            let offsetX = (exportSize.width - scaledWidth) / 2
            let offsetY = (exportSize.height - scaledHeight) / 2
            let targetRect = CGRect(x: offsetX, y: offsetY, width: scaledWidth, height: scaledHeight)

            for layer in layers where layer.isVisible {
                let image = layer.drawing.image(from: layer.drawing.bounds, scale: UIScreen.main.scale)
                image.draw(in: targetRect)
            }
        }
    }

    static func exportPNG(layers: [LayerModel], canvasSize: CGSize, size: CGSize = CGSize(width: 2048, height: 2048)) -> URL? {
        guard let image = compositeImage(layers: layers, canvasSize: canvasSize, exportSize: size),
              let data = image.pngData() else { return nil }

        let tempDir = FileManager.default.temporaryDirectory
        let file = tempDir.appendingPathComponent("dessin_\(UUID().uuidString).png")
        try? data.write(to: file)
        return file
    }

    static func exportPDF(layers: [LayerModel], canvasSize: CGSize, pageSize: CGSize = CGSize(width: 595, height: 842)) -> URL? {
        let pdfMeta = [kCGPDFContextTitle: "Dessin PencilDraw"]
        let format = UIGraphicsPDFRendererFormat()
        format.documentInfo = pdfMeta as [String: Any]

        let renderer = UIGraphicsPDFRenderer(bounds: CGRect(origin: .zero, size: pageSize), format: format)
        let tempDir = FileManager.default.temporaryDirectory
        let file = tempDir.appendingPathComponent("dessin_\(UUID().uuidString).pdf")

        do {
            try renderer.writePDF(to: file) { context in
                context.beginPage()

                UIColor.white.setFill()
                context.fill(CGRect(origin: .zero, size: pageSize))

                let scaleX = pageSize.width / canvasSize.width
                let scaleY = pageSize.height / canvasSize.height
                let scale = min(scaleX, scaleY) * 0.9

                let scaledWidth = canvasSize.width * scale
                let scaledHeight = canvasSize.height * scale
                let offsetX = (pageSize.width - scaledWidth) / 2
                let offsetY = (pageSize.height - scaledHeight) / 2
                let targetRect = CGRect(x: offsetX, y: offsetY, width: scaledWidth, height: scaledHeight)

                for layer in layers where layer.isVisible {
                    let image = layer.drawing.image(from: layer.drawing.bounds, scale: UIScreen.main.scale)
                    image.draw(in: targetRect)
                }
            }
            return file
        } catch {
            return nil
        }
    }
}
