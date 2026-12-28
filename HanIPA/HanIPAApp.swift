import SwiftUI

@main
struct HanIPAApp: App {
    @StateObject private var speechManager = SpeechManager()
    @StateObject private var learningStore = LearningStore()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(speechManager)
                .environmentObject(learningStore)
        }
    }
}
