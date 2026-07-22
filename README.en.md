# Copy as Path for Windows 10

Add a "Copy as Path" option to Windows 10 File Explorer using the built-in **Send To** feature.

> All scripts are plain English/ASCII — no encoding issues on any system.

---

## Installation

1. Open the `CopyAsPath` folder
2. **Double-click** `install.bat`
3. Type `Y` and press Enter
4. You'll see `Install Complete!`

### What it does

`install.bat` copies `copy-path.bat` to:

```
%APPDATA%\Microsoft\Windows\SendTo\CopyPath.bat
```

Anything inside the Send To folder appears in the right-click **Send To** menu.

---

## Usage

1. **Right-click** a **file** or **folder**
2. Select **Send To**
3. Select **CopyPath.bat**

The full path is copied to clipboard in this format:

```
"C:\Users\username\Documents\file.txt"
```

> Path is wrapped in double quotes — ready to paste into Command Prompt, PowerShell, or any code editor.

---

## Uninstall

1. **Double-click** `uninstall.bat`
2. Type `Y` and press Enter
3. You'll see `Successfully Removed!`

It deletes `%APPDATA%\SendTo\CopyPath.bat`.

---

## Files

| File | Description |
|------|-------------|
| `copy-path.bat` | Core script: receives file path, adds quotes, copies to clipboard |
| `install.bat` | Installs `copy-path.bat` into the Send To folder |
| `uninstall.bat` | Removes `CopyPath.bat` from the Send To folder |
| `README.md` | This document |

### How copy-path.bat works

```bat
@echo off
if "%~1"=="" exit /b
echo "%~1"| clip
```

- Windows passes the selected file path as argument `%1`
- `%~1` strips surrounding quotes, then re-wraps with `"`
- `| clip` pipes the result to the clipboard

---

## Registry vs SendTo

| | SendTo (this tool) | Registry |
|---|---|---|
| Safety | Zero registry changes | Risk of breaking system entries |
| Admin rights | Not required | Usually required |
| Install | Copy one file | Write 3+ registry keys |
| Uninstall | Delete one file | Delete registry keys |
| Menu level | Inside **Send To** submenu | Top-level context menu |
| Folder background | Not supported | Supported |

---

## Requirements

- Windows 10 (also works on Windows 11)
- No admin rights needed
- No additional software or runtime required

---

## FAQ

**Q: Why not use the registry approach?**  
A: Registry editing is risky, and Win11's built-in "Copy as path" name can conflict with custom entries.

**Q: Why is the menu in English?**  
A: To avoid encoding issues (garble characters). Functionality is fully preserved.

**Q: Can I copy multiple files at once?**  
A: Only the first selected file's path is copied. Multi-file support is not planned.

**Q: Right-click doesn't show the option?**  
A: Make sure a file/folder is selected before right-clicking. Try opening a new File Explorer window.
