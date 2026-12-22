import SwiftUI
import UIKit

/// App colors defined in code, so they show up regardless of the asset catalog.
enum Theme {
    /// Screen background behind lists and forms.
    static let background = Color(red: 0.99, green: 0.97, blue: 0.93)
    /// Card and row surface.
    static let card = Color.white
    /// Main text color.
    static let textPrimary = Color(red: 0.12, green: 0.16, blue: 0.23)
    /// Secondary text color for captions and borrower names.
    static let textSecondary = Color(red: 0.36, green: 0.41, blue: 0.47)

    /// The WithWho icon, shown in-app. Falls back to a system symbol if the file is missing.
    static var logo: Image {
        if let path = Bundle.main.path(forResource: "withwhoicon", ofType: "png"),
           let image = UIImage(contentsOfFile: path) {
            return Image(uiImage: image)
        }
        return Image(systemName: "shippingbox")
    }

    /// Applies the background and text colors to UIKit-backed containers (navigation bar, lists, tab bar).
    static func configureAppearance() {
        let navigationBar = UINavigationBarAppearance()
        navigationBar.configureWithOpaqueBackground()
        navigationBar.backgroundColor = UIColor(background)
        navigationBar.titleTextAttributes = [.foregroundColor: UIColor(textPrimary)]
        navigationBar.largeTitleTextAttributes = [.foregroundColor: UIColor(textPrimary)]
        UINavigationBar.appearance().standardAppearance = navigationBar
        UINavigationBar.appearance().scrollEdgeAppearance = navigationBar
        UITableView.appearance().backgroundColor = UIColor(background)
        UITabBar.appearance().backgroundColor = UIColor(card)
    }

    /// Main brand color used for tabs, buttons, and icons.
    static let accent = Color(red: 0.16, green: 0.50, blue: 0.56)
    /// Soft background tint for cards and summary tiles.
    static let accentSoft = Color(red: 0.16, green: 0.50, blue: 0.56).opacity(0.12)
    static let overdue = Color(red: 0.86, green: 0.20, blue: 0.20)
    static let dueSoon = Color(red: 0.95, green: 0.55, blue: 0.10)
    static let returned = Color(red: 0.20, green: 0.62, blue: 0.35)
}
