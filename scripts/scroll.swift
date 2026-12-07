// 在指定点滚动：负数是向下滚
// 用法：scroll 1200 700 -12
import Foundation
import CoreGraphics

let args = CommandLine.arguments
guard args.count >= 3, let x = Double(args[1]), let y = Double(args[2]) else { print("usage: scroll x y [amount]"); exit(1) }
let amount = args.count > 3 ? Int(args[3]) ?? -6 : -6
let pt = CGPoint(x: x, y: y)
CGEvent(mouseEventSource: nil, mouseType: .mouseMoved, mouseCursorPosition: pt, mouseButton: .left)?.post(tap: .cghidEventTap)
usleep(80_000)
for _ in 0..<abs(amount) {
    CGEvent(scrollWheelEvent2Source: nil, units: .pixel, wheelCount: 1, wheel1: Int32(amount < 0 ? -120 : 120), wheel2: 0, wheel3: 0)?.post(tap: .cghidEventTap)
    usleep(25_000)
}
