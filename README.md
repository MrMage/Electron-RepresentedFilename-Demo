# Electron RepresentedFilename Demo

A minimal Electron app demonstrating the `setRepresentedFilename()` API on macOS and its interaction with the `AXDocument` accessibility attribute.

## Purpose

This demo was created to investigate and reproduce a regression in Electron 35+ where `BrowserWindow.setRepresentedFilename()` no longer sets the `AXDocument` accessibility attribute on macOS windows.

## The Bug

- **Working:** Electron 34.x and earlier
- **Broken:** Electron 35.0.0-beta.5 and later (including 35.x, 36.x, 37.x, 38.x, 39.x)

The root cause is a Chromium change ([ea32bec](https://chromium.googlesource.com/chromium/src/+/ea32bec275a1e3df6fca29caa29353529be1f8bc)) that overrides `accessibilityDocument` in `NativeWidgetMacNSWindow` without falling back to NSWindow's default behavior.

## Files

- `main.js` - Electron main process that creates a window with `setRepresentedFilename()`
- `check_axdocument.swift` - Swift script to verify the `AXDocument` accessibility attribute

## Usage

```bash
npm install
npm start
```

To verify the AXDocument attribute:

```bash
swift check_axdocument.swift
```

Expected output (Electron 34):
```
AXDocument: file:///path/to/package.json
```

Broken output (Electron 35+):
```
AXDocument: (not set)
```

## Verifying the Regression

To confirm the bug exists, you can test with Electron 35.0.0-beta.4 (last working) vs beta.5 (first broken):

```bash
# Test with working version
npm install electron@35.0.0-beta.4
npm start &
swift check_axdocument.swift  # Should show AXDocument: file://...

# Test with broken version
npm install electron@35.0.0-beta.5
npm start &
swift check_axdocument.swift  # Will show AXDocument: (not set)
```

## Troubleshooting

If `check_axdocument.swift` reports "Error: No Electron app running" or returns empty results even with Electron 34, you may need to grant **Accessibility permissions** to Terminal (or your terminal app):

1. Open **System Settings** → **Privacy & Security** → **Accessibility**
2. Add and enable your terminal application (e.g., Terminal.app, iTerm2)
3. You may need to restart the terminal after granting permissions

## Related

- Electron PR: https://github.com/electron/electron/pull/49346
- Chromium bug: https://crbug.com/363275809
