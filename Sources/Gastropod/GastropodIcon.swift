import AppKit

@MainActor
enum GastropodIcon {
    static func image(resourceURL: URL? = Bundle.main.url(forResource: "GastropodLogo", withExtension: "png")) -> NSImage {
        guard let resourceURL, let image = NSImage(contentsOf: resourceURL) else {
            preconditionFailure("The bundled GastropodLogo.png resource is missing or unreadable")
        }
        image.size = NSSize(width: 18, height: 18)
        image.isTemplate = true
        image.accessibilityDescription = "Gastropod"
        return image
    }
}
