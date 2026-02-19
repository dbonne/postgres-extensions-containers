# SPDX-FileCopyrightText: Copyright © contributors to CloudNativePG, established as CloudNativePG a Series of LF Projects, LLC.
# SPDX-License-Identifier: Apache-2.0
metadata = {
  name                     = "vectorchord"
  sql_name                 = "vchord"
  image_name               = "vectorchord"
  shared_preload_libraries = ["vchord"]
  extension_control_path   = []
  dynamic_library_path     = []
  ld_library_path          = []
  auto_update_os_libs      = false
  required_extensions      = ["pgvector"]
  create_extension         = true

  versions = {
    bookworm = {
      // renovate: datasource=github-releases depName=tensorchord/VectorChord
      "18" = "1.1.0"
    }
    trixie = {
      // renovate: datasource=github-releases depName=tensorchord/VectorChord
      "18" = "1.1.0"
    }
  }
}
