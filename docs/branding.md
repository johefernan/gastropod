# 🐚 Gastropod official logo

The official Gastropod emoji is 🐚 (spiral shell), approved by Joan alongside the logo. Use it in project communication and documentation; app controls retain the monochrome logo asset rather than a platform-dependent colored emoji.

Joan approved this design on December 17, 2026: a monochrome gastropod shell rotated clockwise, with its small tip pointing right and its former top curl removed. Preserve the approved shell aperture detail and proportions; do not substitute an earlier three-piece draft.

- Approved original: [Gastropod-approved.png](../Resources/Gastropod/Branding/Gastropod-approved.png).
- Transparent production asset: [GastropodLogo.png](../Resources/Gastropod/GastropodLogo.png).
- Preparation: run `python3 Scripts/prepare-logo.py` from the repository root. The standard-library-only script crops the original, removes the white background into alpha, and adds square transparent padding without regenerating the silhouette.
- The app bundles the transparent PNG and uses it as an 18-point template image for both the menu-bar and Touch Bar buttons. macOS supplies the foreground color.

The source is raster artwork, not a vector master. Native compilation, light/dark menu-bar contrast, and real Touch Bar legibility still require macOS verification. The application bundle does not yet have a separate Finder icon.

## Name migration

Gastropod was formerly ClawBar. Product-visible names, source paths, app bundle paths, and repository names are migrated. The bundle identifier becomes `com.johefernan.gastropod`; a one-time preferences migration preserves the gateway URL and Touch Bar control choices from the old bundle domain. The Keychain service and Touch Bar item identifiers stay under `com.johefernan.clawbar` so existing credentials and pairing remain available without forced re-pairing.
