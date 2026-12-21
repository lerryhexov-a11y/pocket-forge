import SwiftUI
import PhotosUI

struct ContentView: View {
    @State private var brief = ""
    @State private var style = "Dark glass"
    @State private var selectedItems: [PhotosPickerItem] = []
    @State private var generatedHTML: String?
    @State private var showingPreview = false

    private let styles = ["Dark glass", "Neon cyber", "Clean editorial", "Luxury black"]

    var body: some View {
        NavigationStack {
            Form {
                Section("Что собрать") {
                    TextEditor(text: $brief)
                        .frame(minHeight: 130)
                        .overlay(alignment: .topLeading) {
                            if brief.isEmpty { Text("Например: лендинг для BMW drift проекта...").foregroundColor(.secondary).padding(8) }
                        }
                }
                Section("Стиль") {
                    Picker("Визуальный стиль", selection: $style) {
                        ForEach(styles, id: \.self) { Text($0) }
                    }
                    PhotosPicker("Добавить изображения", selection: $selectedItems, matching: .images)
                }
                Section {
                    Button("Сгенерировать сайт") {
                        generatedHTML = SiteGenerator.makeHTML(brief: brief, style: style)
                        showingPreview = true
                    }
                    .disabled(brief.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                }
            }
            .navigationTitle("Pocket Forge")
            .sheet(isPresented: $showingPreview) {
                if let html = generatedHTML { PreviewView(html: html) }
            }
        }
    }
}
