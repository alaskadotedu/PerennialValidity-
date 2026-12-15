FROM mambaorg/micromamba:1.5.10-alpine

USER root
RUN apk add --no-cache sed

USER $MAMBA_USER
WORKDIR /app

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    CONDA_DEFAULT_ENV=apesl-prod

COPY --chown=$MAMBA_USER:$MAMBA_USER environment.yml .
RUN micromamba create -y -n apesl-prod -f environment.yml && \
    micromamba clean --all --yes

ARG MAMBA_DOCKERFILE_ACTIVATE=1

COPY --chown=$MAMBA_USER:$MAMBA_USER apesl_v22_interlaced.py test_apesl_v22.py ./

RUN sed -i 's/127.0.0.1/0.0.0.0/g' apesl_v22_interlaced.py && \
    pytest -v test_apesl_v22.py

EXPOSE 8080

HEALTHCHECK --interval=30s --timeout=5s --start-period=5s --retries=3 \
    CMD python -c "import urllib.request; urllib.request.urlopen('http://127.0.0')" || exit 1

ENTRYPOINT ["/usr/local/bin/_entrypoint.sh", "python", "apesl_v22_interlaced.py"]
CMD ["--cgi"]
