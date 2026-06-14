# Arman Shrivastava — Portfolio

Personal portfolio website for Arman Shrivastava, MLOps & DevOps Engineer.

🔗 **Live site:** `https://ArmanShrivastava.github.io/portfolio`

## Quick Deploy to GitHub Pages

```bash
# 1. Create a new repo on GitHub named "portfolio"
# 2. Clone and push
git init
git add .
git commit -m "feat: launch portfolio site"
git branch -M main
git remote add origin https://github.com/ArmanShrivastava/portfolio.git
git push -u origin main

# 3. Go to: GitHub repo → Settings → Pages → Source: Deploy from branch → main → / (root)
# 4. Your site will be live at https://ArmanShrivastava.github.io/portfolio
```

## Add EmailJS (so contact form sends emails)

1. Sign up free at [emailjs.com](https://www.emailjs.com)
2. Add Gmail service → create a template with variables: `{{name}}`, `{{email}}`, `{{subject}}`, `{{message}}`
3. In `index.html`, add before `</body>`:
```html
<script src="https://cdn.jsdelivr.net/npm/@emailjs/browser@4/dist/email.min.js"></script>
<script>emailjs.init("YOUR_PUBLIC_KEY");</script>
```
4. In the contact form handler, uncomment the `emailjs.send(...)` block and fill in your Service ID + Template ID.

## Tech Stack

- Pure HTML/CSS/JS — zero build step, zero dependencies
- Canvas API — animated node/connection background
- SVG ray curve — scroll-progress beam animation
- CSS custom properties — full dark theme
- IntersectionObserver — scroll-reveal & counter animations
- Deploys anywhere: GitHub Pages, Netlify, Vercel, Cloudflare Pages

## Sections

| # | Section | Feature |
|---|---------|---------|
| 0 | Hero | Terminal typing animation, `$ whoami` |
| 1 | About | Rotating avatar ring, profile |
| 2 | Skills | `kubectl get skills` table + category cards |
| 3 | Experience | CI/CD pipeline timeline: Wipro → ParentPay → GEDU → **Volkswagen** |
| 4 | Projects | SMS-AIOP, GPU Predictive Maintenance (in-progress badge) |
| 5 | Learning | Live log stream (CUDA, Triton, DDP) |
| 6 | AIOps Academy | YouTube channel card |
| 7 | Certifications | AZ-400 + awards |
| 8 | Contact | Form + mailto fallback |

## Customization

All content is in `index.html`. Key areas to update:
- **EmailJS**: contact form handler (~line 490)
- **Stats counters**: `data-target` attributes in hero section
- **Log entries**: `logs` array in the Learning Log script block
- **Project links**: update GitHub/demo URLs in project cards
