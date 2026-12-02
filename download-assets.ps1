# Run from the folder that contains index.html:  powershell -ExecutionPolicy Bypass -File .\download-assets.ps1
# These Figma asset links are temporary (about 7 days). If they have expired, ask Claude to fetch fresh ones.
New-Item -ItemType Directory -Force -Path assets | Out-Null
$a = @{
  'logo.png'          = 'https://www.figma.com/api/mcp/asset/1217d432-b200-471c-bc8a-2bff39e7a09b/6e17e.png'
  'hero.png'          = 'https://www.figma.com/api/mcp/asset/5ddd5f3e-5425-48ee-853c-be5aeb7f6557/8fce5.png'
  'black-tea.png'     = 'https://www.figma.com/api/mcp/asset/7e80ce77-134e-4f62-90c4-14a945a0a833/a7530.png'
  'green-tea.png'     = 'https://www.figma.com/api/mcp/asset/7e80ce77-134e-4f62-90c4-14a945a0a833/2b5d9.png'
  'specialty-tea.png' = 'https://www.figma.com/api/mcp/asset/7e80ce77-134e-4f62-90c4-14a945a0a833/8a9b8.png'
  'whole-spices.png'  = 'https://www.figma.com/api/mcp/asset/7e80ce77-134e-4f62-90c4-14a945a0a833/d5411.png'
  'ground-spices.png' = 'https://www.figma.com/api/mcp/asset/7e80ce77-134e-4f62-90c4-14a945a0a833/70f6c.png'
  'custom-spices.png' = 'https://www.figma.com/api/mcp/asset/7e80ce77-134e-4f62-90c4-14a945a0a833/6676a.png'
  'about.png'         = 'https://www.figma.com/api/mcp/asset/b9d02a77-6f1b-46f1-bca2-9146943bb29d/f4591.png'
  'final-cta.png'     = 'https://www.figma.com/api/mcp/asset/3c1f1fe6-a76c-4a43-b6a7-25684b70335b/10fd3.png'
}
foreach ($k in $a.Keys) {
  Invoke-WebRequest -Uri $a[$k] -OutFile "assets/$k"
  Write-Host "Downloaded $k"
}
