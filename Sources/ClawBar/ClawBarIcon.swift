import AppKit

@MainActor
enum ClawBarIcon {
    static func image(resourceURL: URL? = Bundle.main.url(forResource: "ClawBarLogo", withExtension: "png")) -> NSImage {
        guard let resourceURL, let image = NSImage(contentsOf: resourceURL) else {
            preconditionFailure("The bundled ClawBarLogo.png resource is missing or unreadable")
        }
        image.size = NSSize(width: 18, height: 18)
        image.isTemplate = true
        image.accessibilityDescription = "ClawBar"
        return image
    }
}
