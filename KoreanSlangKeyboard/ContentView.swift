import SwiftUI

enum AppMode {
    case slang
    case sentence
}

struct ContentView: View {
    @State private var currentMode: AppMode = .slang
    @State private var selectedCategory: SlangCategory = .general
    @State private var selectedSentenceCategory: SentenceCategory = .greetings
    @State private var searchText = ""
    @FocusState private var isSearchFocused: Bool

    var filteredSlangs: [SlangItem] {
        if searchText.isEmpty {
            return SlangData.slangs(for: selectedCategory)
        } else {
            return SlangData.search(searchText)
        }
    }

    var filteredSentences: [SentenceItem] {
        return SentenceData.sentences(for: selectedSentenceCategory)
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // Setup Instructions Card
                SetupInstructionsCard()
                    .padding()

                // Mode Toggle
                Picker("Mode", selection: $currentMode) {
                    Text("✨ Words").tag(AppMode.slang)
                    Text("💬 Sentences").tag(AppMode.sentence)
                }
                .pickerStyle(.segmented)
                .padding(.horizontal)
                .padding(.bottom, 8)
                .onChange(of: currentMode) { _ in
                    searchText = ""
                    isSearchFocused = false
                }

                // Search Bar (only for slang mode)
                if currentMode == .slang {
                    HStack {
                        Image(systemName: "magnifyingglass")
                            .foregroundStyle(.secondary)
                        TextField("Search slang...", text: $searchText)
                            .textFieldStyle(.plain)
                            .focused($isSearchFocused)
                    }
                    .padding(12)
                    .background(Color(.systemGray6))
                    .cornerRadius(10)
                    .padding(.horizontal)
                }

                // Category Picker
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 12) {
                        if currentMode == .slang {
                            ForEach(SlangCategory.allCases, id: \.self) { category in
                                SlangCategoryButton(
                                    category: category,
                                    isSelected: selectedCategory == category
                                ) {
                                    selectedCategory = category
                                    searchText = ""
                                    isSearchFocused = false
                                }
                            }
                        } else {
                            ForEach(SentenceCategory.allCases, id: \.self) { category in
                                SentenceCategoryButton(
                                    category: category,
                                    isSelected: selectedSentenceCategory == category
                                ) {
                                    selectedSentenceCategory = category
                                    isSearchFocused = false
                                }
                            }
                        }
                    }
                    .padding(.horizontal)
                    .padding(.vertical, 12)
                }

                // Content List
                if currentMode == .slang {
                    List(filteredSlangs) { slang in
                        SlangRow(slang: slang)
                    }
                    .listStyle(.plain)
                    .scrollDismissesKeyboard(.interactively)
                } else {
                    List(filteredSentences) { sentence in
                        SentenceRow(sentence: sentence)
                    }
                    .listStyle(.plain)
                    .scrollDismissesKeyboard(.interactively)
                }
            }
            .navigationTitle("🇰🇷 Korean Slang")
            .navigationBarTitleDisplayMode(.large)
            .onTapGesture {
                isSearchFocused = false
            }
        }
    }
}

struct SetupInstructionsCard: View {
    @State private var isExpanded = true
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Button {
                withAnimation {
                    isExpanded.toggle()
                }
            } label: {
                HStack {
                    Image(systemName: "keyboard")
                        .font(.title2)
                        .foregroundStyle(.blue)
                    
                    Text("Keyboard Setup")
                        .font(.headline)
                        .foregroundStyle(.primary)
                    
                    Spacer()
                    
                    Image(systemName: isExpanded ? "chevron.up" : "chevron.down")
                        .foregroundStyle(.secondary)
                }
            }
            
            if isExpanded {
                VStack(alignment: .leading, spacing: 8) {
                    InstructionRow(step: "1", text: "Open Settings → General → Keyboard")
                    InstructionRow(step: "2", text: "Tap 'Keyboards' → 'Add New Keyboard'")
                    InstructionRow(step: "3", text: "Select 'Korean Slang'")
                    InstructionRow(step: "4", text: "Allow Full Access for best experience")
                    
                    Divider()
                    
                    Text("💡 Tip: Press and hold the 🌐 key while typing to switch keyboards")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}

struct InstructionRow: View {
    let step: String
    let text: String
    
    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Text(step)
                .font(.caption)
                .fontWeight(.bold)
                .foregroundStyle(.white)
                .frame(width: 20, height: 20)
                .background(Color.blue)
                .clipShape(Circle())
            
            Text(text)
                .font(.subheadline)
                .foregroundStyle(.primary)
        }
    }
}

struct SlangCategoryButton: View {
    let category: SlangCategory
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(category.displayName)
                .font(.subheadline)
                .fontWeight(isSelected ? .semibold : .regular)
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                .background(isSelected ? Color.blue : Color(.systemGray5))
                .foregroundStyle(isSelected ? .white : .primary)
                .cornerRadius(20)
        }
    }
}

struct SentenceCategoryButton: View {
    let category: SentenceCategory
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(category.displayName)
                .font(.subheadline)
                .fontWeight(isSelected ? .semibold : .regular)
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                .background(isSelected ? Color.blue : Color(.systemGray5))
                .foregroundStyle(isSelected ? .white : .primary)
                .cornerRadius(20)
        }
    }
}

struct SlangRow: View {
    let slang: SlangItem

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Text(slang.english)
                    .font(.headline)
                    .foregroundStyle(.blue)

                Image(systemName: "arrow.right")
                    .font(.caption)
                    .foregroundStyle(.secondary)

                Text(slang.korean)
                    .font(.headline)
                    .foregroundStyle(.primary)
            }

            Text(slang.description)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .padding(.vertical, 4)
    }
}

struct SentenceRow: View {
    let sentence: SentenceItem

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Text(sentence.english)
                    .font(.subheadline)
                    .foregroundStyle(.blue)

                Image(systemName: "arrow.right")
                    .font(.caption)
                    .foregroundStyle(.secondary)

                Text(sentence.korean)
                    .font(.headline)
                    .foregroundStyle(.primary)
            }
        }
        .padding(.vertical, 6)
    }
}

#Preview {
    ContentView()
}
