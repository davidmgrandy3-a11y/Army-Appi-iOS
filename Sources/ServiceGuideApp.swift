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
    @State private var showCredits = false
    @State private var showAbout = false

    var body: some View {
        TabView {
            PlaceholderTab(title: "Benefits", icon: "shield.fill") {
                showCredits = true
            } onAbout: {
                showAbout = true
            }
            .tabItem { Label("Benefits", systemImage: "shield") }

            PlaceholderTab(title: "Day Sim", icon: "safari.fill") {
                showCredits = true
            } onAbout: {
                showAbout = true
            }
            .tabItem { Label("Day Sim", systemImage: "safari") }

            PlaceholderTab(title: "Base Life", icon: "building.2.fill") {
                showCredits = true
            } onAbout: {
                showAbout = true
            }
            .tabItem { Label("Base Life", systemImage: "building.2") }

            PlaceholderTab(title: "After Service", icon: "graduationcap.fill") {
                showCredits = true
            } onAbout: {
                showAbout = true
            }
            .tabItem { Label("After Service", systemImage: "graduationcap") }
        }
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
        .alert("Service Guide — Army Edition", isPresented: $showAbout) {
            Button("OK", role: .cancel) {}
        } message: {
            Text("Unofficial Army service guide. Tap Credits to view all verified source documents.")
        }
    }
}

struct PlaceholderTab: View {
    let title: String
    let icon: String
    let onCredits: () -> Void
    let onAbout: () -> Void

    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                Image(systemName: icon)
                    .font(.system(size: 44))
                    .foregroundStyle(.tint)
                Text(title)
                    .font(.title2.bold())
                Text("Content from Army-App will be wired in next.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            .padding()
            .navigationTitle("Service Guide")
            .toolbar {
                ToolbarItemGroup(placement: .topBarTrailing) {
                    Button("Credits", action: onCredits)
                    Button(action: onAbout) {
                        Image(systemName: "info.circle")
                    }
                }
            }
        }
    }
}

struct SourceDocItem: Identifiable, Decodable {
    let id: String
    let title: String
    let docType: String?
    let sourceUrl: String?
    let storagePath: String
    let checksumSha256: String
    let sizeBytes: Int?
    let createdAt: String

    enum CodingKeys: String, CodingKey {
        case id, title
        case docType = "doc_type"
        case sourceUrl = "source_url"
        case storagePath = "storage_path"
        case checksumSha256 = "checksum_sha256"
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
                    Text("Verified Source Hub")
                        .font(.headline)
                    Text("All official reference documents, citations, and source PDFs used in this app are published and SHA-256 verified in one central location.")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                    if let url = URL(string: sourceHubURL) {
                        Link(destination: url) {
                            Label("Open Source Hub Website", systemImage: "globe")
                                .frame(maxWidth: .infinity)
                        }
                        .buttonStyle(.borderedProminent)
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
                    Text("No public source documents uploaded yet.")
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
                                        .background(.tint.opacity(0.15))
                                        .clipShape(Capsule())
                                }
                            }
                            Text("Uploaded: \(String(doc.createdAt.prefix(10))) • \(String(format: "%.1f KB", Double(doc.sizeBytes ?? 0) / 1024.0))")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                            Text("SHA-256: \(doc.checksumSha256)")
                                .font(.caption2.monospaced())
                                .foregroundStyle(.secondary)
                                .lineLimit(1)
                                .truncationMode(.middle)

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
        .navigationTitle("Credits & Sources")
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
