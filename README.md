# PerennialValidity白 

# APESL Production Engine (`PEACLS` + Inverse Recursion + OLS)

Full-stack quantum-Earth autonomy engine integrating Chaldean $\mathbb{Z}_8 \setminus \{0\}$ harmonic normalization, inverse Fibonacci recursion ($r_{\text{inv}} = F_{n-1}/F_n$), phase-sensitive superposition levers, Ordinary Least Squares (OLS) linear regression, and live CSV/JSON export endpoints inside a reproducible Micromamba/Conda VM.

## Live Export Endpoints
- **CGI Dashboard (`--cgi`):**
  - `GET /api/json?a=1.0&n=6&exp=3.0` — Live JSON API stream
  - `GET /api/json?a=1.0&n=6&exp=3.0&download=1` — Downloadable `.json` attachment
  - `GET /api/csv?a=1.0&n=6&exp=3.0` — Downloadable `.csv` telemetry table
- **Desktop GUI (`--gui`):** Native **EXPORT JSON** and **EXPORT CSV** buttons saving the active slider state directly to disk.

## Quickstart

```bash
cp .env.example .env
conda env create -f environment.yml && conda activate apesl-prod
pytest -v test_apesl_v22.py

python apesl_v22_interlaced.py --cli
python apesl_v22_interlaced.py --cgi
python apesl_v22_interlaced.py --gui
```
