import AppKit
import SwiftUI

@main
struct CmdSwitchApp: App {
    @NSApplicationDelegateAdaptor(AppDelegate.self) private var appDelegate
    @StateObject private var inputSourceManager = InputSourceManager.shared

    /// Menu bar icon. The default-weight symbol has thin strokes that antialias
    /// to gray, so render it heavier to make it read as solid white.
    private static let menuBarIcon: NSImage = {
        let config = NSImage.SymbolConfiguration(pointSize: 15, weight: .bold)
        let image = NSImage(systemSymbolName: "command", accessibilityDescription: "Cmd Switch")?
            .withSymbolConfiguration(config) ?? NSImage()
        image.isTemplate = true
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
