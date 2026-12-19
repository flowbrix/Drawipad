import Foundation

import PencilKit
import SwiftUI
import UIKit

class ProjectManager: ObservableObject {
    @Published var savedProjects: [ProjectMetadata] = []

    private let fileManager = FileManager.default

    private var projectsDirectory: URL {
        let docs = fileManager.urls(for: .documentDirectory, in: .userDomainMask)[0]
        let dir = docs.appendingPathComponent("Projects", isDirectory: true)
        if !fileManager.fileExists(atPath: dir.path) {
            try? fileManager.createDirectory(at: dir, withIntermediateDirectories: true)
        }
        return dir
    }

    private func projectDirectory(for id: UUID) -> URL {
        projectsDirectory.appendingPathComponent(id.uuidString, isDirectory: true)
    }

    // MARK: - Save

    func saveProject(
        id: UUID? = nil,
        name: String,
        layers: [LayerModel],
        coloringPageId: String? = nil,
        tracingImageData: Data? = nil,
        tracingOpacity: Double = 0.3
    ) -> UUID? {
        let projectId = id ?? UUID()
        let dir = projectDirectory(for: projectId)

        try? fileManager.createDirectory(at: dir, withIntermediateDirectories: true)

        var savedLayers: [SavedLayer] = []
        let layersDir = dir.appendingPathComponent("layers", isDirectory: true)
        try? fileManager.createDirectory(at: layersDir, withIntermediateDirectories: true)

        for layer in layers {
            let layerFile = layersDir.appendingPathComponent("\(layer.id.uuidString).pkdrawing")
            let data = layer.drawing.dataRepresentation()
            try? data.write(to: layerFile)
            savedLayers.append(SavedLayer(
                id: layer.id,
                name: layer.name,
                isVisible: layer.isVisible,
                isLocked: layer.isLocked,
                drawingData: data
            ))
        }

        var metadata: ProjectMetadata
        if let existing = loadProject(id: projectId)?.metadata {
            metadata = ProjectMetadata(id: projectId, name: name, layerCount: layers.count)
            metadata.createdAt = existing.createdAt
            metadata.modifiedAt = Date()
        } else {
            metadata = ProjectMetadata(id: projectId, name: name, layerCount: layers.count)
        }

        let project = SavedProject(
            metadata: metadata,
            layers: savedLayers,
            coloringPageId: coloringPageId,
            tracingImageData: tracingImageData,
            tracingOpacity: tracingOpacity
        )

        let metadataFile = dir.appendingPathComponent("project.json")
        if let encoded = try? JSONEncoder().encode(project) {
            try? encoded.write(to: metadataFile)
        }

        if let thumbnail = ExportManager.compositeImage(layers: layers, size: CGSize(width: 300, height: 300)) {
            let thumbFile = dir.appendingPathComponent("thumbnail.png")
            if let pngData = thumbnail.pngData() {
                try? pngData.write(to: thumbFile)
            }
        }

        loadAllProjects()
        return projectId
    }

    // MARK: - Load

    func loadProject(id: UUID) -> SavedProject? {
        let dir = projectDirectory(for: id)
        let metadataFile = dir.appendingPathComponent("project.json")
        guard let data = try? Data(contentsOf: metadataFile),
              let project = try? JSONDecoder().decode(SavedProject.self, from: data) else {
            return nil
        }
        return project
    }

    func loadLayers(for projectId: UUID) -> [LayerModel] {
        guard let project = loadProject(id: projectId) else { return [] }
        return project.layers.map { saved in
            var layer = LayerModel(id: saved.id, name: saved.name)
            layer.isVisible = saved.isVisible
            layer.isLocked = saved.isLocked
            if let drawing = try? PKDrawing(data: saved.drawingData) {
                layer.drawing = drawing
            }
            return layer
        }
    }

    func loadThumbnail(for projectId: UUID) -> UIImage? {
        let thumbFile = projectDirectory(for: projectId).appendingPathComponent("thumbnail.png")
        guard let data = try? Data(contentsOf: thumbFile) else { return nil }
        return UIImage(data: data)
    }

    // MARK: - List

    func loadAllProjects() {
        guard let contents = try? fileManager.contentsOfDirectory(
            at: projectsDirectory,
            includingPropertiesForKeys: nil
        ) else {
            savedProjects = []
            return
        }

        var projects: [ProjectMetadata] = []
        for dir in contents where dir.hasDirectoryPath {
            let metadataFile = dir.appendingPathComponent("project.json")
            if let data = try? Data(contentsOf: metadataFile),
               let project = try? JSONDecoder().decode(SavedProject.self, from: data) {
                projects.append(project.metadata)
            }
        }

        savedProjects = projects.sorted { $0.modifiedAt > $1.modifiedAt }
    }

    // MARK: - Delete

    func deleteProject(id: UUID) {
        let dir = projectDirectory(for: id)
        try? fileManager.removeItem(at: dir)
        loadAllProjects()
    }

    func renameProject(id: UUID, newName: String) {
        guard var project = loadProject(id: id) else { return }
        project.metadata.name = newName
        project.metadata.modifiedAt = Date()
        let metadataFile = projectDirectory(for: id).appendingPathComponent("project.json")
        if let encoded = try? JSONEncoder().encode(project) {
            try? encoded.write(to: metadataFile)
        }
        loadAllProjects()
    }
}
