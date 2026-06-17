FROM python:3.11-slim-bookworm AS builder

ARG MOMAPY_VERSION=0.12.0
ARG MOMAPY_URL=https://files.pythonhosted.org/packages/99/80/57e4e67ab52d4a5bbecb7775702e8c15af8dcf3c7e924c876f7ce7249868/momapy-0.12.0.tar.gz
ARG MOMAPY_SHA256=6c22abb4ce0cfdb58f28287e17bfa451b65ec8f07d53fa55ea82e5a30a7fefc0

ENV VIRTUAL_ENV=/opt/venv
ENV PATH="${VIRTUAL_ENV}/bin:${PATH}"

RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates curl \
    && rm -rf /var/lib/apt/lists/*

RUN python -m venv "${VIRTUAL_ENV}" \
    && pip install --upgrade pip setuptools wheel

WORKDIR /tmp/build

RUN curl -fsSLO "${MOMAPY_URL}" \
    && echo "${MOMAPY_SHA256}  momapy-${MOMAPY_VERSION}.tar.gz" | sha256sum -c - \
    && pip install "momapy-${MOMAPY_VERSION}.tar.gz"

FROM python:3.11-slim-bookworm AS runtime

ENV VIRTUAL_ENV=/opt/venv
ENV PATH="${VIRTUAL_ENV}/bin:${PATH}"

COPY --from=builder "${VIRTUAL_ENV}" "${VIRTUAL_ENV}"

ENTRYPOINT ["momapy"]
CMD ["--help"]
