# PerennialValidity白 

Full-stack quantum-Earth autonomy engine integrating Chaldean $\mathbb{Z}_8 \setminus \{0\}$ harmonic normalization, inverse Fibonacci recursion ($r_{\text{inv}} = F_{n-1}/F_n$), phase-sensitive superposition levers, and Ordinary Least Squares (OLS) linear regression inside a reproducible Micromamba/Conda VM.

## Security & Secret Hygiene
- All runtime endpoints bind to `APESL_HOST` and `APESL_PORT` configured via `.env.example` (no hardcoded credentials or tokens).
- `.gitignore`, `.dockerignore`, `git_push_pipeline.sh`, and `apesl-ci.yml` enforce automated secret pattern scanning prior to commit and CI execution.

## Quickstart

```bash
cp .env.example .env
conda env create -f environment.yml && conda activate apesl-prod
pytest -v test_apesl_v22.py

python apesl_v22_interlaced.py --cli
python apesl_v22_interlaced.py --cgi
python apesl_v22_interlaced.py --gui
```

## GitReady Push & Container Deployment

```bash
chmod +x git_push_pipeline.sh
./git_push_pipeline.sh <YOUR_GIT_REMOTE_URL> main

docker compose up --build -d
```
