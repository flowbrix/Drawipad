import SwiftUI

struct LayerPanelView: View {
    @ObservedObject var layerManager: LayerManager
    @Binding var isShowing: Bool

    var body: some View {
        HStack {
            Spacer()
            VStack(alignment: .leading, spacing: 16) {
                HStack {
                    Text("Calques")
                        .font(.system(size: 24, weight: .bold, design: .rounded))
                    Spacer()
                    Button(action: { isShowing = false }) {
                        Image(systemName: "xmark.circle.fill")
                            .font(.system(size: 28))
                            .foregroundColor(.gray)
                    }
                }
                .padding(.bottom, 8)

                ScrollView {
                    VStack(spacing: 12) {
                        ForEach(layerManager.layers.reversed()) { layer in
                            LayerRowView(
                                layer: layer,
                                isActive: layer.id == layerManager.activeLayerId,
                                onSelect: { layerManager.selectLayer(id: layer.id) },
                                onToggleVisibility: { layerManager.toggleVisibility(id: layer.id) },
                                onToggleLock: { layerManager.toggleLock(id: layer.id) },
                                onDelete: { layerManager.deleteLayer(id: layer.id) },
                                onMoveUp: { layerManager.moveLayerUp(id: layer.id) },
                                onMoveDown: { layerManager.moveLayerDown(id: layer.id) }
                            )
                        }
                    }
                }

                Button(action: { layerManager.addLayer() }) {
                    HStack {
                        Image(systemName: "plus.circle.fill")
                        Text("Nouveau calque")
                    }
                    .font(.system(size: 18, weight: .semibold, design: .rounded))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .background(Color.green)
                    .cornerRadius(12)
                }
                .disabled(layerManager.layers.count >= 10)
            }
            .padding(20)
            .frame(width: 320)
            .background(Color(.systemBackground))
            .cornerRadius(20, corners: [.topLeft, .bottomLeft])
            .shadow(radius: 10)
        }
    }
}

struct LayerRowView: View {
    let layer: LayerModel
    let isActive: Bool
    let onSelect: () -> Void
    let onToggleVisibility: () -> Void
    let onToggleLock: () -> Void
    let onDelete: () -> Void
    let onMoveUp: () -> Void
    let onMoveDown: () -> Void

    var body: some View {
        HStack(spacing: 12) {
            Button(action: onToggleVisibility) {
                Image(systemName: layer.isVisible ? "eye" : "eye.slash")
                    .font(.system(size: 20))
                    .foregroundColor(layer.isVisible ? .blue : .gray)
            }

            Button(action: onToggleLock) {
                Image(systemName: layer.isLocked ? "lock.fill" : "lock.open")
                    .font(.system(size: 18))
                    .foregroundColor(layer.isLocked ? .orange : .gray)
            }

            Text(layer.name)
                .font(.system(size: 16, weight: isActive ? .bold : .regular, design: .rounded))
                .foregroundColor(isActive ? .blue : .primary)

            Spacer()

            if isActive {
                Image(systemName: "checkmark.circle.fill")
                    .foregroundColor(.blue)
            }
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 10)
        .background(isActive ? Color.blue.opacity(0.1) : Color(.systemGray6))
        .cornerRadius(10)
        .onTapGesture(perform: onSelect)
        .contextMenu {
            Button(action: onMoveUp) {
                Label("Monter", systemImage: "arrow.up")
            }
            Button(action: onMoveDown) {
                Label("Descendre", systemImage: "arrow.down")
            }
            Button(role: .destructive, action: onDelete) {
                Label("Supprimer", systemImage: "trash")
            }
        }
    }
}

extension View {
    func cornerRadius(_ radius: CGFloat, corners: UIRectCorner) -> some View {
        clipShape(RoundedCorner(radius: radius, corners: corners))
    }
}

struct RoundedCorner: Shape {
    var radius: CGFloat = .infinity
    var corners: UIRectCorner = .allCorners

    func path(in rect: CGRect) -> Path {
        let path = UIBezierPath(
            roundedRect: rect,
            byRoundingCorners: corners,
            cornerRadii: CGSize(width: radius, height: radius)
        )
        return Path(path.cgPath)
    }
}
