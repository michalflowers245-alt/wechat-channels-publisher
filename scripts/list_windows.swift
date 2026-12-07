// 列出屏幕上的窗口：id、所属 App、标题、位置尺寸
// 用法：list | grep -i "豆包"
import Foundation
import CoreGraphics

let opts: CGWindowListOption = [.optionOnScreenOnly, .excludeDesktopElements]
if let list = CGWindowListCopyWindowInfo(opts, kCGNullWindowID) as? [[String: Any]] {
    for w in list {
        let owner = w[kCGWindowOwnerName as String] as? String ?? ""
        let name = w[kCGWindowName as String] as? String ?? ""
        let num = w[kCGWindowNumber as String] as? Int ?? 0
        let bounds = w[kCGWindowBounds as String] as? [String: Any] ?? [:]
        print("\(num)\t\(owner)\t\(name)\t\(bounds)")
    }
}
