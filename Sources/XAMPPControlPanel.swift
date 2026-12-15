// XAMPP Control Panel for macOS
// An unofficial, native control panel for XAMPP on macOS, laid out like the classic Windows XAMPP Control Panel.
// Not affiliated with Apache Friends. XAMPP is a trademark of Apache Friends.
// Build: ./build.sh
import AppKit

let APP_NAME = "XAMPP Control Panel"
let APP_VERSION = "1.0.0"
let REPO_URL = "https://github.com/jsenko24/xampp-control-panel-macos"
let XAMPP = "/Applications/XAMPP/xamppfiles"
let BREW = FileManager.default.fileExists(atPath: "/opt/homebrew/bin/brew") ? "/opt/homebrew" : "/usr/local"

// MARK: - Localization (English / Polski)
var LANG: String = UserDefaults.standard.string(forKey: "lang")
    ?? (Locale.preferredLanguages.first?.hasPrefix("pl") == true ? "pl" : "en")

let PL: [String: String] = [
    "for macOS": "dla macOS",
    "Modules": "Moduły", "Service": "Usługa", "Module": "Moduł", "PID(s)": "PID", "Port(s)": "Port(y)", "Actions": "Akcje",
    "Start": "Start", "Stop": "Stop", "Starting": "Start…", "Stopping": "Stop…", "Admin": "Admin", "Config": "Konfig", "Logs": "Logi",
    "Settings": "Ustawienia", "Netstat": "Netstat", "Shell": "Terminal", "Explorer": "Finder", "htdocs": "htdocs",
    "Services": "Procesy", "Help": "Pomoc", "Quit": "Zamknij",
    "Control Panel settings: theme, language and autostart of modules": "Ustawienia panelu: motyw, język i autostart modułów",
    "Show all listening TCP ports": "Pokaż wszystkie nasłuchujące porty TCP",
    "Open Terminal in the XAMPP folder": "Otwórz Terminal w folderze XAMPP",
    "Open the XAMPP folder in Finder": "Otwórz folder XAMPP w Finderze",
    "Open htdocs (your websites)": "Otwórz htdocs (Twoje strony)",
    "Open Activity Monitor": "Otwórz Monitor aktywności",
    "Help and FAQ": "Pomoc i FAQ",
    "Quit the Control Panel (servers keep running)": "Zamknij panel (serwery działają dalej)",
    "FTP server (FileZilla Server on Windows)": "Serwer FTP (FileZilla Server w Windows)",
    "Mail server for testing (Mercury on Windows). PHP mail() is delivered here.": "Serwer poczty do testów (Mercury w Windows). Tu trafiają maile z PHP mail().",
    "Java servlet container": "Serwer aplikacji Java",
    "%@ starts automatically with macOS. Click to remove.": "%@ startuje razem z macOS. Kliknij, aby wyłączyć.",
    "Click to install %@ as a service (start automatically with macOS)": "Kliknij, aby zainstalować %@ jako usługę (start razem z macOS)",
    "Initializing Control Panel": "Inicjalizacja panelu",
    "XAMPP Version: %@": "Wersja XAMPP: %@",
    "Control Panel Version: %@": "Wersja panelu: %@",
    "Admin rights are requested when starting or stopping XAMPP modules": "Hasło administratora jest potrzebne przy starcie i zatrzymaniu modułów XAMPP",
    "XAMPP Installation Directory: \"%@\"": "Katalog instalacji XAMPP: \"%@\"",
    "Checking for prerequisites": "Sprawdzanie wymagań",
    "XAMPP not found in %@ – install XAMPP from apachefriends.org": "Nie znaleziono XAMPP w %@ – zainstaluj XAMPP z apachefriends.org",
    "%@ is not installed (optional): brew install %@": "%@ nie jest zainstalowany (opcjonalnie): brew install %@",
    "All prerequisites found": "Wszystkie wymagania spełnione",
    "Initializing Modules": "Inicjalizacja modułów",
    "%@ is already running on port %@": "%@ już działa na porcie %@",
    "Starting Check-Timer": "Uruchamianie monitora statusu",
    "Control Panel Ready": "Panel gotowy",
    "Autostart active: starting...": "Autostart aktywny: uruchamianie...",
    "Status change detected: running": "Wykryto zmianę statusu: działa",
    "Status change detected: stopped": "Wykryto zmianę statusu: zatrzymany",
    "Problem detected!": "Wykryto problem!",
    "Port %@ in use by \"%@\"!": "Port %@ jest zajęty przez \"%@\"!",
    "%@ WILL NOT start without the configured ports free!": "%@ NIE wystartuje, dopóki skonfigurowane porty nie będą wolne!",
    "You need to uninstall/disable/reconfigure the blocking application": "Odinstaluj, wyłącz albo przekonfiguruj aplikację blokującą port",
    "or reconfigure %@ to listen on a different port": "albo ustaw %@ na inny port",
    "Attempting to start %@ app...": "Próba uruchomienia %@...",
    "Attempting to stop %@ app...": "Próba zatrzymania %@...",
    "Action cancelled by user": "Anulowano przez użytkownika",
    "Error: %@": "Błąd: %@",
    "%@ did not start. Check the Logs button for details.": "%@ nie wystartował. Szczegóły pod przyciskiem Logi.",
    "Installing %@ as service...": "Instalowanie %@ jako usługi...",
    "Uninstalling %@ service...": "Usuwanie usługi %@...",
    "Successful!": "Gotowe!",
    "%@ is not running – start it first": "%@ nie działa – najpierw go uruchom",
    "File not found: %@": "Nie znaleziono pliku: %@",
    "Opening \"%@\"": "Otwieranie \"%@\"",
    "Executing \"%@\"": "Otwieranie \"%@\"",
    "Opening Terminal in \"%@\"": "Otwieranie Terminala w \"%@\"",
    "Netstat – TCP Listening sockets": "Netstat – nasłuchujące porty TCP",
    "Configuration of Control Panel": "Konfiguracja panelu",
    "Theme, language and autostart of modules (started when the Control Panel opens):": "Motyw, język i autostart modułów (uruchamiane przy otwarciu panelu):",
    "Dark": "Ciemny", "Light": "Jasny", "Theme": "Motyw", "Language": "Język",
    "Autostart %@": "Autostart %@",
    "Save": "Zapisz", "Abort": "Anuluj",
    "Configuration saved": "Konfiguracja zapisana",
    "About %@": "O programie %@",
    "Settings…": "Ustawienia…",
    "Quit XAMPP Control Panel": "Zamknij XAMPP Control Panel",
    "Copy": "Kopiuj", "Select All": "Zaznacz wszystko", "Clear Log": "Wyczyść log", "Edit": "Edycja",
    "Unofficial native control panel for XAMPP on macOS.\nNot affiliated with Apache Friends. XAMPP is a trademark of Apache Friends.":
        "Nieoficjalny, natywny panel sterowania XAMPP dla macOS.\nNie jest powiązany z Apache Friends. XAMPP jest znakiem towarowym Apache Friends.",
    "XAMPP Control Panel needs administrator rights to control the XAMPP servers.": "XAMPP Control Panel potrzebuje uprawnień administratora, aby sterować serwerami XAMPP.",
    "Project page": "Strona projektu", "XAMPP for macOS FAQ": "FAQ XAMPP dla macOS",
]
func L(_ s: String) -> String { LANG == "pl" ? (PL[s] ?? s) : s }
func L(_ s: String, _ args: String...) -> String { String(format: L(s), arguments: args) }

