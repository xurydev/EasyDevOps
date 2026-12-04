var builder = WebApplication.CreateBuilder(args);
var app = builder.Build();

app.MapGet("/", () => Results.Content("""
<!DOCTYPE html>
<html lang="nl">
<head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>EasyDevOps - ITM</title>
    <style>
        body { font-family: 'Segoe UI', Arial, sans-serif; background: #0f172a; color: #f8fafc; display: flex; justify-content: center; align-items: center; height: 100vh; margin: 0; }
        .card { background: #1e293b; border: 1px solid #334155; border-radius: 16px; padding: 48px; text-align: center; box-shadow: 0 20px 40px rgba(0,0,0,0.4); max-width: 480px; }
        h1 { font-size: 2.5rem; margin: 20px 0 8px; letter-spacing: 1px; color: #38bdf8; }
        p { color: #94a3b8; font-size: 1.05rem; margin: 0; }
        .badge { display: inline-block; margin-top: 20px; padding: 6px 14px; background: #0284c7; color: #fff; border-radius: 999px; font-size: 0.85rem; font-weight: 600; }
    </style>
</head>
<body>
    <div class="card">
        <svg width="140" height="140" viewBox="0 0 140 140" xmlns="http://www.w3.org/2000/svg">
            <circle cx="70" cy="70" r="64" fill="#0284c7" stroke="#38bdf8" stroke-width="4"/>
            <path d="M25 82 L115 82 M35 66 L105 66 M45 50 L95 50" stroke="#bae6fd" stroke-width="3" stroke-linecap="round"/>
            <rect x="30" y="54" width="80" height="32" rx="6" fill="#0f172a"/>
            <text x="70" y="76" font-family="Segoe UI, Arial, sans-serif" font-size="22" font-weight="bold" fill="#ffffff" text-anchor="middle">ITM</text>
        </svg>
        <h1>EasyDevOps</h1>
        <p>Internationale Transport Maatschappij &mdash; DevOps Portal (.NET 8)</p>
        <span class="badge">Build &amp; Deployment Ready</span>
    </div>
</body>
</html>
""", "text/html"));

app.Run();
