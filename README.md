# momapy

Docker container for [momapy](https://github.com/adrienrougny/momapy), a Python toolkit for working with molecular maps including SBGN and CellDesigner formats.

## Source

- Upstream repository: https://github.com/adrienrougny/momapy
- Oxford Bioinformatics paper: Rougny A, Ostaszewski M, Sagatopam V, et al. *momapy: a Python library to work with molecular maps*. Bioinformatics. 2026; btag352. https://doi.org/10.1093/bioinformatics/btag352

## Image

```bash
docker pull picotainers/momapy:latest
```

## Usage

Show the CLI help:

```bash
docker run --rm picotainers/momapy:latest --help
```

Render subcommand help:

```bash
docker run --rm picotainers/momapy:latest render --help
```

## Notes

- This image installs `momapy` from the PyPI source release for version `0.12.0`.
- Optional rendering extras such as `skia` and `cairo` are not included in this base image.
- The default container command is `momapy --help`.
