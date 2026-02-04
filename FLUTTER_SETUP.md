# Flutter Installation Guide for Windows

## Quick Setup Steps

### 1. Download Flutter SDK

1. Visit: https://docs.flutter.dev/get-started/install/windows
2. Download the latest stable Flutter SDK (ZIP file)
3. Extract to a location like `C:\src\flutter` (avoid spaces in path)

### 2. Update PATH Environment Variable

1. Open **System Properties** → **Environment Variables**
2. Under **User variables**, find **Path**
3. Click **Edit** → **New**
4. Add: `C:\src\flutter\bin` (or wherever you extracted Flutter)
5. Click **OK** to save

### 3. Run Flutter Doctor

Open a new PowerShell window and run:

```powershell
flutter doctor
```

This will check your environment and show what needs to be installed.

### 4. Enable Windows Desktop Support

```powershell
flutter config --enable-windows-desktop
```

### 5. Install Visual Studio (Required for Windows Development)

Flutter requires Visual Studio 2022 or Visual Studio Build Tools:

1. Download Visual Studio 2022 Community: https://visualstudio.microsoft.com/downloads/
2. During installation, select:
   - **Desktop development with C++**
   - Windows 10 SDK

### 6. Verify Installation

```powershell
flutter doctor -v
```

You should see checkmarks for:
- ✓ Flutter
- ✓ Windows
- ✓ VS Code or Android Studio (optional)

### 7. Run VoltGrid Pro

Once Flutter is installed:

```powershell
cd C:\Users\pipen\OneDrive\Desktop\gustavo
flutter pub get
flutter run -d windows
```

## Troubleshooting

### "flutter is not recognized"
- Make sure you added Flutter to PATH
- Restart PowerShell after updating PATH
- Verify path: `where flutter`

### "Visual Studio not found"
- Install Visual Studio 2022 with C++ tools
- Run `flutter doctor` to verify

### "No devices found"
- Run `flutter config --enable-windows-desktop`
- Run `flutter devices` to see available devices

## Alternative: Use VS Code

1. Install VS Code: https://code.visualstudio.com/
2. Install Flutter extension from VS Code marketplace
3. Open project folder in VS Code
4. Press F5 to run

## Resources

- Flutter Documentation: https://docs.flutter.dev/
- Flutter Windows Setup: https://docs.flutter.dev/get-started/install/windows
- Flutter Desktop: https://docs.flutter.dev/desktop
