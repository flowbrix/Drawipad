import SwiftUI

struct ColoringPagesView: View {
    @Binding var isShowing: Bool
    let onSelectPage: (ColoringPage) -> Void
    let onSelectTracingImage: () -> Void
    let onClearBackground: () -> Void

    @State private var selectedTab = 0

    private let columns = [
        GridItem(.adaptive(minimum: 140), spacing: 16)
    ]

    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                Picker("Mode", selection: $selectedTab) {
                    Text("Coloriages").tag(0)
                    Text("Tracer").tag(1)
                }
                .pickerStyle(.segmented)
                .padding()

                if selectedTab == 0 {
                    coloringPagesGrid
                } else {
                    tracingView
                }
            }
            .navigationTitle("Arrière-plans")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Fermer") {
                        isShowing = false
                    }
                }
            }
        }
    }

    private var coloringPagesGrid: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text("Choisis un modèle à colorier")
                    .font(.system(size: 18, weight: .semibold, design: .rounded))
                    .foregroundColor(.primary)
                    .padding(.horizontal)

                LazyVGrid(columns: columns, spacing: 16) {
                    ForEach(ColoringPages.all) { page in
                        Button(action: {
                            onSelectPage(page)
                            isShowing = false
                        }) {
                            VStack(spacing: 8) {
                                ZStack {
                                    RoundedRectangle(cornerRadius: 12)
                                        .fill(Color.white)
                                        .shadow(color: .black.opacity(0.1), radius: 4)

                                    Image(uiImage: page.image(size: CGSize(width: 120, height: 120)))
                                        .resizable()
                                        .aspectRatio(contentMode: .fit)
                                        .padding(8)
                                }
                                .frame(height: 120)

                                HStack {
                                    Text(page.emoji)
                                    Text(page.name)
                                        .font(.system(size: 14, weight: .medium, design: .rounded))
                                }
                            }
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal)

                Button(action: {
                    onClearBackground()
                    isShowing = false
                }) {
                    HStack {
                        Image(systemName: "xmark.circle")
                        Text("Retirer l'arrière-plan")
                    }
                    .font(.system(size: 16, weight: .medium, design: .rounded))
                    .foregroundColor(.red)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 12)
                    .background(Color.red.opacity(0.1))
                    .cornerRadius(12)
                }
                .padding(.horizontal)
                .padding(.top, 8)
            }
            .padding(.vertical)
        }
    }

    private var tracingView: some View {
        ScrollView {
            VStack(spacing: 24) {
                Image(systemName: "arrow.up.left.and.arrow.down.right")
                    .font(.system(size: 64))
                    .foregroundColor(.blue)

                Text("Mode Tracer")
                    .font(.system(size: 24, weight: .bold, design: .rounded))

                Text("Importe une image depuis tes photos et dessine par-dessus en transparence. Parfait pour apprendre à dessiner !")
                    .font(.system(size: 16, design: .rounded))
                    .foregroundColor(.gray)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 32)

                Button(action: {
                    onSelectTracingImage()
                    isShowing = false
                }) {
                    HStack {
                        Image(systemName: "photo.on.rectangle")
                        Text("Choisir une image")
                    }
                    .font(.system(size: 18, weight: .semibold, design: .rounded))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(Color.blue)
                    .cornerRadius(14)
                }
                .padding(.horizontal, 32)

                Text("Ou utilise un modèle de coloriage en transparence :")
                    .font(.system(size: 14, design: .rounded))
                    .foregroundColor(.gray)
                    .padding(.top, 8)

                LazyVGrid(columns: columns, spacing: 12) {
                    ForEach(ColoringPages.all) { page in
                        Button(action: {
                            onSelectPage(page)
                            isShowing = false
                        }) {
                            VStack(spacing: 4) {
                                Image(uiImage: page.image(size: CGSize(width: 80, height: 80)))
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                                    .frame(width: 80, height: 80)
                                    .opacity(0.4)
                                Text(page.name)
                                    .font(.system(size: 12, design: .rounded))
                            }
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal)
            }
            .padding(.vertical, 32)
        }
    }
}
