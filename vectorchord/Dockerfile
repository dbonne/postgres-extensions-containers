# SPDX-FileCopyrightText: Copyright © contributors to CloudNativePG, established as CloudNativePG a Series of LF Projects, LLC.
# SPDX-License-Identifier: Apache-2.0

ARG BASE=ghcr.io/cloudnative-pg/postgresql:18-minimal-trixie
FROM $BASE AS builder

ARG PG_MAJOR
ARG EXT_VERSION
ARG TARGETARCH

USER 0

RUN set -eux; \
    apt-get update; \
    apt-get install -y --no-install-recommends curl; \
    curl -fsSL -o /tmp/vchord.deb \
      "https://github.com/tensorchord/VectorChord/releases/download/${EXT_VERSION}/postgresql-${PG_MAJOR}-vchord_${EXT_VERSION}-1_${TARGETARCH}.deb"; \
    apt-get install -y --no-install-recommends /tmp/vchord.deb; \
    rm -f /tmp/vchord.deb; \
    mkdir -p /usr/share/doc/postgresql-${PG_MAJOR}-vchord; \
    curl -fsSL -o /usr/share/doc/postgresql-${PG_MAJOR}-vchord/LICENSE \
      "https://raw.githubusercontent.com/tensorchord/VectorChord/${EXT_VERSION}/LICENSE"

FROM scratch
ARG PG_MAJOR

# Licenses
COPY --from=builder /usr/share/doc/postgresql-${PG_MAJOR}-vchord/LICENSE /licenses/postgresql-${PG_MAJOR}-vchord/

# Libraries
COPY --from=builder /usr/lib/postgresql/${PG_MAJOR}/lib/vchord* /lib/

# Share
COPY --from=builder /usr/share/postgresql/${PG_MAJOR}/extension/vchord* /share/extension/

USER 65532:65532
