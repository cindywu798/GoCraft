import SwiftUI

public struct GoBoardView: View {
    public let board: GoBoard
    public let theme: GoBoardTheme
    public var showCoordinates: Bool = true
    public var showAtariAlerts: Bool = true
    public var markers: [BoardMarker] = []
    public var moveNumbers: [GoPoint: Int] = [:]
    public var influenceMap: [GoPoint: Double] = [:]
    public var territoryMap: [GoPoint: StoneColor] = [:]
    public var deadStones: Set<GoPoint> = []
    public var isInteractive: Bool = true
    public var onTapIntersection: ((GoPoint) -> Void)?

    private static let colLabels = Array("ABCDEFGHJKLMNOPQRST")

    public init(
        board: GoBoard,
        theme: GoBoardTheme = .kaya,
        showCoordinates: Bool = true,
        showAtariAlerts: Bool = true,
        markers: [BoardMarker] = [],
        moveNumbers: [GoPoint: Int] = [:],
        influenceMap: [GoPoint: Double] = [:],
        territoryMap: [GoPoint: StoneColor] = [:],
        deadStones: Set<GoPoint> = [],
        isInteractive: Bool = true,
        onTapIntersection: ((GoPoint) -> Void)? = nil
    ) {
        self.board = board
        self.theme = theme
        self.showCoordinates = showCoordinates
        self.showAtariAlerts = showAtariAlerts
        self.markers = markers
        self.moveNumbers = moveNumbers
        self.influenceMap = influenceMap
        self.territoryMap = territoryMap
        self.deadStones = deadStones
        self.isInteractive = isInteractive
        self.onTapIntersection = onTapIntersection
    }

