import Foundation

enum SiteGenerator {
    static func makeHTML(brief: String, style: String) -> String {
        let title = brief.split(separator: " ").prefix(7).joined(separator: " ")
        let safeTitle = title.replacingOccurrences(of: "<", with: "&lt;")
        let safeBrief = brief.replacingOccurrences(of: "<", with: "&lt;")
        return """
        <!doctype html><html><head><meta name="viewport" content="width=device-width,initial-scale=1"><style>
        :root{color-scheme:dark}*{box-sizing:border-box}body{margin:0;background:#09090b;color:#f5f5f5;font-family:-apple-system,BlinkMacSystemFont,sans-serif}main{min-height:100vh;padding:12vw 8vw;display:grid;align-content:center;gap:24px;background:radial-gradient(circle at 70% 20%,#4338ca55,transparent 45%)}.tag{color:#a5b4fc;text-transform:uppercase;letter-spacing:.18em;font-size:12px}h1{font-size:clamp(42px,10vw,96px);line-height:.95;margin:0;max-width:900px}p{font-size:18px;line-height:1.5;max-width:620px;color:#c4c4cc}.button{display:inline-block;padding:16px 22px;border:1px solid #ffffff33;border-radius:999px;background:#ffffff12;color:white;text-decoration:none;width:max-content}
        </style></head><body><main><div class="tag">(style)</div><h1>(safeTitle.isEmpty ? "Новый проект" : safeTitle)</h1><p>(safeBrief)</p><a class="button" href="#start">Начать проект →</a></main></body></html>
        """
    }
}
