import SwiftUI
import PencilKit

struct ToolbarView: View {
    @ObservedObject var layerManager: LayerManager
    @Binding var showingLayerPanel: Bool
    let onClearLayer: () -> Void

    var body: some View {
        HStack(spacing: 20) {
            Button(action: { showingLayerPanel.toggle() }) {
                Image(systemName: "square.stack.3d.up")
                    .font(.system(size: 28))
                    .foregroundColor(.white)
                    .frame(width: 60, height: 60)
                    .background(Color.blue)
                    .cornerRadius(15)
            }

            Button(action: { layerManager.addLayer() }) {
                Image(systemName: "plus.square.on.square")
                    .font(.system(size: 28))
                    .foregroundColor(.white)
                    .frame(width: 60, height: 60)
                    .background(Color.green)
                    .cornerRadius(15)
            }
            .disabled(layerManager.layers.count >= 10)
            .opacity(layerManager.layers.count >= 10 ? 0.5 : 1.0)

            Button(action: onClearLayer) {
                Image(systemName: "trash")
                    .font(.system(size: 28))
                    .foregroundColor(.white)
                    .frame(width: 60, height: 60)
                    .background(Color.red)
                    .cornerRadius(15)
            }

            Spacer()

            Text(layerManager.activeLayer?.name ?? "—")
                .font(.system(size: 18, weight: .semibold, design: .rounded))
                .foregroundColor(.primary)
                .padding(.horizontal, 20)
                .padding(.vertical, 12)
                .background(Color(.systemGray6))
                .cornerRadius(12)
        }
        .padding(.horizontal, 24)
        .padding(.bottom, 24)
    }
}