    public var body: some View {
        GeometryReader { geo in
            let side = min(geo.size.width, geo.size.height)
            let marginRatio: CGFloat = showCoordinates ? 0.088 : 0.062
            let margin = max(18, side * marginRatio)
            let gridSpan = max(10, side - margin * 2)
            let step = board.size > 1 ? gridSpan / CGFloat(board.size - 1) : gridSpan
            let atariSet = computeAtariStones()

            ZStack {
                // 1. Kaya Wood Goban Surface + Grain + Grid + Hoshi + Coordinates
                Canvas { context, size in
                    drawBoardSurface(context: context, size: size, margin: margin, step: step)
                }

                // 2. Influence / Exact Territory Overlay
                if !territoryMap.isEmpty || !influenceMap.isEmpty {
                    territoryOverlay(margin: margin, step: step)
                }

                // 3. Ko Forbidden Square Indicator
                if let ko = board.koPoint {
                    koMarkerView(at: ko, margin: margin, step: step)
                }

                // 4. Tactile Slate & Clamshell Go Stones
                ForEach(0..<board.size, id: \.self) { r in
                    ForEach(0..<board.size, id: \.self) { c in
                        let pt = GoPoint(row: r, col: c)
                        if let stoneColor = board[pt] {
                            stoneView(
                                color: stoneColor,
                                point: pt,
                                step: step,
                                isLast: board.lastMove == pt,
                                inAtari: showAtariAlerts && atariSet.contains(pt),
                                isDead: deadStones.contains(pt),
                                moveNumber: moveNumbers[pt]
                            )
                            .position(x: margin + CGFloat(c) * step, y: margin + CGFloat(r) * step)
                        }
                    }
                }

                // 5. Pedagogical Markers (Circles, Triangles, Liberty Dots, Labels, Glows)
                ForEach(markers) { marker in
                    markerView(marker: marker, step: step)
                        .position(
                            x: margin + CGFloat(marker.point.col) * step,
                            y: margin + CGFloat(marker.point.row) * step
                        )
                }

                // 6. Invisible Touch Layer for Pixel-Accurate Intersection Snapping
                if isInteractive {
                    Color.clear
                        .contentShape(Rectangle())
                        .gesture(
                            DragGesture(minimumDistance: 0)
                                .onEnded { value in
                                    let col = Int(round((value.location.x - margin) / step))
                                    let row = Int(round((value.location.y - margin) / step))
                                    let pt = GoPoint(row: row, col: col)
                                    guard board.isValid(pt) else { return }
                                    let targetX = margin + CGFloat(col) * step
                                    let targetY = margin + CGFloat(row) * step
                                    let dist = hypot(value.location.x - targetX, value.location.y - targetY)
                                    if dist <= step * 0.56 {
                                        onTapIntersection?(pt)
                                    }
                                }
                        )
                }
            }
            .frame(width: side, height: side)
            .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 14, style: .continuous)
                    .stroke(GoTheme.boardEdgeColor(for: theme), lineWidth: 2.5)
            )
            .shadow(color: GoTheme.sumiInk.opacity(0.18), radius: 14, x: 0, y: 8)
            .position(x: geo.size.width / 2, y: geo.size.height / 2)
        }
        .aspectRatio(1, contentMode: .fit)
    }

    private func computeAtariStones() -> Set<GoPoint> {
        guard showAtariAlerts else { return [] }
        var set: Set<GoPoint> = []
        for g in board.groupsInAtari() {
            set.formUnion(g.stones)
        }
        return set
    }

    private func drawBoardSurface(context: GraphicsContext, size: CGSize, margin: CGFloat, step: CGFloat) {
        let rect = CGRect(origin: .zero, size: size)
        let base = GoTheme.boardBaseColor(for: theme)
        let warmLight = base.opacity(0.95)
        context.fill(
            Path(rect),
            with: .linearGradient(
                Gradient(colors: [base, warmLight, base.opacity(0.92)]),
                startPoint: .zero,
                endPoint: CGPoint(x: size.width, y: size.height)
            )
        )

        // Subtle organic wood grain lines
        let grainColor = GoTheme.boardGrainColor(for: theme)
        let grainCount = 26
        for i in 0..<grainCount {
            let y = size.height * CGFloat(i) / CGFloat(grainCount) + CGFloat((i % 3) * 2)
            var path = Path()
            path.move(to: CGPoint(x: 0, y: y))
            path.addCurve(
                to: CGPoint(x: size.width, y: y + (i.isMultiple(of: 2) ? 3.5 : -3.5)),
                control1: CGPoint(x: size.width * 0.33, y: y + (i.isMultiple(of: 2) ? -4 : 4)),
                control2: CGPoint(x: size.width * 0.66, y: y + (i.isMultiple(of: 2) ? 5 : -5))
            )
            context.stroke(path, with: .color(grainColor), lineWidth: i.isMultiple(of: 4) ? 1.8 : 0.9)
        }

        // Crisp Grid Lines
        let n = board.size
        let inkLine = GoTheme.sumiInk.opacity(0.76)
        let gridEnd = margin + CGFloat(n - 1) * step

        for i in 0..<n {
            let offset = margin + CGFloat(i) * step
            let isBorder = (i == 0 || i == n - 1)
            let lineWidth: CGFloat = isBorder ? 1.65 : 0.95

            var hPath = Path()
            hPath.move(to: CGPoint(x: margin, y: offset))
            hPath.addLine(to: CGPoint(x: gridEnd, y: offset))
            context.stroke(hPath, with: .color(inkLine), lineWidth: lineWidth)

            var vPath = Path()
            vPath.move(to: CGPoint(x: offset, y: margin))
            vPath.addLine(to: CGPoint(x: offset, y: gridEnd))
            context.stroke(vPath, with: .color(inkLine), lineWidth: lineWidth)
        }

        // Hoshi Star Points
        let starRadius = max(2.8, min(4.6, step * 0.115))
        for sp in board.starPoints() {
            let cx = margin + CGFloat(sp.col) * step
            let cy = margin + CGFloat(sp.row) * step
            let dotRect = CGRect(x: cx - starRadius, y: cy - starRadius, width: starRadius * 2, height: starRadius * 2)
            context.fill(Path(ellipseIn: dotRect), with: .color(GoTheme.sumiInk.opacity(0.88)))
        }

        // Coordinate Margin Labels
        if showCoordinates {
            let fontSize = max(8.5, min(11.5, margin * 0.36))
            let labelColor = GoTheme.sumiInk.opacity(0.62)
            for i in 0..<n {
                let pos = margin + CGFloat(i) * step
                let colChar = String(Self.colLabels[min(i, Self.colLabels.count - 1)])
                let rowText = "\(n - i)"

                let colResolved = context.resolve(Text(colChar).font(.system(size: fontSize, weight: .semibold, design: .monospaced)).foregroundColor(labelColor))
                context.draw(colResolved, at: CGPoint(x: pos, y: margin * 0.44))
                context.draw(colResolved, at: CGPoint(x: pos, y: size.height - margin * 0.44))

                let rowResolved = context.resolve(Text(rowText).font(.system(size: fontSize, weight: .semibold, design: .monospaced)).foregroundColor(labelColor))
                context.draw(rowResolved, at: CGPoint(x: margin * 0.42, y: pos))
                context.draw(rowResolved, at: CGPoint(x: size.width - margin * 0.42, y: pos))
            }
        }
    }

    @ViewBuilder
    private func territoryOverlay(margin: CGFloat, step: CGFloat) -> some View {
        let box = step * 0.36
        if !territoryMap.isEmpty {
            ForEach(Array(territoryMap.keys), id: \.self) { pt in
                if let owner = territoryMap[pt] {
                    RoundedRectangle(cornerRadius: 3, style: .continuous)
                        .fill(owner == .black ? GoTheme.sumiInk.opacity(0.68) : Color.white.opacity(0.86))
                        .overlay(
                            RoundedRectangle(cornerRadius: 3, style: .continuous)
                                .stroke(owner == .black ? Color.white.opacity(0.35) : GoTheme.sumiInk.opacity(0.35), lineWidth: 1)
                        )
                        .frame(width: box, height: box)
                        .position(x: margin + CGFloat(pt.col) * step, y: margin + CGFloat(pt.row) * step)
                }
            }
        } else {
            ForEach(Array(influenceMap.keys), id: \.self) { pt in
                if let val = influenceMap[pt], board[pt] == nil {
                    let isBlack = val > 0
                    let strength = min(0.62, abs(val) * 0.65)
                    RoundedRectangle(cornerRadius: 3, style: .continuous)
                        .fill((isBlack ? GoTheme.sumiInk : Color.white).opacity(strength))
                        .frame(width: step * 0.34, height: step * 0.34)
                        .position(x: margin + CGFloat(pt.col) * step, y: margin + CGFloat(pt.row) * step)
                }
            }
        }
    }

    private func koMarkerView(at point: GoPoint, margin: CGFloat, step: CGFloat) -> some View {
        let sz = step * 0.44
        return RoundedRectangle(cornerRadius: 3, style: .continuous)
            .stroke(GoTheme.vermilion, lineWidth: 2)
            .frame(width: sz, height: sz)
            .position(x: margin + CGFloat(point.col) * step, y: margin + CGFloat(point.row) * step)
    }

    @ViewBuilder
    private func stoneView(
        color: StoneColor,
        point: GoPoint,
        step: CGFloat,
        isLast: Bool,
        inAtari: Bool,
        isDead: Bool,
        moveNumber: Int?
    ) -> some View {
        let diameter = step * 0.91
        ZStack {
            // Soft grounded shadow on Kaya wood
            Circle()
                .fill(Color.black.opacity(color == .black ? 0.32 : 0.24))
                .frame(width: diameter * 0.98, height: diameter * 0.98)
                .offset(x: diameter * 0.055, y: diameter * 0.085)
                .blur(radius: 1.8)

            if color == .black {
                // Nachi Black Slate / Yunzi Stone
                Circle()
                    .fill(
                        RadialGradient(
                            colors: [
                                Color(red: 0.31, green: 0.32, blue: 0.35),
                                Color(red: 0.12, green: 0.125, blue: 0.14),
                                Color(red: 0.04, green: 0.045, blue: 0.055)
                            ],
                            center: UnitPoint(x: 0.34, y: 0.30),
                            startRadius: 1,
                            endRadius: diameter * 0.64
                        )
                    )
                    .frame(width: diameter, height: diameter)
                    .overlay(
                        Circle()
                            .stroke(Color.white.opacity(0.08), lineWidth: 0.7)
                    )
            } else {
                // Creamy Clamshell / Shell White Stone
                Circle()
                    .fill(
                        RadialGradient(
                            colors: [
                                Color(red: 1.0, green: 0.996, blue: 0.984),
                                Color(red: 0.945, green: 0.933, blue: 0.902),
                                Color(red: 0.824, green: 0.808, blue: 0.769)
                            ],
                            center: UnitPoint(x: 0.34, y: 0.30),
                            startRadius: 1,
                            endRadius: diameter * 0.68
                        )
                    )
                    .frame(width: diameter, height: diameter)
                    .overlay(
                        Circle()
                            .stroke(Color.black.opacity(0.16), lineWidth: 0.8)
                    )
            }

            if inAtari && !isDead {
                Circle()
                    .stroke(GoTheme.vermilion, lineWidth: max(2.0, diameter * 0.075))
                    .frame(width: diameter * 1.05, height: diameter * 1.05)
            }

            if let num = moveNumber {
                Text("\(num)")
                    .font(.system(size: max(9, diameter * 0.42), weight: .bold, design: .rounded))
                    .foregroundColor(isLast ? GoTheme.vermilion : (color == .black ? .white : GoTheme.sumiInk))
            } else if isLast {
                Circle()
                    .stroke(GoTheme.vermilion, lineWidth: max(2.0, diameter * 0.08))
                    .frame(width: diameter * 0.44, height: diameter * 0.44)
            }

            if isDead {
                Image(systemName: "xmark")
                    .font(.system(size: diameter * 0.45, weight: .bold))
                    .foregroundColor(GoTheme.vermilion)
            }
        }
        .opacity(isDead ? 0.45 : 1.0)
        .transition(.scale(scale: 0.85).combined(with: .opacity))
    }

    @ViewBuilder
    private func markerView(marker: BoardMarker, step: CGFloat) -> some View {
        let color = GoTheme.markerColor(for: marker.tint)
        let onBlack = board[marker.point] == .black
        let strokeColor = onBlack ? Color.white : color
        let sz = step * 0.48

        switch marker.kind {
        case .circle:
            Circle()
                .stroke(strokeColor, lineWidth: 2.4)
                .frame(width: sz, height: sz)
        case .triangle:
            TriangleShape()
                .stroke(strokeColor, style: StrokeStyle(lineWidth: 2.3, lineJoin: .round))
                .frame(width: sz, height: sz)
        case .square:
            RoundedRectangle(cornerRadius: 2.5)
                .stroke(strokeColor, lineWidth: 2.3)
                .frame(width: sz * 0.86, height: sz * 0.86)
        case .cross:
            Image(systemName: "xmark")
                .font(.system(size: max(11, step * 0.36), weight: .bold))
                .foregroundColor(strokeColor)
        case .label(let txt):
            ZStack {
                if board[marker.point] == nil {
                    Circle()
                        .fill(GoTheme.boardBaseColor(for: theme))
                        .frame(width: step * 0.56, height: step * 0.56)
                }
                Text(txt)
                    .font(.system(size: max(10, step * 0.36), weight: .heavy, design: .rounded))
                    .foregroundColor(strokeColor)
            }
        case .vitalGlow:
            ZStack {
                Circle()
                    .fill(color.opacity(0.24))
                    .frame(width: step * 0.72, height: step * 0.72)
                Circle()
                    .stroke(color, lineWidth: 2.6)
                    .frame(width: step * 0.48, height: step * 0.48)
            }
        case .libertyDot:
            Circle()
                .fill(color.opacity(0.88))
                .frame(width: step * 0.28, height: step * 0.28)
                .overlay(
                    Circle()
                        .stroke(Color.white.opacity(0.85), lineWidth: 1.2)
                )
        }
    }
}

private struct TriangleShape: Shape {
    func path(in rect: CGRect) -> Path {
        var p = Path()
        p.move(to: CGPoint(x: rect.midX, y: rect.minY))
        p.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
        p.addLine(to: CGPoint(x: rect.minX, y: rect.maxY))
        p.closeSubpath()
        return p
    }
}
