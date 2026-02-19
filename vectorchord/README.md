# VectorChord
<!--
SPDX-FileCopyrightText: Copyright © contributors to CloudNativePG, established as CloudNativePG a Series of LF Projects, LLC.
SPDX-License-Identifier: Apache-2.0
-->

[VectorChord](https://github.com/tensorchord/VectorChord) is a scalable vector
search extension for PostgreSQL by TensorChord. It is the successor of
pgvecto.rs and provides high-performance approximate nearest neighbor (ANN)
search using IVF-based indexing with RaBitQ quantization.

VectorChord depends on [pgvector](../pgvector/) for its vector data types.

This image provides a convenient way to deploy and manage `vectorchord` with
[CloudNativePG](https://cloudnative-pg.io/).

## Usage

### 1. Add the VectorChord extension image to your Cluster

Define the `vectorchord` extension (along with its dependency `pgvector`) under
the `postgresql.extensions` section of your `Cluster` resource. For example:

```yaml
apiVersion: postgresql.cnpg.io/v1
kind: Cluster
metadata:
  name: cluster-vectorchord
spec:
  imageName: ghcr.io/cloudnative-pg/postgresql:18-minimal-trixie
  instances: 1

  storage:
    size: 1Gi

  postgresql:
    shared_preload_libraries:
    - vchord
    extensions:
    - name: pgvector
      image:
        # renovate: suite=trixie-pgdg depName=postgresql-18-pgvector
        reference: ghcr.io/cloudnative-pg/pgvector:0.8.1-18-trixie
    - name: vectorchord
      image:
        # renovate: datasource=github-releases depName=tensorchord/VectorChord
        reference: ghcr.io/cloudnative-pg/vectorchord:1.1.0-18-trixie
```

### 2. Enable the extension in a database

You can install `vectorchord` in a specific database by creating or updating a
`Database` resource. For example, to enable it in the `app` database:

```yaml
apiVersion: postgresql.cnpg.io/v1
kind: Database
metadata:
  name: cluster-vectorchord-app
spec:
  name: app
  owner: app
  cluster:
    name: cluster-vectorchord
  extensions:
  - name: vchord
    # renovate: datasource=github-releases depName=tensorchord/VectorChord
    version: '1.1.0'
```

### 3. Verify installation

Once the database is ready, connect to it with `psql` and run:

```sql
\dx
```

You should see `vchord` listed among the installed extensions.

## Licenses and Copyright

This container image contains software that may be licensed under various
open-source licenses.

All relevant license and copyright information for the `vectorchord` extension
and its dependencies are bundled within the image at:

```text
/licenses/
```

By using this image, you agree to comply with the terms of the licenses
contained therein.
