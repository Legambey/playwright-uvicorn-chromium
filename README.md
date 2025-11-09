# playwright-uvicorn-chromium

Image Docker pour Pterodactyl Panel incluant Python 3.12, Playwright avec Chromium, et Uvicorn/FastAPI.

Ce projet a été créé pour faciliter le déploiement d'APIs de web scraping sur Pterodactyl, permettant d'extraire et traiter des données de sites web de manière automatisée et scalable.

## 📦 Image Docker

L'image est disponible sur GitHub Container Registry :

```bash
ghcr.io/legambey/playwright-uvicorn-chromium:latest
```

## 🚀 Fonctionnalités

- **Python 3.12** (slim) - Version récente et optimisée
- **Playwright** - Framework d'automatisation de navigateur avec Chromium préinstallé
- **Uvicorn** - Serveur ASGI haute performance
- **FastAPI** - Framework web moderne (préinstallé)
- **Environnement Pterodactyl** - Configuration optimisée pour Pterodactyl Panel
- **Web Scraping Ready** - Parfait pour créer des APIs de scraping avec rendu JavaScript

## 💡 Cas d'usage

Ce container est idéal pour :
- Créer des APIs de web scraping avec rendu JavaScript
- Extraire des données de sites web dynamiques (SPA, React, Vue, etc.)
- Automatiser la navigation et l'interaction avec des sites web
- Générer des captures d'écran de pages web
- Tester des sites web de manière automatisée

## 📋 Prérequis

- Pterodactyl Panel installé et configuré
- Accès au panel pour créer/modifier des eggs

## 🛠️ Installation

### 1. Configuration de l'Egg Pterodactyl

Créez ou modifiez un egg dans votre Pterodactyl Panel avec les paramètres suivants :

**Docker Image:**
```
ghcr.io/legambey/playwright-uvicorn-chromium:latest
```

**Startup Command:**
```bash
uvicorn main:app --host 0.0.0.0 --port {{SERVER_PORT}}
```

### 2. Variables d'environnement

| Variable | Description | Valeur par défaut |
|----------|-------------|-------------------|
| `STARTUP` | Commande de démarrage | `uvicorn main:app --host 0.0.0.0 --port {{SERVER_PORT}}` |
| `SERVER_PORT` | Port du serveur | Défini par Pterodactyl |

## 📝 Utilisation

### Exemple d'API de scraping avec FastAPI et Playwright

Créez un fichier `main.py` dans votre serveur :

```python
from fastapi import FastAPI
from playwright.async_api import async_playwright
from fastapi.responses import JSONResponse

app = FastAPI()

@app.get("/")
async def root():
    return {"message": "API de Web Scraping - Playwright + Uvicorn + FastAPI"}

@app.get("/scrape")
async def scrape_website(url: str):
    """
    Scrape le contenu d'un site web
    Exemple: /scrape?url=https://example.com
    """
    async with async_playwright() as p:
        browser = await p.chromium.launch(headless=True)
        page = await browser.new_page()
        
        try:
            await page.goto(url, wait_until="networkidle")
            
            # Extraire le titre et le contenu
            title = await page.title()
            content = await page.content()
            
            await browser.close()
            
            return {
                "status": "success",
                "url": url,
                "title": title,
                "content_length": len(content)
            }
        except Exception as e:
            await browser.close()
            return JSONResponse(
                status_code=500,
                content={"status": "error", "message": str(e)}
            )

@app.get("/screenshot")
async def take_screenshot(url: str):
    """
    Prend une capture d'écran d'un site web
    Exemple: /screenshot?url=https://example.com
    """
    async with async_playwright() as p:
        browser = await p.chromium.launch(headless=True)
        page = await browser.new_page()
        await page.goto(url, wait_until="networkidle")
        screenshot = await page.screenshot(full_page=True)
        await browser.close()
        
        return {"status": "success", "url": url, "screenshot_size": len(screenshot)}
```

## 🔧 Dépendances incluses

- `playwright` - Automatisation de navigateur
- `uvicorn` - Serveur ASGI
- `fastapi` - Framework web
- `chromium` - Navigateur (via Playwright)
- Dépendances système pour Chromium (libx11, libnss3, etc.)

## 📚 Structure des fichiers

```
.
├── Dockerfile          # Configuration de l'image Docker
├── entrypoint.sh      # Script de démarrage
└── README.md          # Documentation
```

## 🔒 Sécurité

- L'application s'exécute avec un utilisateur non-root (`container`)
- Playwright installé dans un répertoire dédié avec permissions appropriées
- Image basée sur `python:3.12-slim` pour minimiser la surface d'attaque

## 🐛 Dépannage

### Le serveur ne démarre pas

Vérifiez les logs dans le panel Pterodactyl pour voir les erreurs de démarrage.

### Chromium ne se lance pas

Assurez-vous que les dépendances système sont bien installées (elles le sont dans cette image).

### Port déjà utilisé

Vérifiez que le port configuré dans Pterodactyl n'est pas utilisé par un autre service.

## 📄 Licence

Ce projet est open source. L'image Docker est basée sur les outils suivants :
- Python (PSF License)
- Playwright (Apache 2.0)
- Chromium (BSD-style license)

## 🤝 Contribution

Les contributions sont les bienvenues ! N'hésitez pas à ouvrir une issue ou une pull request.

## 📮 Support

Pour toute question ou problème, ouvrez une issue sur le repository GitHub.

---

**Maintenu par:** [Legambey](https://github.com/Legambey)