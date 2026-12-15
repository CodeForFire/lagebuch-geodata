# Every build step except tile rendering runs in this image: GDAL (with its
# Python bindings and GEOS) for the elevation and geometry work, osmium for the
# OSM extracts, zip for packaging. The base is pinned by digest and kept current
# by Dependabot's docker ecosystem (.github/dependabot.yml).
FROM ghcr.io/osgeo/gdal:ubuntu-small-3.13.4@sha256:8e046b5a136714258d371e3b6b56a231832654ed05bf101a116d92db1effa1bf

RUN apt-get update \
    && apt-get install -y --no-install-recommends osmium-tool zip curl ca-certificates \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /work
