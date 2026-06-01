# 🎯 Swiss Market CV Strategy – 3 Targeted Variants

This repository implements a **strategic 3-CV approach** optimized for the Swiss job market, particularly in banking, insurance, and regulated industries.

## Why 3 CVs?

Swiss hiring is highly structured. Different roles are evaluated by different people with different priorities:
- **Architects** want technical depth and architectural decisions
- **Directors/CIOs** want leadership, governance, and business outcomes  
- **Founders/CEOs** want pragmatism, hands-on capability, and rapid execution

Using the **same CV for all roles** dilutes your positioning. These 3 variants share identical facts but with **sharply differentiated framing** for maximum impact.

---

## 📋 The 3 CV Variants

### CV #1: Principal Cloud & Modernization Architect
**File:** `cv-principal-architect.pdf`

**Target Roles:**
- Principal / Lead Architect
- Staff / Distinguished Engineer
- AWS / GCP / Bank Architecture roles

**Who Reads It:**
- Senior Architects
- Hiring Managers
- Technical Interviewers

**Focus:**
- ✅ Architecture decisions and trade-offs
- ✅ Legacy-to-cloud modernization
- ✅ Resilience, DR, HA, DORA principles
- ✅ Hands-on technical credibility
- ✅ System design at scale

**Language:**
- Technical and precise
- Emphasizes constraints, decisions, outcomes
- Shows influence on architecture
- Demonstrates hands-on depth (certifications, implementation details)

**Length:** 2-3 pages

---

### CV #2: Director of Cloud & Architecture
**File:** `cv-director-architecture.pdf`

**Target Roles:**
- Director of Architecture / IT
- Head of Cloud
- Enterprise Architecture Lead
- IT Transformation Manager

**Who Reads It:**
- CIOs, CTOs
- HR Business Partners
- Enterprise IT Leadership

**Focus:**
- ✅ Leadership and decision-making authority
- ✅ Governance, risk, compliance (DORA, GDPR, security)
- ✅ Budget responsibility and program scale
- ✅ Stakeholder management (C-level, risk, audit)
- ✅ Transformation programs and outcomes

**Language:**
- Executive and strategic
- Business-first, not tool-first
- Shows ownership, influence, accountability
- Bridges technology, compliance, and business

**Length:** 2-3 pages

---

### CV #3: CTO / Fractional CTO / Advisor
**File:** `cv-cto-fractional.pdf`

**Target Roles:**
- CTO (Startup / Scale-up)
- Fractional CTO
- Technical Advisor
- VP of Engineering

**Who Reads It:**
- Startup Founders
- Scale-up CEOs
- Boards and Investors
- Innovation-driven companies

**Focus:**
- ✅ Founder and CTO experience (0→35 people)
- ✅ Building and scaling teams
- ✅ MVP to production to scale
- ✅ Legacy rescue and turnaround situations
- ✅ Pragmatic architecture decisions
- ✅ Business impact over perfection

**Language:**
- Direct and narrative
- Storytelling approach
- Pragmatic, no corporate jargon
- Shows hands-on credibility
- Demonstrates decision-making rationale

**Length:** 2 pages (max)

---

### CV #4: Lecturer / Academic
**File:** `cv-lecturer-academic.pdf`

**Target Roles:**
- Lecturer in Business Analytics, AI & Information Systems
- University/Business School Instructor
- Part-time Academic
- Corporate Training Lead

**Who Reads It:**
- Academic hiring committees
- Deans and Department Heads
- HR at business schools
- Training institute directors

**Focus:**
- ✅ Teaching and training experience (PLB Consultant, AWS Immersion Days)
- ✅ Subject-matter expertise in AI/ML, Business Analytics, Information Systems
- ✅ Research foundation (INRIA/IRISA)
- ✅ Industry credibility with real-world case studies
- ✅ Conference speaking and thought leadership
- ✅ 9 cloud certifications demonstrating continuous learning

**Language:**
- Academic yet practical
- Emphasizes pedagogy and knowledge transfer
- Bridges industry and academia
- Shows real-world cases applicable to teaching
- Demonstrates communication skills

**Length:** 3 pages

---

## 🚀 Quick Start

### Build All 3 CVs
```bash
make all-swiss
```

This generates:
- `cv-principal-architect.pdf`
- `cv-director-architecture.pdf`  
- `cv-cto-fractional.pdf`

### Build Individual CVs
```bash
make principal   # CV #1: Principal Architect
make director    # CV #2: Director of Architecture
make cto         # CV #3: CTO/Fractional CTO
```

### View All Options
```bash
make help
```

---

## 📁 Repository Structure

```
my-cv/
├── cv-principal-architect.tex       # CV #1: Principal Architect
├── cv-director-architecture.tex     # CV #2: Director of Architecture
├── cv-cto-fractional.tex           # CV #3: CTO/Fractional CTO
│
├── common/                          # Shared components
│   ├── personal_info.tex           # Contact info (shared)
│   └── education.tex               # Education & certifications (shared)
│
├── fonts/                           # Required fonts
├── awesome-cv.cls                   # LaTeX class file
├── fontawesome.sty                  # Font icons
├── Makefile                         # Build system
└── README.md                        # This file
```

**Why this structure?**
- ✅ **Shared content** (`common/`) ensures consistency
- ✅ **Separate main files** allow distinct narratives
- ✅ **Easy compilation** via Makefile
- ✅ **Version control** tracks all variants

---

## 🎨 Customization Guide

### Updating Shared Information

**Contact Details:**
Edit `common/personal_info.tex`:
```tex
\name{Your}{Name}
\mobile{(+41) XX-XXX-XXXX}
\email{your@email.com}
```

