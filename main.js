const { app, BrowserWindow } = require('electron');
const path = require('path');

function createWindow() {
  const win = new BrowserWindow({
    width: 800,
    height: 600,
    type: 'normal'  // Ensure regular NSWindow, not NSPanel
  });

  // Set the window title
  win.setTitle('package.json');

  // Set the represented filename (macOS only)
  // This shows the file icon in the title bar and enables the proxy icon
  const filePath = path.join(__dirname, 'package.json');
  win.setRepresentedFilename(filePath);

  // Load an empty HTML page
  win.loadFile('index.html');
}

app.whenReady().then(createWindow);

app.on('window-all-closed', () => {
  app.quit();
});
