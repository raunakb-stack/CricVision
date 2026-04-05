# 🏏 CricVision — AI Cricket Analytics Dashboard

A full-featured, interactive cricket analytics dashboard built in **R Shiny**.
Dark-themed, real-player data, ML predictions, and deep comparisons.

---

## 📦 Requirements

- R ≥ 4.1
- RStudio (recommended) OR any terminal with R installed

---

## 🚀 Quick Start

**Step 1 — Install packages** (only once):
```r
Rscript install_packages.R
```

**Step 2 — Launch the dashboard**:
```r
shiny::runApp(".")
```
OR from terminal:
```bash
Rscript -e "shiny::runApp('.')"
```

---

## 📁 File Structure

```
cricket_dashboard/
├── app.R               ← Main entry point
├── data.R              ← 40 batsmen + 40 bowlers + 300 match dataset
├── prediction.R        ← ML win predictor + performance models
├── ui.R                ← Full dark-themed dashboard UI
├── server.R            ← All reactive plots, tables, and logic
├── install_packages.R  ← One-time package installer
└── README.md           ← This file
```

---

## 🎯 Features

### 📊 9 Dashboard Sections

| Tab | What it does |
|-----|-------------|
| **Overview** | Global KPIs, runs/wickets by country, match trends |
| **Batsmen Stats** | Filter by format/country/role/hand/age; bubble chart + table |
| **Bowlers Stats** | Filter by format/country/style/age; scatter + table |
| **Compare Players** | Side-by-side radar chart + bar comparison + stats table |
| **Match Predictor** | ML-powered win probability with factor breakdown |
| **Country Analysis** | Country strength matrix, best bat/bowl per nation |
| **Performance Trends** | Win rates by year, toss impact, venue heatmap |
| **Top Performers** | Performance Index rankings (bat + bowl + combined) |
| **Match History** | Filterable, searchable 300-match log |

### 🔮 Match Predictor Factors
- Team strength ratings (India=95, Australia=92, …)
- Toss winner + decision (bat/field)
- Pitch type (Flat / Green / Dusty / Bouncy / Spin-friendly)
- Home venue advantage
- Weather conditions

### 📈 Key Metrics
- **Performance Index (PI)** = (Average × Strike Rate) / 100
- **Bowling Score** = Wickets / Economy Rate
- All formats supported: ODI, T20I, Test

---

## 🎨 Design

- **Dark theme** throughout (#0d1117 background, #FFD700 gold accents)
- All charts powered by **Plotly** (interactive, hoverable, zoomable)
- Responsive layout via **shinydashboard**
- Custom CSS for inputs, tables, and cards

---

## 📋 Dataset

- **40 international batsmen** across 9 countries
- **40 international bowlers** across 10 countries
- **300 simulated matches** (2015–2024) with realistic stats
- Real career statistics from publicly available records

---

## ⚙️ Extending the Dashboard

To add real match-by-match data, replace `generate_cricket_data()` in `data.R`
with a CSV loader:

```r
batsmen      <- read.csv("batsmen.csv", stringsAsFactors=FALSE)
bowlers      <- read.csv("bowlers.csv", stringsAsFactors=FALSE)
match_history <- read.csv("matches.csv", stringsAsFactors=FALSE)
```

Column names must match the existing schema (see `data.R` for reference).
