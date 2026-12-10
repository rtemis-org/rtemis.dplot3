# zzz.R
# ::rtemis.dplot3::
# 2026- EDG rtemis.org

.onLoad <- function(libname, pkgname) {
  if ("S7_on_load" %in% getNamespaceExports("S7")) {
    getExportedValue("S7", "S7_on_load")()
  } else {
    S7::methods_register()
  }
  if (is.null(getOption("rtemis_theme"))) {
    options(rtemis_theme = "whitegrid")
  }
  if (is.null(getOption("rtemis_palette"))) {
    options(rtemis_palette = "rtms")
  }
  if (is.null(getOption("rtemis_font"))) {
    options(rtemis_font = "Helvetica")
  }
}

.onUnload <- function(libpath) {
  if ("S7_on_unload" %in% getNamespaceExports("S7")) {
    getExportedValue("S7", "S7_on_unload")()
  }
}

# Runs at install time, after every method declaration: this file is last in
# the collation order.
if ("S7_on_build" %in% getNamespaceExports("S7")) {
  getExportedValue("S7", "S7_on_build")()
}
