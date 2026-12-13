import SwiftUI

private let sourceHubURL = "https://davidmgrandy3-a11y.github.io/personal_vault/"
private let supabaseURL = "https://dcbziswojewynemsovmd.supabase.co"
private let supabaseKey = "sb_publishable_CNR5Vz5Zh6l7S2v5OmntMA_ZQyvJdhg"

@main
struct ServiceGuideApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

struct ContentView: View {
    @StateObject private var viewModel = ServiceGuideViewModel()
    @State private var selectedTab: Int = 0
    @State private var showCredits = false

    var body: some View {
        TabView(selection: $selectedTab) {
            BenefitsView(
                viewModel: viewModel,
                onLaunchDaySimulator: { selectedTab = 1 },
                onOpenCredits: { showCredits = true },
                onOpenAbout: { viewModel.setAboutDialogVisible(true) }
            )
            .tabItem { Label("Benefits", systemImage: "shield") }
            .tag(0)

            DaySimulatorView(
                viewModel: viewModel,
                onOpenCredits: { showCredits = true },
                onOpenAbout: { viewModel.setAboutDialogVisible(true) }
            )
            .tabItem { Label("Day Sim", systemImage: "safari") }
            .tag(1)

            BaseLifeView(
                viewModel: viewModel,
                onOpenCredits: { showCredits = true },
                onOpenAbout: { viewModel.setAboutDialogVisible(true) }
            )
            .tabItem { Label("Base Life", systemImage: "building.2") }
            .tag(2)

            AfterServiceView(
                viewModel: viewModel,
                onOpenCredits: { showCredits = true },
                onOpenAbout: { viewModel.setAboutDialogVisible(true) }
            )
            .tabItem { Label("After Service", systemImage: "graduationcap") }
            .tag(3)
        }
        .tint(ArmyPalette.oliveLight)
        .sheet(isPresented: $showCredits) {
            NavigationStack {
                CreditsView()
                    .toolbar {
                        ToolbarItem(placement: .topBarLeading) {
                            Button("Done") { showCredits = false }
                        }
                    }
            }
        }
        .alert("Service Guide: Army Edition", isPresented: $viewModel.showAboutDialog) {
            Button("OK", role: .cancel) {}
        } message: {
            Text("Independent educational U.S. Army guide. Pay, BAH, and benefit estimates are illustrative only. Tap Credits to view source documents.")
        }
    }
}

struct SourceDocItem: Identifiable, Decodable {
    let id: String
    let title: String
    let docType: String?
    let sourceUrl: String?
    let storagePath: String
    let sizeBytes: Int?
    let createdAt: String

    enum CodingKeys: String, CodingKey {
        case id, title
        case docType = "doc_type"
        case sourceUrl = "source_url"
        case storagePath = "storage_path"
        case sizeBytes = "size_bytes"
        case createdAt = "created_at"
    }
}

struct CreditsView: View {
    @State private var docs: [SourceDocItem] = []
    @State private var isLoading = true
    @State private var errorMessage: String?

    var body: some View {
        List {
            Section {
                VStack(alignment: .leading, spacing: 10) {
                    Text("Official Reference Archive")
                        .font(.headline)
                    Text("All pay tables, healthcare handbooks, education guides, and public source PDFs referenced in this app are kept in one place.")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                    if let url = URL(string: sourceHubURL) {
                        Link(destination: url) {
                            Label("Open Full Sources Website", systemImage: "globe")
                                .frame(maxWidth: .infinity)
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(ArmyPalette.olive)
                    }
                }
                .padding(.vertical, 6)
            }

            Section("Published Source Documents") {
                if isLoading {
                    HStack {
                        Spacer()
                        ProgressView()
                        Spacer()
                    }
                } else if let errorMessage {
                    VStack(alignment: .leading, spacing: 8) {
                        Text(errorMessage).foregroundStyle(.red)
                        Button("Retry") { Task { await loadDocs() } }
                    }
                } else if docs.isEmpty {
                    Text("No source documents published yet.")
                        .foregroundStyle(.secondary)
                } else {
                    ForEach(docs) { doc in
                        VStack(alignment: .leading, spacing: 6) {
                            HStack {
                                Text(doc.title).font(.headline)
                                Spacer()
                                if let type = doc.docType, !type.isEmpty {
                                    Text(type)
                                        .font(.caption.bold())
                                        .padding(.horizontal, 8)
                                        .padding(.vertical, 3)
                                        .background(ArmyPalette.gold.opacity(0.22))
                                        .clipShape(Capsule())
                                }
                            }
                            Text("Added: \(String(doc.createdAt.prefix(10))) • \(String(format: "%.1f KB", Double(doc.sizeBytes ?? 0) / 1024.0))")
                                .font(.caption)
                                .foregroundStyle(.secondary)

                            HStack(spacing: 12) {
                                if let encoded = doc.storagePath.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed),
                                   let fileURL = URL(string: "\(supabaseURL)/storage/v1/object/public/source_docs/\(encoded)") {
                                    Link("Open PDF / File", destination: fileURL)
                                        .buttonStyle(.bordered)
                                }
                                if let raw = doc.sourceUrl,
                                   (raw.hasPrefix("https://") || raw.hasPrefix("http://")),
                                   let linkURL = URL(string: raw) {
                                    Link("Original Link", destination: linkURL)
                                        .font(.subheadline)
                                }
                            }
                            .padding(.top, 4)
                        }
                        .padding(.vertical, 4)
                    }
                }
            }
        }
        .navigationTitle("Sources & Credits")
        .refreshable { await loadDocs() }
        .task { await loadDocs() }
    }

    private func loadDocs() async {
        isLoading = true
        errorMessage = nil
        defer { isLoading = false }

        guard let url = URL(string: "\(supabaseURL)/rest/v1/source_documents?is_public=eq.true&order=created_at.desc") else {
            errorMessage = "Invalid server URL."
            return
        }
        var req = URLRequest(url: url)
        req.setValue(supabaseKey, forHTTPHeaderField: "apikey")
        req.setValue("application/json", forHTTPHeaderField: "Accept")

        do {
            let (data, response) = try await URLSession.shared.data(for: req)
            guard let http = response as? HTTPURLResponse, (200...299).contains(http.statusCode) else {
                errorMessage = "Could not load online sources."
                return
            }
            docs = try JSONDecoder().decode([SourceDocItem].self, from: data)
        } catch {
            errorMessage = "Could not load online sources. Check your internet connection."
        }
    }
}
