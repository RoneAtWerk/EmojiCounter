import SwiftUI

struct EmojiItem: Identifiable {
    let id = UUID()
    let emoji: String
    var count: Int
}

struct ContentView: View {
    @State private var emojiCounters: [EmojiItem] = [
        EmojiItem(emoji: "😀", count: 3),
        EmojiItem(emoji: "😂", count: -2),
        EmojiItem(emoji: "🥳", count: 2),
        EmojiItem(emoji: "😎", count: 1),
        EmojiItem(emoji: "🤯", count: -1)
    ]
    
    var body: some View {
        NavigationView {
            List {
                ForEach(Array(emojiCounters.enumerated()), id: \.element.id) { index, item in
                    HStack {
                        Text("\(item.emoji) Counter: \(item.count)")
                            .font(.system(size: 18))
                        
                        Spacer()
                        
                        Button(action: {
                            incrementCounter(at: index)
                        }) {
                            Image(systemName: "plus.circle.fill")
                                .font(.title2)
                                .foregroundColor(.red)
                        }
                        .buttonStyle(BorderlessButtonStyle())
                        
                        Button(action: {
                            decrementCounter(at: index)
                        }) {
                            Image(systemName: "minus.circle.fill")
                                .font(.title2)
                                .foregroundColor(.red)
                        }
                        .buttonStyle(BorderlessButtonStyle())
                    }
                    .padding(.vertical, 6)
                }
            }
            .navigationTitle("Emoji Counter")
        }
    }
    
    func incrementCounter(at index: Int) {
        emojiCounters[index].count += 1
    }
    
    func decrementCounter(at index: Int) {
        emojiCounters[index].count -= 1
    }
}

#Preview {
    ContentView()
}