// MARK: - Theme
struct Theme {
    let window, panel, button, buttonHover, buttonPressed, buttonBorder, buttonBorderHover, text, dimText, header: NSColor
    let logBg, logTime, logMain, logModule, running, runningText, groupBorder: NSColor
    let dark: Bool
    static let dark = Theme(
        window: NSColor(srgbRed: 0.11, green: 0.11, blue: 0.12, alpha: 1), panel: NSColor(srgbRed: 0.14, green: 0.14, blue: 0.15, alpha: 1),
        button: NSColor(srgbRed: 0.20, green: 0.20, blue: 0.215, alpha: 1), buttonHover: NSColor(srgbRed: 0.25, green: 0.25, blue: 0.27, alpha: 1),
        buttonPressed: NSColor(srgbRed: 0.33, green: 0.20, blue: 0.10, alpha: 1), buttonBorder: NSColor(srgbRed: 0.29, green: 0.29, blue: 0.31, alpha: 1),
        buttonBorderHover: NSColor(srgbRed: 0.98, green: 0.50, blue: 0.18, alpha: 1), text: NSColor(white: 0.93, alpha: 1), dimText: NSColor(white: 0.42, alpha: 1),
        header: NSColor(white: 0.60, alpha: 1), logBg: NSColor(srgbRed: 0.065, green: 0.065, blue: 0.075, alpha: 1), logTime: NSColor(white: 0.50, alpha: 1),
        logMain: NSColor(srgbRed: 0.40, green: 0.65, blue: 1.0, alpha: 1), logModule: NSColor(srgbRed: 0.85, green: 0.55, blue: 1.0, alpha: 1),
        running: NSColor(srgbRed: 0.13, green: 0.52, blue: 0.25, alpha: 1), runningText: .white, groupBorder: NSColor(white: 0.26, alpha: 1), dark: true)
    static let light = Theme(
        window: NSColor(white: 0.945, alpha: 1), panel: NSColor(white: 0.945, alpha: 1),
        button: NSColor(white: 0.995, alpha: 1), buttonHover: NSColor(srgbRed: 0.93, green: 0.96, blue: 1.0, alpha: 1),
        buttonPressed: NSColor(srgbRed: 0.84, green: 0.91, blue: 0.99, alpha: 1), buttonBorder: NSColor(white: 0.76, alpha: 1),
        buttonBorderHover: NSColor(srgbRed: 0.95, green: 0.45, blue: 0.10, alpha: 1), text: NSColor(white: 0.08, alpha: 1), dimText: NSColor(white: 0.62, alpha: 1),
        header: NSColor(white: 0.30, alpha: 1), logBg: .white, logTime: NSColor(white: 0.40, alpha: 1),
        logMain: NSColor(srgbRed: 0.0, green: 0.30, blue: 0.75, alpha: 1), logModule: NSColor(srgbRed: 0.55, green: 0.15, blue: 0.55, alpha: 1),
        running: NSColor(srgbRed: 0.55, green: 0.90, blue: 0.58, alpha: 1), runningText: .black, groupBorder: NSColor(white: 0.80, alpha: 1), dark: false)
}
var T: Theme = UserDefaults.standard.string(forKey: "theme") == "light" ? .light : .dark
let RADIUS: CGFloat = 7

// MARK: - Shell helpers
@discardableResult
func sh(_ cmd: String) -> String {
    let p = Process(); p.executableURL = URL(fileURLWithPath: "/bin/zsh"); p.arguments = ["-c", cmd]
    var env = ProcessInfo.processInfo.environment; env["PATH"] = "\(BREW)/bin:/usr/bin:/bin:/usr/sbin:/sbin"; env["HOMEBREW_NO_AUTO_UPDATE"] = "1"; p.environment = env
    let pipe = Pipe(); p.standardOutput = pipe; p.standardError = pipe
    do { try p.run() } catch { return "" }
    let data = pipe.fileHandleForReading.readDataToEndOfFile(); p.waitUntilExit()
    return String(data: data, encoding: .utf8) ?? ""
}
func q(_ s: String) -> String { "'" + s.replacingOccurrences(of: "'", with: "'\\''") + "'" }

/// Runs a command as root. macOS caches the credentials for ~5 minutes inside this process.
func runAdmin(_ cmd: String) -> (ok: Bool, out: String) {
    func esc(_ s: String) -> String { s.replacingOccurrences(of: "\\", with: "\\\\").replacingOccurrences(of: "\"", with: "\\\"") }
    let src = "do shell script \"\(esc(cmd)) 2>&1\" with administrator privileges with prompt \"\(esc(L("XAMPP Control Panel needs administrator rights to control the XAMPP servers.")))\""
    var err: NSDictionary?
    let r = NSAppleScript(source: src)?.executeAndReturnError(&err)
    if let e = err {
        let num = e[NSAppleScript.errorNumber] as? Int ?? 0
        return (false, num == -128 ? "cancel" : ((e[NSAppleScript.errorMessage] as? String) ?? "error"))
    }
    return (true, r?.stringValue ?? "")
}


