import XCTest
@testable import GoCraft

final class GoEngineTests: XCTestCase {

    func testSingleAndChainLibertiesAndCapture() {
        let board = GoBoard.fromASCII([
            ".....",
            "..X..",
            ".XOX.",
            ".....",
            "....."
        ], toPlay: .black)

        let whiteGroup = board.group(at: GoPoint(row: 2, col: 2))
        XCTAssertEqual(whiteGroup?.stones.count, 1)
        XCTAssertEqual(whiteGroup?.liberties, [GoPoint(row: 3, col: 2)])

        let result = board.validateMove(GoPoint(row: 3, col: 2))
        guard case let .success((captured, next)) = result else {
            return XCTFail("Expected capture move to succeed")
        }
        XCTAssertEqual(captured, [GoPoint(row: 2, col: 2)])
        XCTAssertNil(next[2, 2])
        XCTAssertEqual(next.blackCaptures, 1)
    }

    func testSuicideForbiddenUnlessCapturing() {
        // Pure suicide in corner
        let suicideBoard = GoBoard.fromASCII([
            ".O...",
            "O....",
            ".....",
            ".....",
            "....."
        ], toPlay: .black)
        let suicideRes = suicideBoard.validateMove(GoPoint(row: 0, col: 0))
        if case .failure(let err) = suicideRes {
            XCTAssertEqual(err, .suicide)
        } else {
            XCTFail("Expected suicide move to be rejected")
        }

        // Capture overrides suicide
        let capBoard = GoBoard.fromASCII([
            ".OX..",
            "OX...",
            "X....",
            ".....",
            "....."
        ], toPlay: .black)
        guard case let .success((captured, _)) = capBoard.validateMove(GoPoint(row: 0, col: 0)) else {
            return XCTFail("Expected capturing in zero-liberty corner to succeed")
        }
        XCTAssertEqual(captured.count, 2)
    }

    func testKoRulePreventsImmediateRecaptureAndAllowsAfterOtherMove() {
        let board = GoBoard.fromASCII([
            ".....",
            ".XO..",
            "XO.O.",
            ".XO..",
            "....."
        ], toPlay: .black)

        guard case let .success((cap, afterBlack)) = board.validateMove(GoPoint(row: 2, col: 2)) else {
            return XCTFail("Black should capture Ko stone")
        }
        XCTAssertEqual(cap, [GoPoint(row: 2, col: 1)])
        XCTAssertEqual(afterBlack.koPoint, GoPoint(row: 2, col: 1))

        // Immediate White recapture must fail with .koViolation
        if case .failure(let err) = afterBlack.validateMove(GoPoint(row: 2, col: 1)) {
            XCTAssertEqual(err, .koViolation)
        } else {
            XCTFail("Immediate Ko recapture must be illegal")
        }

        // After Ko threat + answer elsewhere, Ko recapture becomes legal again
        guard case let .success((_, afterThreat)) = afterBlack.validateMove(GoPoint(row: 4, col: 4)),
              case let .success((_, afterAnswer)) = afterThreat.validateMove(GoPoint(row: 4, col: 3)),
              case let .success((recap, _)) = afterAnswer.validateMove(GoPoint(row: 2, col: 1)) else {
            return XCTFail("Recapture should be legal after playing elsewhere")
        }
        XCTAssertEqual(recap, [GoPoint(row: 2, col: 2)])
    }

    func testSnapbackIsNotKo() {
        let board = GoBoard.fromASCII([
            "..OX.",
            "OOOX.",
            "XXX..",
            ".....",
            "....."
        ], toPlay: .black)

        guard case let .success((_, b1)) = board.validateMove(GoPoint(row: 0, col: 1)),
              case let .success((whiteCap, b2)) = b1.validateMove(GoPoint(row: 0, col: 0)) else {
            return XCTFail("Snapback setup failed")
        }
        XCTAssertEqual(whiteCap, [GoPoint(row: 0, col: 1)])
        XCTAssertNil(b2.koPoint)

        guard case let .success((snapCap, _)) = b2.validateMove(GoPoint(row: 0, col: 1)) else {
            return XCTFail("Black snapback recapture must be legal immediately")
        }
        XCTAssertEqual(snapCap.count, 5)
    }

