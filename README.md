# XAMPP Control Panel for macOS

**English** | [Polski](#polski)

A native (Swift/AppKit) control panel for **XAMPP on macOS** that looks and works like the
classic **Windows XAMPP Control Panel**. The stock macOS `manager-osx` only has three tabs.
This one gives Mac users the familiar Windows workflow.

![XAMPP Control Panel for macOS](docs/screenshot-en.png)

## Features
- One row per module: **Service · Module · PID(s) · Port(s) · Start/Stop · Admin · Config · Logs**
- Right-hand column: **Settings, Netstat, Shell, Explorer, htdocs, Services, Help, Quit**
- Coloured log with timestamps, just like on Windows
- **Port-conflict detection** before start ("Port 80 in use by …")
- **Service** column: ✔ installs a LaunchDaemon so the module starts with macOS
- **Autostart** of chosen modules when the panel opens
- **Netstat** window with every listening TCP port and its process
- **Dark and light theme**, **English and Polish** language
- Universal binary (Apple Silicon + Intel), macOS 13 or newer

## Modules
| Module | Source | Ports | Windows equivalent |
|---|---|---|---|
| Apache | XAMPP | 80, 443 | Apache |
| MySQL (MariaDB) | XAMPP | 3306 | MySQL |
| ProFTPD | XAMPP | 21 | FileZilla |
| Mailpit | Homebrew: `brew install mailpit` | 1025, 8025 | Mercury |
| Tomcat | Homebrew: `brew install tomcat` | 8080 | Tomcat |

Mailpit and Tomcat are optional. Their rows are greyed out when they are not installed.
To deliver PHP `mail()` to Mailpit, set this in `php.ini` (Apache → Config → PHP (php.ini)):
```
sendmail_path = "/opt/homebrew/bin/mailpit sendmail -t"
```

## Install
1. Install [XAMPP for macOS](https://www.apachefriends.org/) into `/Applications/XAMPP`.
2. Download `XAMPP-Control-Panel-x.y.z.dmg` from [Releases](../../releases), open it and drag the app onto **Applications**.
3. The app is not notarized by Apple. On first launch macOS blocks it. Open **System Settings → Privacy & Security** and click **Open Anyway**, or run:
   ```
   xattr -dr com.apple.quarantine "/Applications/XAMPP Control Panel.app"
   ```

Starting and stopping XAMPP modules needs your administrator password (macOS asks once and remembers it for about 5 minutes).

## Build from source
Requires the Xcode Command Line Tools (`xcode-select --install`).
```
./build.sh
```
This creates `build/XAMPP Control Panel.app` and `build/XAMPP-Control-Panel-<version>.dmg`.

---

## Polski

Natywny panel sterowania **XAMPP dla macOS**, który wygląda i działa jak klasyczny
**XAMPP Control Panel z Windowsa**: moduły w wierszach, przyciski Start/Stop, Admin, Konfig, Logi,
kolumna przycisków po prawej i kolorowy log.

![XAMPP Control Panel dla macOS](docs/screenshot-pl.png)

**Funkcje:** wykrywanie zajętych portów, usługi startujące z macOS (kolumna „Usługa”), autostart modułów,
okno Netstat, motyw ciemny i jasny, język polski i angielski (Ustawienia → Język).

**Instalacja:**
1. Zainstaluj [XAMPP dla macOS](https://www.apachefriends.org/) w `/Applications/XAMPP`.
2. Pobierz plik `.dmg` z zakładki [Releases](../../releases), otwórz go i przeciągnij aplikację do **Aplikacji**.
3. Aplikacja nie jest notaryzowana przez Apple. Przy pierwszym uruchomieniu wejdź w
   **Ustawienia systemowe → Prywatność i ochrona** i kliknij **Otwórz mimo to**.

Mailpit (zamiennik Mercury) i Tomcat są opcjonalne: `brew install mailpit tomcat`.

---

## Disclaimer
Unofficial project. Not affiliated with or endorsed by Apache Friends. XAMPP is a trademark of Apache Friends.
Licensed under the [MIT License](LICENSE).