/// All listening TCP sockets, including root-owned ones.
/// Uses nettop: from an app context netstat/lsof cannot see other users' TCP sockets on recent macOS.
struct Listener { let proto, address, port, name, pid: String }
func listeners() -> [Listener] {
    var out: [Listener] = []; var seen = Set<String>()
    var name = "?", pid = "?"
    for raw in sh("nettop -L1 -m tcp -n -J state 2>/dev/null").split(separator: "\n") {
        let line = String(raw)
        if !line.hasPrefix("tcp") {
            // process header: "<name>.<pid>,,"
            let head = line.split(separator: ",").first.map(String.init) ?? ""
            if let d = head.lastIndex(of: "."), !head.isEmpty { name = String(head[..<d]); pid = String(head[head.index(after: d)...]) }
            continue
        }
        guard line.contains(",Listen,"), let sp = line.firstIndex(of: " "), let arrow = line.range(of: "<->") else { continue }
        let proto = String(line[..<sp])
        let local = String(line[line.index(after: sp)..<arrow.lowerBound])
        guard let d = local.lastIndex(where: { $0 == ":" || $0 == "." }) else { continue }
        let l = Listener(proto: proto, address: String(local[..<d]), port: String(local[local.index(after: d)...]), name: name, pid: pid)
        if seen.insert("\(l.port)|\(l.pid)").inserted { out.append(l) }
    }
    return out.sorted { (Int($0.port) ?? 0, $0.name) < (Int($1.port) ?? 0, $1.name) }
}

// MARK: - Rounded flat button
final class FlatButton: NSButton {
    var hover = false
    var symbol: String? { didSet { needsDisplay = true } }
    var textColor: NSColor?
    override init(frame: NSRect) { super.init(frame: frame); setup() }
    required init?(coder: NSCoder) { super.init(coder: coder); setup() }
    convenience init(_ title: String) { self.init(frame: .zero); self.title = title }
    func setup() {
        isBordered = false; bezelStyle = .regularSquare; font = NSFont.systemFont(ofSize: 12, weight: .medium)
        addTrackingArea(NSTrackingArea(rect: .zero, options: [.mouseEnteredAndExited, .activeAlways, .inVisibleRect], owner: self))
    }
    override func mouseEntered(with e: NSEvent) { hover = true; needsDisplay = true }
    override func mouseExited(with e: NSEvent) { hover = false; needsDisplay = true }
    override func draw(_ r: NSRect) {
        let b = bounds.insetBy(dx: 0.5, dy: 0.5)
        let path = NSBezierPath(roundedRect: b, xRadius: RADIUS, yRadius: RADIUS)
        let fill = !isEnabled ? T.panel : isHighlighted ? T.buttonPressed : hover ? T.buttonHover : T.button
        let stroke = !isEnabled ? T.buttonBorder.withAlphaComponent(0.45) : (hover || isHighlighted) ? T.buttonBorderHover : T.buttonBorder
        fill.setFill(); path.fill()
        stroke.setStroke(); path.lineWidth = 1; path.stroke()
        let color = isEnabled ? (textColor ?? T.text) : T.dimText
        let para = NSMutableParagraphStyle(); para.alignment = symbol == nil ? .center : .left
        let attrs: [NSAttributedString.Key: Any] = [.font: font!, .foregroundColor: color, .paragraphStyle: para]
        let ts = (title as NSString).size(withAttributes: attrs)
        if let s = symbol, let base = NSImage(systemSymbolName: s, accessibilityDescription: nil)?.withSymbolConfiguration(.init(pointSize: 12, weight: .regular)) {
            let img = base.copy() as! NSImage; img.lockFocus(); color.set(); NSRect(origin: .zero, size: img.size).fill(using: .sourceAtop); img.unlockFocus()
            img.draw(in: NSRect(x: 10, y: (bounds.height - img.size.height) / 2, width: img.size.width, height: img.size.height))
            (title as NSString).draw(in: NSRect(x: 32, y: (bounds.height - ts.height) / 2 - 1, width: bounds.width - 34, height: ts.height), withAttributes: attrs)
        } else {
            (title as NSString).draw(in: NSRect(x: 0, y: (bounds.height - ts.height) / 2 - 1, width: bounds.width, height: ts.height), withAttributes: attrs)
        }
    }
}

final class Flipped: NSView {
    override var isFlipped: Bool { true }
    var bg: NSColor? { didSet { needsDisplay = true } }
    override func draw(_ r: NSRect) { if let b = bg { b.setFill(); bounds.fill() } }
}

final class Label: NSView {
    var text = "" { didSet { needsDisplay = true } }
    var bg: NSColor? { didSet { needsDisplay = true } }
    var color: NSColor? { didSet { needsDisplay = true } }
    var size: CGFloat = 12; var bold = false; var weight: NSFont.Weight = .regular; var align: NSTextAlignment = .center
    override var isFlipped: Bool { true }
    override func draw(_ r: NSRect) {
        if let b = bg { b.setFill(); NSBezierPath(roundedRect: bounds, xRadius: RADIUS, yRadius: RADIUS).fill() }
        let para = NSMutableParagraphStyle(); para.alignment = align
        let font = bold ? NSFont.systemFont(ofSize: size, weight: .bold) : NSFont.systemFont(ofSize: size, weight: weight)
        let attrs: [NSAttributedString.Key: Any] = [.font: font, .foregroundColor: color ?? T.text, .paragraphStyle: para]
        let s = (text as NSString).boundingRect(with: bounds.size, options: [.usesLineFragmentOrigin], attributes: attrs)
        (text as NSString).draw(with: NSRect(x: 0, y: (bounds.height - s.height) / 2, width: bounds.width, height: s.height), options: [.usesLineFragmentOrigin], attributes: attrs)
    }
}

/// Rounded group box with the title cutting through the top edge.
final class GroupBox: NSView {
    var title = ""
    override var isFlipped: Bool { true }
    override func draw(_ r: NSRect) {
        let attrs: [NSAttributedString.Key: Any] = [.font: NSFont.systemFont(ofSize: 11, weight: .medium), .foregroundColor: T.header]
        let ts = (title as NSString).size(withAttributes: attrs)
        let rect = NSRect(x: 0.5, y: ts.height / 2, width: bounds.width - 1, height: bounds.height - ts.height / 2 - 0.5)
        T.groupBorder.setStroke(); let p = NSBezierPath(roundedRect: rect, xRadius: 10, yRadius: 10); p.lineWidth = 1; p.stroke()
        T.window.setFill()
        NSRect(x: 12, y: 0, width: ts.width + 8, height: ts.height).fill()
        (title as NSString).draw(at: NSPoint(x: 16, y: 0), withAttributes: attrs)
    }
}

