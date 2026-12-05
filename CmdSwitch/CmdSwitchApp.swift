import AppKit
import SwiftUI

@main
struct CmdSwitchApp: App {
    @NSApplicationDelegateAdaptor(AppDelegate.self) private var appDelegate
    @StateObject private var inputSourceManager = InputSourceManager.shared

    /// Menu bar icon. The default-weight symbol has thin strokes that antialias
    /// to gray, so render it heavier to make it read as solid white.
    ///
    /// The configured symbol is redrawn into a plain image: a symbol image keeps
    /// a baseline alignment rect shorter than the glyph, and the status bar
    /// button clips the icon to it (cutting off the top and bottom loops).
    private static let menuBarIcon: NSImage = {
        let config = NSImage.SymbolConfiguration(pointSize: 14, weight: .bold)
        guard let symbol = NSImage(systemSymbolName: "command", accessibilityDescription: "Cmd Switch")?
            .withSymbolConfiguration(config) else { return NSImage() }

        let size = NSSize(width: ceil(symbol.size.width), height: ceil(symbol.size.height))
        let image = NSImage(size: size, flipped: false) { rect in
            let symbolSize = symbol.size
            symbol.draw(in: NSRect(x: (rect.width - symbolSize.width) / 2,
                                   y: (rect.height - symbolSize.height) / 2,
                                   width: symbolSize.width,
                                   height: symbolSize.height))
            return true
        }
        image.isTemplate = true
        image.accessibilityDescription = "Cmd Switch"
        return image
    }()

    var body: some Scene {
        MenuBarExtra {
            ContentView()
                .environmentObject(inputSourceManager)
                .onAppear {
                    appDelegate.manualStart()
                }
            Divider()
            Button("Quit") {
                NSApp.terminate(nil)
            }
            .buttonStyle(.borderless)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.bottom, 10)
            .padding(.leading, 20)
        } label: {
            Image(nsImage: Self.menuBarIcon)
        }
        .menuBarExtraStyle(.window)
    }
}