    func testChineseAreaScoring() {
        let board = GoBoard.fromASCII([
            "..XO.",
            "..XO.",
            "..XO.",
            "..XO.",
            "..XO."
        ], toPlay: .black, komi: 5.5)

        let summary = board.scoreChinese()
        XCTAssertEqual(summary.blackStones, 5)
        XCTAssertEqual(summary.blackTerritory, 10)
        XCTAssertEqual(summary.whiteStones, 5)
        XCTAssertEqual(summary.whiteTerritory, 5)
        XCTAssertEqual(summary.blackTotal, 15.0)
        XCTAssertEqual(summary.whiteTotal, 15.5)
        XCTAssertEqual(summary.winner, .white)
    }

    func testAllLessonsAreStrictlyLegal() {
        XCTAssertEqual(LessonCatalog.chapters.count, 6)
        XCTAssertEqual(LessonCatalog.allLessons.count, 24)
        for lesson in LessonCatalog.allLessons {
            for step in lesson.steps {
                let start = step.makeBoard()
                XCTAssertFalse(step.expectedMoves.isEmpty, "Lesson \(step.id) needs expected moves")
                for move in step.expectedMoves {
                    guard case let .success((_, firstNext)) = start.validateMove(move) else {
                        XCTFail("Lesson \(step.id) expected move \(move) is illegal")
                        continue
                    }
                    var cursor = firstNext
                    for follow in step.followUpMoves {
                        guard case let .success((_, nxt)) = cursor.validateMove(follow) else {
                            XCTFail("Lesson \(step.id) follow-up \(follow) is illegal")
                            break
                        }
                        cursor = nxt
                    }
                }
            }
        }
    }

    func testAll36TsumegoPuzzlesAreStrictlyLegal() {
        XCTAssertEqual(PuzzleCatalog.allPuzzles.count, 36)
        for puzzle in PuzzleCatalog.allPuzzles {
            var cur = puzzle.makeBoard()
            XCTAssertFalse(puzzle.solutionLine.isEmpty, "Puzzle \(puzzle.id) has empty solution")
            for (idx, pt) in puzzle.solutionLine.enumerated() {
                guard case let .success((_, nxt)) = cur.validateMove(pt) else {
                    XCTFail("Puzzle \(puzzle.id) step \(idx) at \(pt) is illegal")
                    break
                }
                cur = nxt
            }
        }
    }

    func testAllJosekiPatternsAreStrictlyLegal() {
        XCTAssertEqual(JosekiCatalog.allPatterns.count, 8)
        for pattern in JosekiCatalog.allPatterns {
            var cur = pattern.startingBoard()
            for step in pattern.steps {
                guard case let .success((_, nxt)) = cur.validateMove(step.point, as: step.color) else {
                    XCTFail("Joseki \(pattern.id) step \(step.id) at \(step.point) is illegal")
                    break
                }
                cur = nxt
            }
        }
    }

    func testGoAIReturnsLegalOpeningMoveAndCoachHint() {
        let board = GoBoard(size: 9)
        let ai = GoAI()
        for personality in GoAIPersonality.allCases {
            let move = ai.chooseMove(on: board, personality: personality)
            XCTAssertNotNil(move, "AI \(personality) should play on an empty board")
            if let pt = move {
                if case .failure(let err) = board.validateMove(pt) {
                    XCTFail("AI \(personality) returned illegal move: \(err)")
                }
            }
        }
        let hint = ai.coachHint(on: board)
        XCTAssertFalse(hint.isPass)
        XCTAssertNotNil(hint.point)
    }
}