// MARK: - Modules
struct FileEntry { let title: String; let path: String }
enum Kind { case xampp, brew }

final class Module {
    let name, ports: String; let kind: Kind
    let startCmd, stopCmd, brewName, pattern, admin, browse: String?
    let configs, logs: [FileEntry]; let note: String?
    var pids: [String] = []; var running: Bool { !pids.isEmpty }
    var available: Bool { kind == .xampp ? FileManager.default.fileExists(atPath: "\(XAMPP)/xampp") : FileManager.default.fileExists(atPath: "\(BREW)/opt/\(brewName!)") }
    var busy = false; var lastRunning: Bool? = nil
    lazy var service = FlatButton("✖"); lazy var label = Label(); lazy var pidL = Label(); lazy var portL = Label()
    lazy var startB = FlatButton(L("Start")); lazy var adminB = FlatButton(L("Admin")); lazy var confB = FlatButton(L("Config")); lazy var logB = FlatButton(L("Logs"))
    init(_ n: String, kind: Kind, ports: String, start: String? = nil, stop: String? = nil, brew: String? = nil, pattern: String?, admin: String?,
         configs: [FileEntry], logs: [FileEntry], browse: String?, note: String? = nil) {
        name = n; self.kind = kind; self.ports = ports; startCmd = start; stopCmd = stop; brewName = brew; self.pattern = pattern; self.admin = admin
        self.configs = configs; self.logs = logs; self.browse = browse; self.note = note
    }
    var daemonPlist: String { "/Library/LaunchDaemons/io.github.xamppcp.\(name.lowercased()).plist" }
    var serviceInstalled: Bool {
        kind == .xampp ? FileManager.default.fileExists(atPath: daemonPlist)
                       : FileManager.default.fileExists(atPath: NSHomeDirectory() + "/Library/LaunchAgents/homebrew.mxcl.\(brewName!).plist")
    }
}

let host = sh("hostname").trimmingCharacters(in: .whitespacesAndNewlines)
let TOMCAT = "\(BREW)/opt/tomcat/libexec"
let modules: [Module] = [
    Module("Apache", kind: .xampp, ports: "80, 443", start: "startapache", stop: "stopapache", pattern: "\(XAMPP)/bin/httpd", admin: "http://localhost/",
           configs: [FileEntry(title: "Apache (httpd.conf)", path: "\(XAMPP)/etc/httpd.conf"),
                     FileEntry(title: "Apache (httpd-ssl.conf)", path: "\(XAMPP)/etc/extra/httpd-ssl.conf"),
                     FileEntry(title: "Apache (httpd-xampp.conf)", path: "\(XAMPP)/etc/extra/httpd-xampp.conf"),
                     FileEntry(title: "Apache (httpd-vhosts.conf)", path: "\(XAMPP)/etc/extra/httpd-vhosts.conf"),
                     FileEntry(title: "PHP (php.ini)", path: "\(XAMPP)/etc/php.ini"),
                     FileEntry(title: "phpMyAdmin (config.inc.php)", path: "\(XAMPP)/phpmyadmin/config.inc.php")],
           logs: [FileEntry(title: "Apache (access_log)", path: "\(XAMPP)/logs/access_log"),
                  FileEntry(title: "Apache (error_log)", path: "\(XAMPP)/logs/error_log"),
                  FileEntry(title: "PHP (php_error_log)", path: "\(XAMPP)/logs/php_error_log")],
           browse: "\(XAMPP)/etc"),
    Module("MySQL", kind: .xampp, ports: "3306", start: "startmysql", stop: "stopmysql", pattern: "\(XAMPP)/sbin/(mariadbd|mysqld)", admin: "http://localhost/phpmyadmin/",
           configs: [FileEntry(title: "my.cnf", path: "\(XAMPP)/etc/my.cnf")],
           logs: [FileEntry(title: "mysql_error.log", path: "\(XAMPP)/var/mysql/\(host).err")],
           browse: "\(XAMPP)/var/mysql"),
    Module("ProFTPD", kind: .xampp, ports: "21", start: "startftp", stop: "stopftp", pattern: "\(XAMPP)/sbin/proftpd", admin: nil,
           configs: [FileEntry(title: "proftpd.conf", path: "\(XAMPP)/etc/proftpd.conf")],
           logs: [], browse: "\(XAMPP)/etc", note: "FTP server (FileZilla Server on Windows)"),
    Module("Mailpit", kind: .brew, ports: "1025, 8025", brew: "mailpit", pattern: "\(BREW)/opt/mailpit/bin/mailpit", admin: "http://localhost:8025/",
           configs: [FileEntry(title: "PHP (php.ini) – sendmail_path", path: "\(XAMPP)/etc/php.ini")],
           logs: [FileEntry(title: "mailpit.log", path: "\(BREW)/var/log/mailpit.log")],
           browse: "\(BREW)/var/log", note: "Mail server for testing (Mercury on Windows). PHP mail() is delivered here."),
    Module("Tomcat", kind: .brew, ports: "8080", brew: "tomcat", pattern: "org.apache.catalina.startup.Bootstrap", admin: "http://localhost:8080/",
           configs: [FileEntry(title: "server.xml", path: "\(TOMCAT)/conf/server.xml"),
                     FileEntry(title: "tomcat-users.xml", path: "\(TOMCAT)/conf/tomcat-users.xml"),
                     FileEntry(title: "web.xml", path: "\(TOMCAT)/conf/web.xml")],
           logs: [FileEntry(title: "catalina.out", path: "\(TOMCAT)/logs/catalina.out")],
           browse: "\(TOMCAT)", note: "Java servlet container"),
]

// MARK: - App
final class Panel: NSObject, NSApplicationDelegate, NSWindowDelegate {
    var win: NSWindow!
    var root: Flipped!
    let logView = NSTextView(); let logScroll = NSScrollView()
    var timer: Timer?
    var netWin: NSWindow?
    var helpButton: FlatButton?
    let ud = UserDefaults.standard
    var titleL = Label(), subL = Label()
    var headers: [Label] = []
    var groups: [GroupBox] = []
    let red = NSColor(srgbRed: 1.0, green: 0.38, blue: 0.38, alpha: 1)
    let orange = NSColor(srgbRed: 1.0, green: 0.65, blue: 0.25, alpha: 1)

