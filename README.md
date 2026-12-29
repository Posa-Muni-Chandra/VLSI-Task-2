# SWYNEX VLSI Design Internship — Task 02: Write Verilog

## 1. Deliverable
This submission implements a small synthesizable 1-bit combinational digital controller.

**Boolean function**

`output_y = (~reset) & enable & input_a & input_b`

The output is `1` only when reset is deasserted (`reset=0`) and all three control/data inputs (`enable`, `input_a`, `input_b`) are `1`. An asserted reset forces the output to `0`.

## 2. Source inputs and workflow
The original supplied files are preserved in `data/` and `validation/`:
- `practice-data-original.csv` — 16 supplied records and six fields.
- `data-dictionary-original.csv` — field meanings.
- `validation-template-original.csv` — supplied validation template.

A separate completed validation file is in `validation/validation-results.csv`. The full 16-row reference-model comparison is in `evidence/reference_model_regression.csv`.

No source data values were changed. Two extra diagnostic scenarios are clearly labeled synthetic in the validation results and testbench.

## 3. Field interpretation
- `case_id`: synthetic text identifier; retained as text.
- `reset`: 1-bit active-high reset.
- `enable`: 1-bit enable.
- `input_a`, `input_b`: 1-bit inputs.
- `expected_output`: 1-bit expected output.

All supplied values are binary 0/1. The supplied table supports the function above: only T08 (0,1,1,1) expects 1.

## 4. Files
- `rtl/digital_controller.v` — synthesizable Verilog module.
- `testbench/tb_digital_controller.v` — self-checking testbench for all 16 supplied rows and two synthetic diagnostic cases.
- `validation/validation-results.csv` — three representative validation cases in the requested template-style format.
- `evidence/reference_model_regression.csv` — expected vs observed for every supplied row.
- `evidence/reference_model_test.log` — readable reference-model results.
- `data/` — untouched copies of supplied CSV inputs.

## 5. Reproducing the HDL simulation
Install Icarus Verilog (iverilog) or another Verilog simulator. From the project root, run:

```bash
iverilog -g2012 -o sim_out rtl/digital_controller.v testbench/tb_digital_controller.v
vvp sim_out
```

The testbench prints PASS/FAIL lines and a summary. It should report 18 passed and 0 failed when run in a compatible four-state Verilog simulator.

**Important evidence qualification:** The environment used to prepare this archive did not have `iverilog` or `verilator` installed. Therefore, the included `reference_model_test.log` records an independent Python reference-model check of the 16 supplied binary rows, plus documented four-state reasoning for the X-input case. It is not claimed to be an actual HDL simulator transcript. Run the commands above to obtain simulator-generated evidence before describing HDL simulation as completed.

## 6. Validation summary
1. **Normal case (T08):** reset=0, enable=1, A=1, B=1 → expected 1, reference-model observed 1.
2. **Missing/unknown input (synthetic):** A=X while other gating inputs are active → expected X, four-state logic propagates X. A physical circuit cannot receive a literal CSV “missing” value; upstream input validation or a defined default is required.
3. **Constraint case (synthetic):** reset=1 while enable/A/B=1 → expected 0, reference-model observed 0. Reset dominates.

All 16 supplied practice records match the derived function in the reference-model regression.

## 7. Assumptions and limitations
- Inputs and output are single-bit signals.
- Reset is active-high and combinationally masks the output; no clock or state is specified in the supplied task data.
- The task brief does not define a sequential controller, timing, clock, or reset-release behavior, so none has been invented.
- `X` is a Verilog simulation unknown, not a synthesizable physical input value. Hardware missing-input behavior must be defined at the system interface.
- This is a small combinational logic example; no FPGA pin constraints, timing constraints, or physical implementation are included.
- All practice data is fictional/synthetic as described in the supplied guide.

## 8. Tools
Verilog source and testbench are plain text. Suggested simulator: Icarus Verilog. The included Python reference check uses Python 3 and pandas during preparation; the resulting CSV/log are plain files.

## 9. Submission checklist
- [x] Verilog source included.
- [x] Original input and data dictionary preserved.
- [x] Working output and validation results included.
- [x] README documents tools, steps, assumptions and limitations.
- [x] At least three validation scenarios documented.
- [ ] HDL simulator transcript captured locally (simulator unavailable in preparation environment; see qualification above).
