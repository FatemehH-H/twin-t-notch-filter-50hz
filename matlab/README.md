# MATLAB scripts

The scripts in this folder are the MATLAB source files supplied with the project.

- `TwinTnotchfilterTFasli.m` — parameterized Twin-T transfer function and frequency response.
- `monte0.m` — Monte Carlo response overlays.
- `monte1.m` — stores Monte Carlo responses and calculates mean, Q1, and Q3.
- `monte3.m` — gain histogram at the target frequency; run after `monte1.m` in the same workspace.
- `monte42.m` — component-by-component ±5% sensitivity analysis.
- `monte5.m` — tolerance comparison study.
- `monte6.m` — gain histogram for the 1.8% tolerance case.
- `monte7.m` — Monte Carlo analysis for the 2% tolerance case.

Dependencies include MATLAB Control System Toolbox and, for scripts using `normrnd`, Statistics and Machine Learning Toolbox. The files are preserved from the supplied archive; see the root README for execution notes.
