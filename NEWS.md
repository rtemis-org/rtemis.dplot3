# rtemis.dplot3 0.1.1

- Compatible with S7 releases after 0.2.2. The namespace imports `:=` from 'data.table' only, and the load, unload, and build hooks use `S7_on_load()`, `S7_on_unload()`, and `S7_on_build()` when S7 provides them, with `methods_register()` for earlier S7 releases. The minimum S7 version is unchanged.
- rtemis.dplot3 requires 'rtemis.core' 0.5.0. Plot export through the `filename` argument of `draw_*()` functions reports completion with its `msgend()`.

# rtemis.dplot3 0.1.0

- The standalone `draw_*()` functions of rtemis 1.4.1, with their themes, palettes, color utilities, `available_draw()`, `uniprot_get()`, `xtdescribe()`, the `xt_example` data and the `rtemis_theme`, `rtemis_palette` and `rtemis_font` options.