**Education & Certifications:**
Edit `common/education.tex` to update degrees, certifications, training.

### Updating Individual CVs

Each CV has its own `.tex` file. Key sections:

1. **Executive Summary** – First impression, 5-6 lines
2. **Core Expertise** – Skill highlights
3. **Professional Experience** – Main content
4. **Additional Sections** – Talks, awards, etc.

**Pro Tip:** Keep the same facts, change the framing:
- **Principal CV:** "Architected resilience design with DR/HA..."
- **Director CV:** "Led program ensuring business continuity..."
- **CTO CV:** "Built system that never went down during..."

---

## 🧠 Strategic Usage Guidelines

### When to Use Each CV

| Situation | CV to Use | Why |
|-----------|-----------|-----|
| Job posting mentions "Principal Architect" | **CV #1** | Technical depth expected |
| Reporting to CIO/CTO | **CV #2** | Leadership and governance focus |
| Startup/Scale-up role | **CV #3** | Pragmatism and execution valued |
| Banking/Insurance architect role | **CV #1** | Regulated industry expertise |
| "Head of Architecture" position | **CV #2** | Director-level expectations |
| Advisory or Fractional CTO | **CV #3** | Flexible, hands-on positioning |

### Customization for Specific Applications

While these CVs are optimized, you may want to:

1. **Adjust Executive Summary** – Mention specific company/role
2. **Reorder Experience** – Put most relevant roles first
3. **Highlight Specific Skills** – Match job description keywords
4. **Add Custom Section** – E.g., "Why [Company Name]"

**Important:** Keep facts identical across all 3 CVs. Only change framing and emphasis.

---

## ⚙️ Technical Requirements

### Prerequisites
```bash
# macOS
brew install mactex

# Ubuntu/Debian
sudo apt-get install texlive-xetex texlive-fonts-extra

# Fedora
sudo dnf install texlive-xetex texlive-collection-fontsextra
```

### Fonts
The CVs use **Roboto** and **Source Sans Pro** fonts, included in the `fonts/` directory.

### Compilation
All CVs compile with **XeLaTeX**:
```bash
xelatex cv-principal-architect.tex
```

Or use the Makefile for automatic compilation.

---

## 📊 Swiss Market Best Practices

### What Works in Switzerland

✅ **2-3 pages max** – Swiss recruiters prefer concise  
✅ **No photo for ATS** – Our CVs are photo-free for ATS compatibility  
✅ **Strong executive summary** – First 5-6 lines are critical  
✅ **Business impact > tools** – Show outcomes, not just technologies  
✅ **Regulated/banking experience visible** – DORA, security, compliance  
✅ **Clean, professional LaTeX** – No graphics, no icons (ATS-friendly)  
✅ **Specific location** – "Switzerland" or city name  

### What to Avoid

❌ Photo (unless specifically requested)  
❌ Generic buzzwords without context  
❌ Technology lists without business impact  
❌ More than 3 pages  
❌ Vague responsibilities without outcomes  
❌ US-style "objective statements"  
❌ Salary expectations (save for negotiation)  

---

## 🔄 Maintenance Workflow

### Adding New Experience

1. Decide which CV(s) need the update
2. Write 3 versions of the same experience:
   - **Technical** (CV #1): Architecture decisions, scale, constraints
   - **Leadership** (CV #2): Team size, budget, stakeholders, governance
   - **Outcome** (CV #3): What you built, pragmatic choices, business impact

3. Add to appropriate `.tex` file(s)
4. Rebuild: `make all-swiss`
5. Review all 3 PDFs for consistency

### Updating Certifications

Edit `common/education.tex` once, all CVs update automatically.

### Version Control

Commit strategy:
```bash
git add cv-*.tex common/*.tex Makefile
git commit -m "Update: [describe change]"
git tag v2024-01-principal  # Tag for specific CV version
```

---

## 🎓 Strategy Credits

This 3-CV approach is based on Swiss recruitment best practices and targets the specific hiring mindsets in:
- Large enterprises and banks (Basel, Zurich, Geneva)
- Scale-ups and startups (EPFL ecosystem, Zürich tech scene)
- Consulting firms (Big 4, boutique consultancies)

The strategy emphasizes:
- **Differentiation without contradiction** – Same facts, different framing
- **ATS compatibility** – Clean LaTeX, no graphics
- **Swiss cultural fit** – Concise, professional, outcome-focused

---

## 📞 Support

### Compilation Issues
- Ensure XeLaTeX is installed: `xelatex --version`
- Check fonts are in `fonts/` directory
- Try `make clean` then rebuild

### Strategy Questions
- Review the "When to Use Each CV" section
- Consider the target role and reader
- When in doubt, use CV #2 (Director) for senior roles

### Contributions
This is a personal CV repository, but the structure can serve as a template. Feel free to adapt the strategy for your own use.

---

## 📝 License

**Personal CV Content:** © Sylvain Leroy. All rights reserved.  
**LaTeX Template (Awesome-CV):** Licensed under CC BY-SA 4.0  
**Repository Structure:** Feel free to use as a template for your own CVs

---

## 🎯 Summary

You now have **3 professionally differentiated CVs** optimized for the Swiss market:

1. **Principal Architect** → Technical depth & architecture
2. **Director** → Leadership & business transformation  
3. **CTO** → Pragmatic execution & team building

**Build them all:**
```bash
make all-swiss
```

**Strategic advantage:** The right CV for every role, backed by the same solid experience.

Good luck with your applications! 🚀
