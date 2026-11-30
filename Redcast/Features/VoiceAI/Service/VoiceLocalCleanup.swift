import Foundation

/// Clean up speech for the on-device engine: its transcript goes to a chat model, never its audio.
@MainActor
final class VoiceLocalCleanup {
    /// Past this the transcript goes in as heard: a slow model must not hold the dictation hostage.
    static let timeout: Duration = .seconds(6)

    private let voice: VoiceAISettings
    private let timeout: Duration
    private let makeProvider: @MainActor (AIModelSelection) throws -> any AIProvider

    init(
        voice: VoiceAISettings, timeout: Duration = VoiceLocalCleanup.timeout,
        makeProvider: @escaping @MainActor (AIModelSelection) throws -> any AIProvider
    ) {
        self.voice = voice
        self.timeout = timeout
        self.makeProvider = makeProvider
    }

    var isOn: Bool { voice.localCleanup && voice.localCleanupModel != nil }

    /// The cleaned text, else the transcript as heard: a failed cleanup never costs the dictation.
    func clean(_ transcript: String) async -> String {
        guard isOn, let selection = voice.localCleanupModel,
            let provider = try? makeProvider(selection)
        else { return transcript }
        let request = VoicePrompt.cleanupRequest(transcript: transcript, vocabulary: voice.vocabulary)
        guard let cleaned = await Self.collect(request, from: provider, within: timeout),
            Self.isPlausible(cleaned, for: transcript)
        else { return transcript }
        return cleaned
    }

    /// The tagged reply, or nil on an error, no speech, or no answer within `limit`.
    nonisolated static func collect(
        _ request: AIRequest, from provider: any AIProvider, within limit: Duration
    ) async -> String? {
        await withTaskGroup(of: String?.self) { group in
            group.addTask {
                var text = ""
                do {
                    for try await event in provider.stream(request) {
                        if case .text(let delta) = event { text += delta }
                    }
                } catch { return nil }
                return VoiceTranscript.dictation(text)
            }
            group.addTask {
                try? await Task.sleep(for: limit)
                return nil
            }
            let first = await group.next().flatMap { $0 }
            group.cancelAll()
            return first
        }
    }

    /// Cleanup only trims and respells; a reply far longer than the speech answered it instead.
    nonisolated static func isPlausible(_ cleaned: String, for transcript: String) -> Bool {
        cleaned.count <= transcript.count * 2 + 40
    }
}
