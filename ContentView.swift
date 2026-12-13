import SwiftUI
import UniformTypeIdentifiers

struct ContentView: View {
    @State private var showingImporter = false
    @State private var selectedFiles: [URL] = []

    var body: some View {
        NavigationStack {
            VStack(spacing: 18) {
                Image(systemName: "signature")
                    .font(.system(size: 48))
                    .foregroundStyle(.blue)
                Text("MINT SIGNER")
                    .font(.largeTitle.bold())
                Text("Signing workspace starter")
                    .foregroundStyle(.secondary)

                Button {
                    showingImporter = true
                } label: {
                    Label("Import IPA / P12 / Profile", systemImage: "doc.badge.plus")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)

                List {
                    Section("Selected files") {
                        if selectedFiles.isEmpty {
                            Text("No files imported")
                                .foregroundStyle(.secondary)
                        } else {
                            ForEach(selectedFiles, id: \.absoluteString) { url in
                                VStack(alignment: .leading) {
                                    Text(url.lastPathComponent)
                                    Text(url.pathExtension.uppercased())
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                }
                            }
                        }
                    }
                }
                .listStyle(.insetGrouped)

                Text("This starter only imports and lists files. It does not sign, install, or distribute apps yet.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
            }
            .padding()
            .navigationTitle("Workspace")
            .navigationBarTitleDisplayMode(.inline)
            .fileImporter(
                isPresented: $showingImporter,
                allowedContentTypes: [.data],
                allowsMultipleSelection: true
            ) { result in
                if case .success(let urls) = result {
                    selectedFiles = urls
                }
            }
        }
    }
}
