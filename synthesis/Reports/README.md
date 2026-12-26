# Synthesis (Cadence Genus)

Logic synthesis of `chip_top_pad_frame` (wrapping `chip_top` with the 8-bit pipelined `wallace_tree`, `controller`, `piso`, and `spio`) targeting `tsl18fs120_scl_ss` using **Genus 20.11-s111_1**.

## Summary Metrics
- **Clock period (`clk`):** 7690.0 (ps)
- **Violating paths / TNS:** 0 / 0.0 (timing path reports returned no paths)
- **Instances:** 559 leaf (176 sequential, 383 combinational, 73 hierarchical)
- **Area:** 19200.870 (net area 0.000 pre-layout)
- **Total power:** 1.00585e-04 W (registers 86.01%, logic 13.99%, leakage 0.24%)
- **Max fanout:** 176 (`core_clk`), average fanout: 2.0

## Hierarchy Breakdown
| Instance | Module | Cells | Area |
| :--- | :--- | ---: | ---: |
| `u_core` | `chip_top` | 559 | 19200.870 |
| `u_wallace` | `wallace_tree` | 398 | 14293.270 |
| `u_controller` | `controller` | 74 | 1831.350 |
| `u_spio` | `spio` | 50 | 1470.720 |
| `u_piso` | `piso` | 37 | 1605.530 |
