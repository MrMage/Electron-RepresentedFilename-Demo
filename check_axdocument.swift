#!/usr/bin/env swift

import Cocoa
import ApplicationServices

// Find Electron apps
let electronApps = NSWorkspace.shared.runningApplications.filter {
    $0.localizedName == "Electron" || $0.bundleIdentifier?.contains("Electron") == true
}

if electronApps.isEmpty {
    print("Error: No Electron app running")
    exit(1)
}

// Use the first one that's named exactly "Electron" (our demo), or fall back to first match
let electronApp = electronApps.first { $0.localizedName == "Electron" } ?? electronApps[0]

print("Found Electron app: PID \(electronApp.processIdentifier)")

// Get AX element for the app
let appElement = AXUIElementCreateApplication(electronApp.processIdentifier)

// Get windows
var windowsValue: CFTypeRef?
let windowsResult = AXUIElementCopyAttributeValue(appElement, kAXWindowsAttribute as CFString, &windowsValue)

guard windowsResult == .success, let windows = windowsValue as? [AXUIElement], !windows.isEmpty else {
    print("Error: Could not get windows")
    exit(1)
}

print("Found \(windows.count) window(s)\n")

for (index, window) in windows.enumerated() {
    // Get AXDocument first
    var documentValue: CFTypeRef?
    if AXUIElementCopyAttributeValue(window, kAXDocumentAttribute as CFString, &documentValue) == .success,
       let doc = documentValue as? String, !doc.isEmpty {
        print("AXDocument: \(doc)")
    } else {
        print("AXDocument: (not set)")
    }

    // Get title
    var titleValue: CFTypeRef?
    if AXUIElementCopyAttributeValue(window, kAXTitleAttribute as CFString, &titleValue) == .success {
        print("AXTitle: \(titleValue ?? "nil" as CFTypeRef)")
    }

    // Get subrole
    var subroleValue: CFTypeRef?
    if AXUIElementCopyAttributeValue(window, kAXSubroleAttribute as CFString, &subroleValue) == .success {
        print("AXSubrole: \(subroleValue ?? "nil" as CFTypeRef)")
    }
}
