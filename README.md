# PerennialValidity白 

# APESL Production Engine (`PEACLS` + OLS)

Full-stack, zero-bloat quantum-Earth autonomy engine integrating Chaldean $\mathbb{Z}_8 \setminus \{0\}$ harmonic normalization, inverse Fibonacci recursion ($r_{\text{inv}} = F_{n-1}/F_n$), phase-sensitive superposition levers, and Ordinary Least Squares (OLS) linear regression inside a reproducible Micromamba/Conda VM.

## Quickstart

```bash
conda env create -f environment.yml && conda activate apesl-prod
pytest -v test_apesl_v22.py
python apesl_v22_interlaced.py --cli   # JSON telemetry + OLS regression readout
python apesl_v22_interlaced.py --cgi   # HTTP/CGI dashboard & /api/json at http://127.0.0.1:8080
python apesl_v22_interlaced.py --gui   # Native Tkinter radial manifold & OLS scatter visualizer
```

## Container Deployment

```bash
docker build -t apesl-prod:latest .
docker run -p 8080:8080 apesl-prod:latest
```
