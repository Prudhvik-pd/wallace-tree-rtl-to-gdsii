# Synthesis (Cadence Genus)

Logic synthesis of `chip_top_pad_frame` (wrapping `chip_top` with the 8-bit pipelined `wallace_tree`, `controller`, `piso`, and `spio` plus I/O pads) using **Genus 20.11-s111_1** (generated Dec 26, 2026).

- **Libraries:** `tsl18fs120_scl_ss 1`, `tsl18cio250_max 1.0`
- **Operating conditions:** `tsl18cio250_max` (`worst_case_tree`)

## Summary Metrics
- **Clock period (`clk`):** 7690.0 ps
- **Violating paths / Total TNS:** 0 / 0.0
- **Timing slack by group:** `f2f` 118.0 ps (worst path: `u_core/u_wallace/row_b_reg_reg[5]/CP` → `u_core/u_piso/shift_reg_reg[15]/D`), `f2o` 4215.0 ps (`PAD_SERIAL_OUT`), `i2f` 1977.2 ps (`PAD_RST` → `u_core/u_controller/output_count_reg[3]/D`)
- **Instances:** 596 leaf (176 sequential, 420 combinational, 68 hierarchical)
- **Area:** Cell 25941.701 | Net 260.605 | Total 26202.306
- **Total power:** 4.08505e-03 W (pad 60.37%, register 32.81%, logic 5.44%, clock 1.38%; leakage 2.86593e-06 W / 0.07%)
- **Fanout:** Max 176 (`core_clk`), average 2.0
- **Runtime / Peak memory:** 20.44 s (29 s elapsed), 1395.93 MB

## Hierarchy Breakdown
| Instance | Module | Cells | Cell Area | Net Area | Total Area |
| :--- | :--- | ---: | ---: | ---: | ---: |
| `u_core` | `chip_top` | 591 | 19464.500 | 231.716 | 19696.217 |
| `u_wallace` | `wallace_tree` | 407 | 14409.340 | 106.230 | 14515.571 |
| `u_controller` | `controller` | 74 | 1884.660 | 26.136 | 1910.797 |
| `u_piso` | `piso` | 60 | 1696.640 | 19.278 | 1715.918 |
| `u_spio` | `spio` | 50 | 1473.860 | 12.419 | 1486.279 |

## Design Checks & Notes
- **Pre-opt check:** 0 unresolved references, 0 undriven leaf pins, 12 undriven hierarchical pins, 596 logical-only instances.
- **Post-opt check:** 0 unresolved references, 7 unloaded combinational pins, 4 constant leaf pins, 137 constant hierarchical pins, 5 logical-only instances.
- **Pre-layout caveat:** `core_clk` fanout is 176 prior to CTS; re-verify setup/hold and power after Innovus clock-tree synthesis and parasitic extraction.
