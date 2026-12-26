import AVFoundation
import Foundation

public enum GoSoundEffect: Sendable {
    case stoneBlack
    case stoneWhite
    case capture
    case atari
    case success
    case error
}

@MainActor
public final class SoundEngine {
    public static let shared = SoundEngine()

    private var engine: AVAudioEngine?
    private var player: AVAudioPlayerNode?
    private let sampleRate: Double = 44_100
    private var format: AVAudioFormat?
    private var buffers: [GoSoundEffect: AVAudioPCMBuffer] = [:]
    private var isPrepared = false

    private init() {}

    private func prepareIfNeeded() {
        guard !isPrepared else { return }
        isPrepared = true

        do {
            let session = AVAudioSession.sharedInstance()
            try session.setCategory(.ambient, mode: .default, options: [.mixWithOthers])
            try session.setActive(true)
        } catch {
            // Optional in simulator environments
        }

        let audioEngine = AVAudioEngine()
        let playerNode = AVAudioPlayerNode()
        guard let fmt = AVAudioFormat(standardFormatWithSampleRate: sampleRate, channels: 1) else { return }

        audioEngine.attach(playerNode)
        audioEngine.connect(playerNode, to: audioEngine.mainMixerNode, format: fmt)
        audioEngine.mainMixerNode.outputVolume = 0.78

        self.engine = audioEngine
        self.player = playerNode
        self.format = fmt

        buffers[.stoneBlack] = synthesizeKayaStoneClack(baseFreq: 310, crispFreq: 1480, seedStart: 1337)
        buffers[.stoneWhite] = synthesizeKayaStoneClack(baseFreq: 355, crispFreq: 1680, seedStart: 7331)
        buffers[.capture] = synthesizeStoneScoop()
        buffers[.atari] = synthesizeBambooClapper()
        buffers[.success] = synthesizePentatonicChime()
        buffers[.error] = synthesizeMutedWood()

        try? audioEngine.start()
    }

    public func play(_ effect: GoSoundEffect, enabled: Bool) {
        guard enabled else { return }
        prepareIfNeeded()
        guard let audioEngine = engine, let playerNode = player, let buffer = buffers[effect] else { return }

        if !audioEngine.isRunning {
            try? audioEngine.start()
        }
        playerNode.scheduleBuffer(buffer, at: nil, options: [], completionHandler: nil)
        if !playerNode.isPlaying {
            playerNode.play()
        }
    }

    private func makeBuffer(duration: Double) -> AVAudioPCMBuffer? {
        guard let fmt = format else { return nil }
        let frames = AVAudioFrameCount(sampleRate * duration)
        guard let buf = AVAudioPCMBuffer(pcmFormat: fmt, frameCapacity: frames) else { return nil }
        buf.frameLength = frames
        return buf
    }

    /// Crisp slate/clamshell stone snap on hollow Japanese Kaya goban ("pachi!")
    private func synthesizeKayaStoneClack(baseFreq: Double, crispFreq: Double, seedStart: UInt64) -> AVAudioPCMBuffer? {
        let duration = 0.085
        guard let buf = makeBuffer(duration: duration), let ch = buf.floatChannelData?[0] else { return nil }
        let count = Int(buf.frameLength)
        var seed = seedStart
        for i in 0..<count {
            let t = Double(i) / sampleRate
            let woodBody = sin(2.0 * .pi * baseFreq * t) * exp(-t * 52.0) * 0.55
            let kayaResonance = sin(2.0 * .pi * (baseFreq * 1.92) * t) * exp(-t * 78.0) * 0.28
            let stoneSnap = sin(2.0 * .pi * crispFreq * t) * exp(-t * 210.0) * 0.42
            seed = seed &* 6364136223846793005 &+ 1
            let noise = (Double(Int64(bitPattern: seed) >> 33) / Double(Int32.max)) * exp(-t * 260.0) * 0.42
            ch[i] = Float((woodBody + kayaResonance + stoneSnap + noise) * 0.58)
        }
        return buf
    }

    /// Double resonant click when lifting captured stones into the bowl lid
    private func synthesizeStoneScoop() -> AVAudioPCMBuffer? {
        let duration = 0.16
        guard let buf = makeBuffer(duration: duration), let ch = buf.floatChannelData?[0] else { return nil }
        let count = Int(buf.frameLength)
        var seed: UInt64 = 424242
        for i in 0..<count {
            let t = Double(i) / sampleRate
            let click1 = (sin(2.0 * .pi * 410.0 * t) * 0.5 + sin(2.0 * .pi * 1720.0 * t) * 0.35) * exp(-t * 85.0)
            let t2 = max(0.0, t - 0.045)
            let click2 = t > 0.045
                ? (sin(2.0 * .pi * 495.0 * t2) * 0.48 + sin(2.0 * .pi * 1950.0 * t2) * 0.32) * exp(-t2 * 90.0)
                : 0.0
            seed = seed &* 6364136223846793005 &+ 1
            let noise = (Double(Int64(bitPattern: seed) >> 33) / Double(Int32.max)) * exp(-t * 170.0) * 0.25
            ch[i] = Float((click1 + click2 + noise) * 0.55)
        }
        return buf
    }

    /// Subtle bamboo hyoshigi alert tone for Atari warning
    private func synthesizeBambooClapper() -> AVAudioPCMBuffer? {
        let duration = 0.14
        guard let buf = makeBuffer(duration: duration), let ch = buf.floatChannelData?[0] else { return nil }
        let count = Int(buf.frameLength)
        for i in 0..<count {
            let t = Double(i) / sampleRate
            let env = exp(-t * 34.0)
            let tone = sin(2.0 * .pi * 784.0 * t) * 0.45 + sin(2.0 * .pi * 1174.6 * t) * 0.30
            ch[i] = Float(tone * env * 0.42)
        }
        return buf
    }

    /// Warm Chinese/Japanese pentatonic pluck chord (D5 - E5 - A5) for solved lessons & tsumego
    private func synthesizePentatonicChime() -> AVAudioPCMBuffer? {
        let duration = 0.48
        guard let buf = makeBuffer(duration: duration), let ch = buf.floatChannelData?[0] else { return nil }
        let count = Int(buf.frameLength)
        let notes: [(freq: Double, start: Double)] = [(587.33, 0.0), (659.25, 0.075), (880.0, 0.15)]
        for i in 0..<count {
            let t = Double(i) / sampleRate
            var sample = 0.0
            for n in notes where t >= n.start {
                let dt = t - n.start
                let env = exp(-dt * 7.5) * min(1.0, dt * 160.0)
                sample += (sin(2.0 * .pi * n.freq * dt) * 0.72 + sin(2.0 * .pi * n.freq * 2.0 * dt) * 0.18) * env
            }
            ch[i] = Float(sample * 0.30)
        }
        return buf
    }

    /// Soft muted low tap for invalid or incorrect move
    private func synthesizeMutedWood() -> AVAudioPCMBuffer? {
        let duration = 0.11
        guard let buf = makeBuffer(duration: duration), let ch = buf.floatChannelData?[0] else { return nil }
        let count = Int(buf.frameLength)
        for i in 0..<count {
            let t = Double(i) / sampleRate
            let env = exp(-t * 42.0)
            let tone = sin(2.0 * .pi * 155.0 * t) * 0.65 + sin(2.0 * .pi * 118.0 * t) * 0.35
            ch[i] = Float(tone * env * 0.42)
        }
        return buf
    }
}