    func applicationDidFinishLaunching(_ n: Notification) {
        buildMenu()
        let W: CGFloat = 730, H: CGFloat = 510
        win = NSWindow(contentRect: NSRect(x: 0, y: 0, width: W, height: H), styleMask: [.titled, .closable, .miniaturizable], backing: .buffered, defer: false)
        win.title = "\(APP_NAME) \(L("for macOS")) v\(APP_VERSION)"
        win.delegate = self
        root = Flipped(frame: NSRect(x: 0, y: 0, width: W, height: H)); win.contentView = root

        let logo = NSImageView(frame: NSRect(x: 16, y: 12, width: 58, height: 58)); logo.image = NSApp.applicationIconImage; root.addSubview(logo)
        titleL.frame = NSRect(x: 86, y: 14, width: 500, height: 32); titleL.text = APP_NAME; titleL.size = 24; titleL.bold = true
        subL.frame = NSRect(x: 86, y: 45, width: 500, height: 18); subL.text = "\(L("for macOS"))   •   v\(APP_VERSION)"; subL.size = 12
        [titleL, subL].forEach { root.addSubview($0) }

        let right: [(String, String, Selector, String)] = [
            ("Settings", "wrench.and.screwdriver", #selector(panelConfig), "Control Panel settings: theme, language and autostart of modules"),
            ("Netstat", "network", #selector(netstat), "Show all listening TCP ports"),
            ("Shell", "terminal", #selector(shell), "Open Terminal in the XAMPP folder"),
            ("Explorer", "folder", #selector(explorer), "Open the XAMPP folder in Finder"),
            ("htdocs", "globe", #selector(htdocs), "Open htdocs (your websites)"),
            ("Services", "gearshape.2", #selector(services), "Open Activity Monitor"),
            ("Help", "questionmark.circle", #selector(help), "Help and FAQ"),
            ("Quit", "power", #selector(quit), "Quit the Control Panel (servers keep running)")]
        for (i, r) in right.enumerated() {
            let b = FlatButton(L(r.0)); b.symbol = r.1; b.target = self; b.action = r.2; b.toolTip = L(r.3)
            b.frame = NSRect(x: W - 116, y: 12 + CGFloat(i) * 31, width: 104, height: 27); root.addSubview(b)
            if r.0 == "Help" { helpButton = b }
        }

        let box = GroupBox(frame: NSRect(x: 12, y: 74, width: W - 140, height: 196)); box.title = L("Modules"); root.addSubview(box); groups.append(box)
        let cols: [(String, CGFloat, CGFloat)] = [("Service", 18, 58), ("Module", 80, 86), ("PID(s)", 168, 60), ("Port(s)", 230, 74), ("Actions", 308, 280)]
        for c in cols {
            let h = Label(); h.text = L(c.0); h.size = 11; h.weight = .medium; h.frame = NSRect(x: c.1, y: 92, width: c.2, height: 16); h.color = T.header; root.addSubview(h); headers.append(h)
        }
        for (i, m) in modules.enumerated() {
            let y = 112 + CGFloat(i) * 31
            m.service.frame = NSRect(x: 32, y: y + 2, width: 30, height: 24); m.service.target = self; m.service.action = #selector(serviceClick(_:)); m.service.tag = i
            m.service.font = NSFont.systemFont(ofSize: 12, weight: .bold)
            m.label.frame = NSRect(x: 80, y: y + 1, width: 86, height: 26); m.label.text = m.name; m.label.toolTip = m.note.map { L($0) }; m.label.weight = .semibold
            m.pidL.frame = NSRect(x: 168, y: y, width: 60, height: 28); m.pidL.size = 10.5
            m.portL.frame = NSRect(x: 230, y: y + 1, width: 74, height: 26); m.portL.size = 11
            let acts = [m.startB, m.adminB, m.confB, m.logB]
            let sel: [Selector] = [#selector(startStop(_:)), #selector(adminClick(_:)), #selector(configClick(_:)), #selector(logsClick(_:))]
            for (j, b) in acts.enumerated() { b.frame = NSRect(x: 312 + CGFloat(j) * 69, y: y + 2, width: 65, height: 25); b.target = self; b.action = sel[j]; b.tag = i }
            [m.service, m.label, m.pidL, m.portL, m.startB, m.adminB, m.confB, m.logB].forEach { root.addSubview($0) }
        }

        logScroll.frame = NSRect(x: 12, y: 282, width: W - 24, height: H - 294)
        logScroll.hasVerticalScroller = true; logScroll.borderType = .noBorder; logScroll.drawsBackground = true; logScroll.scrollerStyle = .overlay
        logScroll.wantsLayer = true; logScroll.layer?.cornerRadius = 10; logScroll.layer?.masksToBounds = true; logScroll.layer?.borderWidth = 1
        logView.frame = logScroll.contentView.bounds; logView.autoresizingMask = [.width]; logView.isEditable = false
        logView.textContainerInset = NSSize(width: 8, height: 8); logScroll.documentView = logView; root.addSubview(logScroll)

        applyTheme()
        win.center(); win.setFrameAutosaveName("XAMPPControlPanelMain"); win.makeKeyAndOrderFront(nil); NSApp.activate(ignoringOtherApps: true)
        boot()
    }

    func applyTheme() {
        win.appearance = NSAppearance(named: T.dark ? .darkAqua : .aqua)
        win.backgroundColor = T.window; root.bg = T.window
        titleL.color = T.text; subL.color = T.header
        headers.forEach { $0.color = T.header }
        logView.backgroundColor = T.logBg; logScroll.backgroundColor = T.logBg; logScroll.layer?.borderColor = T.groupBorder.cgColor
        groups.forEach { $0.needsDisplay = true }
        refresh(initial: true)
        root.subviews.forEach { $0.needsDisplay = true }
    }

    func buildMenu() {
        let main = NSMenu()
        let appItem = NSMenuItem(); main.addItem(appItem); let appMenu = NSMenu()
        appMenu.addItem(withTitle: L("About %@", APP_NAME), action: #selector(about), keyEquivalent: "")
        appMenu.addItem(.separator())
        appMenu.addItem(withTitle: L("Settings…"), action: #selector(panelConfig), keyEquivalent: ",")
        appMenu.addItem(.separator())
        appMenu.addItem(withTitle: L("Quit XAMPP Control Panel"), action: #selector(quit), keyEquivalent: "q"); appItem.submenu = appMenu
        let editItem = NSMenuItem(); main.addItem(editItem); let edit = NSMenu(title: L("Edit"))
        edit.addItem(withTitle: L("Copy"), action: #selector(NSText.copy(_:)), keyEquivalent: "c")
        edit.addItem(withTitle: L("Select All"), action: #selector(NSText.selectAll(_:)), keyEquivalent: "a")
        edit.addItem(withTitle: L("Clear Log"), action: #selector(clearLog), keyEquivalent: "k"); editItem.submenu = edit
        NSApp.mainMenu = main
    }

    // MARK: log
    func log(_ tag: String, _ msg: String, _ color: NSColor? = nil) {
        let f = DateFormatter(); f.dateFormat = "HH:mm:ss"
        let mono = NSFont.monospacedSystemFont(ofSize: 11, weight: .regular)
        let s = NSMutableAttributedString()
        s.append(NSAttributedString(string: f.string(from: Date()) + "  ", attributes: [.font: mono, .foregroundColor: T.logTime]))
        s.append(NSAttributedString(string: ("[" + tag + "]").padding(toLength: 10, withPad: " ", startingAt: 0) + " ", attributes: [.font: mono, .foregroundColor: tag == "main" ? T.logMain : T.logModule]))
        s.append(NSAttributedString(string: msg + "\n", attributes: [.font: mono, .foregroundColor: color ?? T.text]))
        logView.textStorage?.append(s); logView.scrollToEndOfDocument(nil)
    }
    @objc func clearLog() { logView.string = "" }
    func statusMsg(_ m: Module) -> String { L(m.running ? "Status change detected: running" : "Status change detected: stopped") }

    func boot() {
        log("main", L("Initializing Control Panel"))
        let ver = (try? String(contentsOfFile: "\(XAMPP)/lib/VERSION", encoding: .utf8))?.trimmingCharacters(in: .whitespacesAndNewlines) ?? "?"
        log("main", "macOS \(ProcessInfo.processInfo.operatingSystemVersionString)")
        log("main", L("XAMPP Version: %@", ver.components(separatedBy: "-").first ?? ver))
        log("main", L("Control Panel Version: %@", APP_VERSION))
        log("main", L("Admin rights are requested when starting or stopping XAMPP modules"))
        log("main", L("XAMPP Installation Directory: \"%@\"", XAMPP + "/"))
        log("main", L("Checking for prerequisites"))
        var ok = true
        if !FileManager.default.fileExists(atPath: "\(XAMPP)/xampp") { log("main", L("XAMPP not found in %@ – install XAMPP from apachefriends.org", XAMPP), red); ok = false }
        for m in modules where m.kind == .brew && !m.available { log("main", L("%@ is not installed (optional): brew install %@", m.name, m.brewName!), orange) }
        if ok { log("main", L("All prerequisites found")) }
        log("main", L("Initializing Modules"))
        refresh(initial: true)
        for m in modules where m.running { log(m.name, L("%@ is already running on port %@", m.name, m.ports)) }
        log("main", L("Starting Check-Timer"))
        log("main", L("Control Panel Ready"))
        timer = Timer.scheduledTimer(withTimeInterval: 1.5, repeats: true) { [weak self] _ in self?.refresh(initial: false) }
        let auto = modules.filter { $0.available && ud.bool(forKey: "autostart.\($0.name)") && !$0.running }
        if !auto.isEmpty { log("main", L("Autostart active: starting...")); autostart(auto) }
    }

    func autostart(_ list: [Module]) {
        guard let m = list.first else { return }
        startStopModule(m)
        DispatchQueue.main.asyncAfter(deadline: .now() + 4) { self.autostart(Array(list.dropFirst())) }
    }

    func refresh(initial: Bool) {
        for m in modules {
            if let p = m.pattern { m.pids = sh("pgrep -f \(q(p))").split(separator: "\n").map(String.init) }
            let r = m.running
            if !initial, let last = m.lastRunning, last != r, !m.busy { log(m.name, statusMsg(m)) }
            m.lastRunning = r
            m.label.bg = r ? T.running : nil
            m.label.color = !m.available ? T.dimText : r ? T.runningText : T.text
            m.pidL.text = r ? m.pids.prefix(2).joined(separator: "\n") : ""; m.pidL.color = T.text
            m.portL.text = r ? m.ports : ""; m.portL.color = T.text
            if !m.busy { m.startB.title = L(r ? "Stop" : "Start") }
            let svc = m.serviceInstalled
            m.service.title = svc ? "✔" : "✖"
            m.service.textColor = svc ? NSColor(srgbRed: 0.25, green: 0.85, blue: 0.35, alpha: 1) : NSColor(srgbRed: 0.95, green: 0.27, blue: 0.27, alpha: 1)
            m.service.toolTip = svc ? L("%@ starts automatically with macOS. Click to remove.", m.name) : L("Click to install %@ as a service (start automatically with macOS)", m.name)
            m.startB.isEnabled = m.available && !m.busy; m.confB.isEnabled = m.available; m.logB.isEnabled = m.available
            m.adminB.isEnabled = m.available && m.admin != nil; m.service.isEnabled = m.available
            [m.service, m.label, m.pidL, m.portL, m.startB, m.adminB, m.confB, m.logB].forEach { $0.needsDisplay = true }
        }
    }

    // MARK: module actions
    @objc func startStop(_ b: NSButton) { startStopModule(modules[b.tag]) }

    func portOwner(_ port: String) -> String {
        guard let l = listeners().first(where: { $0.port == port }) else { return "" }
        return "\(l.name) (PID \(l.pid))"
    }

    func startStopModule(_ m: Module) {
        guard m.available, !m.busy else { return }
        let starting = !m.running
        if starting {
            for p in m.ports.components(separatedBy: ", ") where !p.isEmpty {
                let o = portOwner(p)
                if !o.isEmpty {
                    log(m.name, L("Problem detected!"), red)
                    log(m.name, L("Port %@ in use by \"%@\"!", p, o), red)
                    log(m.name, L("%@ WILL NOT start without the configured ports free!", m.name), red)
                    log(m.name, L("You need to uninstall/disable/reconfigure the blocking application"), red)
                    log(m.name, L("or reconfigure %@ to listen on a different port", m.name), red)
                    return
                }
            }
        }
        m.busy = true; m.startB.title = L(starting ? "Starting" : "Stopping"); m.startB.isEnabled = false; m.startB.needsDisplay = true
        log(m.name, L(starting ? "Attempting to start %@ app..." : "Attempting to stop %@ app...", m.name))
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.05) {
            var result: (ok: Bool, out: String)
            if m.kind == .xampp {
                result = runAdmin("\(XAMPP)/xampp \(starting ? m.startCmd! : m.stopCmd!)")
            } else {
                let out = sh("\(BREW)/bin/brew services \(starting ? (m.serviceInstalled ? "start" : "run") : "stop") \(m.brewName!)")
                result = (!out.lowercased().contains("error"), out)
            }
            if !result.ok {
                self.log(m.name, result.out == "cancel" ? L("Action cancelled by user") : L("Error: %@", result.out), self.red)
            } else {
                for line in result.out.split(whereSeparator: { $0 == "\r" || $0 == "\n" }) {
                    let l = line.trimmingCharacters(in: .whitespaces)
                    if l.isEmpty || l.hasPrefix("XAMPP: Starting") || l.hasPrefix("XAMPP: Stopping") || l.hasPrefix("==>") { continue }
                    self.log(m.name, l.replacingOccurrences(of: "XAMPP: ", with: ""), l.lowercased().contains("error") || l.lowercased().contains("fail") ? self.red : nil)
                }
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + (m.kind == .brew ? 2.5 : 1.2)) {
                m.busy = false
                self.refresh(initial: true)
                self.log(m.name, self.statusMsg(m))
                if starting && !m.running { self.log(m.name, L("%@ did not start. Check the Logs button for details.", m.name), self.red) }
            }
        }
    }

    @objc func serviceClick(_ b: NSButton) {
        let m = modules[b.tag]
        let install = !m.serviceInstalled
        log("main", L(install ? "Installing %@ as service..." : "Uninstalling %@ service...", m.name))
        if m.kind == .xampp {
            let cmd: String
            if install {
                let label = "io.github.xamppcp.\(m.name.lowercased())"
                let plist = """
                <?xml version="1.0" encoding="UTF-8"?><!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd"><plist version="1.0"><dict><key>Label</key><string>\(label)</string><key>ProgramArguments</key><array><string>\(XAMPP)/xampp</string><string>\(m.startCmd!)</string></array><key>RunAtLoad</key><true/></dict></plist>
                """
                let tmp = NSTemporaryDirectory() + "\(label).plist"
                try? plist.write(toFile: tmp, atomically: true, encoding: .utf8)
                cmd = "cp \(q(tmp)) \(q(m.daemonPlist)) && chown root:wheel \(q(m.daemonPlist)) && chmod 644 \(q(m.daemonPlist))"
            } else {
                cmd = "rm -f \(q(m.daemonPlist))"
            }
            let r = runAdmin(cmd)
            log("main", r.ok ? L("Successful!") : (r.out == "cancel" ? L("Action cancelled by user") : L("Error: %@", r.out)), r.ok ? nil : red)
        } else {
            let out = sh("\(BREW)/bin/brew services \(install ? "start" : "stop") \(m.brewName!)")
            let bad = out.lowercased().contains("error")
            log("main", bad ? L("Error: %@", out) : L("Successful!"), bad ? red : nil)
        }
        refresh(initial: true)
    }

    @objc func adminClick(_ b: NSButton) {
        let m = modules[b.tag]; guard let u = m.admin, let url = URL(string: u) else { return }
        if !m.running { log(m.name, L("%@ is not running – start it first", m.name), orange) }
        NSWorkspace.shared.open(url)
    }

    func popup(_ items: [FileEntry], browse: String?, tag: String, under b: NSButton) {
        let menu = NSMenu()
        for e in items { let it = NSMenuItem(title: e.title, action: #selector(openFile(_:)), keyEquivalent: ""); it.representedObject = e.path; it.target = self; menu.addItem(it) }
        if let br = browse { if !items.isEmpty { menu.addItem(.separator()) }; let it = NSMenuItem(title: "<Browse> [\(tag)]", action: #selector(openFolder(_:)), keyEquivalent: ""); it.representedObject = br; it.target = self; menu.addItem(it) }
        menu.appearance = NSAppearance(named: T.dark ? .darkAqua : .aqua)
        menu.popUp(positioning: nil, at: NSPoint(x: 0, y: b.bounds.height + 2), in: b)
    }
    @objc func configClick(_ b: NSButton) { let m = modules[b.tag]; popup(m.configs, browse: m.browse, tag: m.name, under: b) }
    @objc func logsClick(_ b: NSButton) { let m = modules[b.tag]; popup(m.logs, browse: m.kind == .xampp ? "\(XAMPP)/logs" : m.browse, tag: m.name, under: b) }
    @objc func openFile(_ i: NSMenuItem) {
        guard let p = i.representedObject as? String else { return }
        if !FileManager.default.fileExists(atPath: p) { log("main", L("File not found: %@", p), red); return }
        sh("open -t \(q(p))"); log("main", L("Opening \"%@\"", p))
    }
    @objc func openFolder(_ i: NSMenuItem) { if let p = i.representedObject as? String { NSWorkspace.shared.open(URL(fileURLWithPath: p)) } }

    // MARK: right column
    @objc func netstat() {
        func pad(_ s: String, _ n: Int) -> String { s.padding(toLength: max(n, s.count + 1), withPad: " ", startingAt: 0) }
        var out = pad("Proto", 8) + pad("Address", 18) + pad("Port", 8) + pad("PID", 9) + "Name\n"
        for l in listeners() { out += pad(l.proto, 8) + pad(l.address, 18) + pad(l.port, 8) + pad(l.pid, 9) + l.name + "\n" }
        let w = NSWindow(contentRect: NSRect(x: 0, y: 0, width: 600, height: 400), styleMask: [.titled, .closable, .resizable], backing: .buffered, defer: false)
        w.title = L("Netstat – TCP Listening sockets"); w.appearance = NSAppearance(named: T.dark ? .darkAqua : .aqua); w.isReleasedWhenClosed = false
        let sv = NSScrollView(frame: w.contentView!.bounds); sv.autoresizingMask = [.width, .height]; sv.hasVerticalScroller = true
        let tv = NSTextView(frame: sv.contentView.bounds); tv.autoresizingMask = [.width]; tv.isEditable = false
        tv.backgroundColor = T.logBg; tv.textColor = T.text; tv.textContainerInset = NSSize(width: 8, height: 8)
        tv.font = NSFont.monospacedSystemFont(ofSize: 11, weight: .regular); tv.string = out; sv.documentView = tv; w.contentView = sv
        w.center(); w.makeKeyAndOrderFront(nil); netWin = w
    }
    @objc func shell() { sh("open -a Terminal \(q(XAMPP))"); log("main", L("Opening Terminal in \"%@\"", XAMPP)) }
    @objc func explorer() { NSWorkspace.shared.open(URL(fileURLWithPath: "/Applications/XAMPP")); log("main", L("Executing \"%@\"", "/Applications/XAMPP")) }
    @objc func htdocs() { NSWorkspace.shared.open(URL(fileURLWithPath: "\(XAMPP)/htdocs")); log("main", L("Executing \"%@\"", "\(XAMPP)/htdocs")) }
    @objc func services() { NSWorkspace.shared.open(URL(fileURLWithPath: "/System/Applications/Utilities/Activity Monitor.app")) }
    @objc func help() {
        guard let btn = helpButton else { return }
        let menu = NSMenu()
        let a = NSMenuItem(title: L("Project page"), action: #selector(openURL(_:)), keyEquivalent: ""); a.representedObject = REPO_URL; a.target = self; menu.addItem(a)
        let b = NSMenuItem(title: L("XAMPP for macOS FAQ"), action: #selector(openURL(_:)), keyEquivalent: ""); b.representedObject = "https://www.apachefriends.org/faq_osx.html"; b.target = self; menu.addItem(b)
        menu.appearance = NSAppearance(named: T.dark ? .darkAqua : .aqua)
        menu.popUp(positioning: nil, at: NSPoint(x: 0, y: btn.bounds.height + 2), in: btn)
    }
    @objc func openURL(_ i: NSMenuItem) { if let s = i.representedObject as? String, let u = URL(string: s) { NSWorkspace.shared.open(u) } }
    @objc func quit() { NSApp.terminate(nil) }
    @objc func about() {
        let a = NSAlert(); a.messageText = "\(APP_NAME) \(L("for macOS")) \(APP_VERSION)"
        a.informativeText = L("Unofficial native control panel for XAMPP on macOS.\nNot affiliated with Apache Friends. XAMPP is a trademark of Apache Friends.") + "\n\n" + REPO_URL
        a.icon = NSApp.applicationIconImage; a.window.appearance = NSAppearance(named: T.dark ? .darkAqua : .aqua); a.runModal()
    }

    @objc func panelConfig() {
        let a = NSAlert(); a.messageText = L("Configuration of Control Panel")
        a.informativeText = L("Theme, language and autostart of modules (started when the Control Panel opens):")
        let avail = modules.filter { $0.available }
        let h = 70 + CGFloat(avail.count) * 24
        let v = NSView(frame: NSRect(x: 0, y: 0, width: 300, height: h))
        func lbl(_ s: String, _ y: CGFloat) { let t = NSTextField(labelWithString: s); t.frame = NSRect(x: 0, y: y + 3, width: 70, height: 18); v.addSubview(t) }
        lbl(L("Theme"), h - 26)
        let theme = NSSegmentedControl(labels: [L("Dark"), L("Light")], trackingMode: .selectOne, target: nil, action: nil)
        theme.selectedSegment = T.dark ? 0 : 1; theme.frame = NSRect(x: 72, y: h - 26, width: 170, height: 24); v.addSubview(theme)
        lbl(L("Language"), h - 56)
        let lang = NSSegmentedControl(labels: ["English", "Polski"], trackingMode: .selectOne, target: nil, action: nil)
        lang.selectedSegment = LANG == "pl" ? 1 : 0; lang.frame = NSRect(x: 72, y: h - 56, width: 170, height: 24); v.addSubview(lang)
        var boxes: [NSButton] = []
        for (i, m) in avail.enumerated() {
            let c = NSButton(checkboxWithTitle: L("Autostart %@", m.name), target: nil, action: nil); c.state = ud.bool(forKey: "autostart.\(m.name)") ? .on : .off
            c.frame = NSRect(x: 0, y: h - 88 - CGFloat(i) * 24, width: 260, height: 20); v.addSubview(c); boxes.append(c)
        }
        a.accessoryView = v; a.addButton(withTitle: L("Save")); a.addButton(withTitle: L("Abort")); a.window.appearance = NSAppearance(named: T.dark ? .darkAqua : .aqua)
        guard a.runModal() == .alertFirstButtonReturn else { return }
        for (i, m) in avail.enumerated() { ud.set(boxes[i].state == .on, forKey: "autostart.\(m.name)") }
        ud.set(theme.selectedSegment == 0 ? "dark" : "light", forKey: "theme")
        let newLang = lang.selectedSegment == 1 ? "pl" : "en"
        ud.set(newLang, forKey: "lang"); ud.synchronize()
        if newLang != LANG {
            // Relaunch so every label is rebuilt in the new language. Servers keep running.
            let path = Bundle.main.bundlePath
            sh("(sleep 0.6; open \(q(path))) >/dev/null 2>&1 &")
            NSApp.terminate(nil); return
        }
        T = theme.selectedSegment == 0 ? .dark : .light
        let old = logView.string; logView.string = ""
        logView.textStorage?.append(NSAttributedString(string: old, attributes: [.font: NSFont.monospacedSystemFont(ofSize: 11, weight: .regular), .foregroundColor: T.text]))
        applyTheme()
        log("main", L("Configuration saved"))
    }

    func applicationShouldTerminateAfterLastWindowClosed(_ s: NSApplication) -> Bool { true }
}

let app = NSApplication.shared
let delegate = Panel()
app.delegate = delegate
app.setActivationPolicy(.regular)
app.run()
