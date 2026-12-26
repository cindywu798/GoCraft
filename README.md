# GoCraft · 围棋工坊 — Bilingual Go / Weiqi Academy for iOS & iPadOS

A native **SwiftUI** bilingual (**简体中文 / English**) Go (Weiqi) learning academy crafted for **iPhone & iPad** (`iOS 16.0+`). Zero third-party dependencies, 100% offline-capable, complete Go rules engine (Liberties, Captures, Suicide, Simple Ko & Positional Superko, Chinese Area Scoring), interactive Kaya wood Goban with synthesized stone acoustics, and automated **GitHub Actions + Apple Cloud Signing → TestFlight** deployment.

- **Display Name**: `GoCraft` (English) / `围棋工坊` (简体中文)
- **Bundle Identifier**: `com.cindy.GoCraft`
- **Apple Team ID**: `G52H23284U`
- **Target Devices**: iPhone & iPad (`iOS 16.0+`, Universal `"1,2"`)
- **Entry Point**: `GoCraft.xcodeproj` (Shared Scheme: `GoCraft`)

## Highlights

- **Structured Go Academy — 6 Chapters, 24 Guided Lessons (49 Interactive Drills)**:
  1. **初识手谈 · First Stones & Liberties** — Intersections & Star Points, Liberties & Connecting, Atari & Capture, Escaping Atari & Capture-Over-Suicide.
  2. **基本吃子手筋 · Core Capture Techniques** — Double Atari (双打吃), The Ladder / Shicho (征子), The Net / Geta (枷吃), Snapback (倒扑).
  3. **打劫与进阶手筋 · Ko & Tactical Tricks** — Simple Ko & No-Immediate-Recapture, Ko Threats (寻劫), Squeeze & Tightening (滚打包收), Cut & Connect (断与连).
  4. **死活与两眼活棋 · Life & Death** — True Eye vs. False Eye, Making Two Eyes (直三/曲三), Vital Point Killing Shapes (直三/丁四), Bulky Five & Seki (刀把五与双活).
  5. **布局原则与好形 · Opening & Good Shape** — Golden Corners & Silver Sides (金角银边), Star Point & 3-3 Invasion (点三三), Tiger's Mouth & Bamboo Joint (虎口与竹节), Good Shape vs. Empty Triangle & Hane at the Head of Two.
  6. **官子收束与数子 · Endgame & Counting** — Sealing Borders, First-Line Hane & Connect (一路扳粘), Sente Before Gote (先手官子), Closing Neutral Points / Dame (收单官).
- **Verified Tsumego Studio — 36 Interactive Puzzles**:
  - 6 categories (**Captures / 吃子入门**, **Make Life / 做活两眼**, **Kill Group / 破眼杀棋**, **Tesuji / 手筋妙手**, **Capturing Race / 对杀紧气**, **Endgame / 官子收束**) + **Daily Tsumego**, rating & streak tracker, 2-stage hints, automatic defender responses, and animated solution replay.
- **Classic Joseki & Shapes Explorer — 8 Patterns**:
  - Toggle seamlessly between **Guided Study (名师精讲)** with numbered stones & bilingual coaching notes and **Memory Drill (默摆演练)**!
- **Coach-Assisted Go AI Studio (9×9 & 13×13)**:
  - 4 bilingual AI personalities (**Bamboo 18k**, **Celadon 12k**, **Crane 6k**, **Obsidian 2k**), handicap stones (0/2/3/4), **Live Coach Hint (名师支招)** with plain bilingual explanations, toggleable **Territory Heatmap (领地形势图)**, **Atari Warning Rings**, Move Numbers, Undo, Pass, and interactive **Chinese Area Scoring** with dead-stone marking.
- **Bilingual Chinese–English–Japanese Go Glossary (22 Terms)**:
  - Instant one-tap `中 / EN` language switch everywhere + searchable glossary covering Chinese, Pinyin, English, Japanese Go terms, and practical proverbs.
- **Kaya Woodcraft & Compliance**:
  - 3 Goban themes (**Golden Kaya / 本榧古木**, **Zen Bamboo / 雅致青竹**, **Ink Mist / 水墨石盘**), synthesized `AVAudioEngine` Kaya wood stone clack acoustics, haptics, `PrivacyInfo.xcprivacy` (`Data Not Collected`), and `ITSAppUsesNonExemptEncryption = false`.

## Interactive Web Preview & Support Pages

- Live interactive preview: [`WebPreview/index.html`](WebPreview/index.html) (mirrored in [`docs/preview.html`](docs/preview.html))
- Support & Privacy Policy pages: [`docs/index.html`](docs/index.html), [`docs/support.html`](docs/support.html), [`docs/privacy.html`](docs/privacy.html)

## Automated TestFlight Deployment (GitHub Actions)

Pushing to `main` automatically runs `GoCraftTests` on iOS Simulator, registers `com.cindy.GoCraft` via App Store Connect API, archives an iOS/iPadOS Release build, Cloud-Signs via Apple Cloud Signing, and uploads straight to TestFlight once the App record exists.
