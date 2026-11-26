# 50 Hz Twin-T Notch Filter

![Project banner](assets/banner.svg)

A multi-phase circuit-theory project focused on designing, simulating, analyzing, and experimentally validating an active **Twin-T notch filter** around the 50 Hz power-line frequency.

**Tools:** MATLAB · LTspice · Oscilloscope · Analog circuit prototyping

## Project overview

The work is organized into three stages:

1. **Design and simulation** — study the effect of the quality factor \(Q\), select component values for a 50 Hz notch, and compare simulated frequency responses.
2. **Parametric and statistical analysis** — express the transfer function in terms of circuit components and study component-tolerance sensitivity with Monte Carlo simulation.
3. **Laboratory validation** — build the circuit and observe input/output signals at several test frequencies.

## Selected results from the submitted reports

| Item | Reported result |
|---|---:|
| Target notch frequency | 50 Hz |
| Phase 1 final-design gain at 50 Hz | −42 dB |
| Phase 1 final-design −3 dB bandwidth | 8.74 Hz |
| Phase 1, \(Q=1\) test bandwidth | 40.18 Hz |
| Phase 2 Monte Carlo sample count | 10,000 |
| Phase 2 component-tolerance study | ±5% and tighter-tolerance cases |

The Phase 1 report states that the final design met the stated targets of \(f_0=50\text{ Hz}\), gain below −40 dB at the notch frequency, and −3 dB bandwidth below 10 Hz. The Phase 2 report studies the effect of component variation and the trade-off between notch depth and bandwidth.

## Design and simulation

The reports use the Twin-T notch-filter relationships:

\[
f_0 = \frac{1}{2\pi R_1 C_2},
\qquad
Q = \frac{R_5}{4R_4}
\]

and the second-order transfer-function form:

\[
H(s)=\frac{s^2+\omega_0^2}
{s^2+\frac{\omega_0}{Q}s+\omega_0^2},
\qquad \omega_0=2\pi f_0.
\]

### LTspice circuit

![Twin-T filter schematic and frequency response](assets/twin-t-filter-ltspice-simulation.png)

### Final notch response

![Reported notch depth at 50 Hz](assets/final-50hz-notch-depth.png)

The report records a gain of approximately −42 dB at 50 Hz.

### −3 dB bandwidth

The report records cursor readings of 54.49 Hz and 45.75 Hz, giving:

\[
BW_{-3\text{dB}} = 54.49 - 45.75 = 8.74\text{ Hz}.
\]

| Cursor A | Cursor B |
|---|---|
| ![Bandwidth cursor A](assets/minus-3db-bandwidth-cursor-a.png) | ![Bandwidth cursor B](assets/minus-3db-bandwidth-cursor-b.png) |

## Monte Carlo and sensitivity analysis

The Phase 2 MATLAB work includes:

- 10,000 Monte Carlo samples using normally distributed component values.
- A 10–100 Hz frequency sweep.
- Mean, first-quartile, and third-quartile response curves.
- A histogram of gain near the notch frequency.
- Separate ±5% sensitivity sweeps for circuit components.
- Further tolerance studies, including 1.8% and 2% cases.

![Monte Carlo response statistics](assets/monte-carlo-mean-q1-q3.png)

![Gain distribution around the notch frequency](assets/gain-distribution-at-notch-frequency.png)

## Laboratory validation

The lab report includes a prototype-board photograph and oscilloscope captures at 40 Hz, 46 Hz, 50 Hz, and 60 Hz. The report identifies Channel 1 as the output and Channel 2 as the input.

![Laboratory prototype board](assets/laboratory-prototype-board.png)

| Test frequency | Oscilloscope capture |
|---:|---|
| 40 Hz | ![40 Hz test](assets/oscilloscope-test-40hz.png) |
| 50 Hz | ![50 Hz test](assets/oscilloscope-test-50hz.png) |
| 60 Hz | ![60 Hz test](assets/oscilloscope-test-60hz.png) |
| 46 Hz | ![46 Hz test](assets/oscilloscope-test-46hz.png) |

## Repository structure

```text
.
├── assets/
│   ├── banner.svg
│   ├── twin-t-filter-ltspice-simulation.png
│   ├── final-50hz-notch-depth.png
│   ├── monte-carlo-mean-q1-q3.png
│   ├── gain-distribution-at-notch-frequency.png
│   └── laboratory and oscilloscope figures
├── docs/
│   ├── Phase_1_Design_and_Simulation.pdf
│   ├── Phase_2_Monte_Carlo_and_Sensitivity_Analysis.pdf
│   └── Lab_Validation_Results.pdf
├── ltspice/
│   └── Draft50Hzsection2.asc
└── matlab/
    ├── TwinTnotchfilterTFasli.m
    ├── monte0.m
    ├── monte1.m
    ├── monte3.m
    ├── monte42.m
    ├── monte5.m
    ├── monte6.m
    └── monte7.m
```

## Running the MATLAB files

1. Open MATLAB and set the project directory as the current folder.
2. Add the `matlab/` directory to the MATLAB path.
3. Run `TwinTnotchfilterTFasli.m` for the parametric transfer-function response.
4. Run the Monte Carlo and sensitivity scripts as needed.

**Toolbox requirements:** Several scripts use MATLAB's Control System Toolbox (`tf`, `bode`) and Statistics and Machine Learning Toolbox (`normrnd`).

**Execution note:** `monte3.m` uses the `responses` and `frequencies` variables created by `monte1.m`; run `monte1.m` first in the same MATLAB workspace. The other scripts are separate analyses, but their input assumptions and component values should be checked against the relevant report phase before comparing results.

## Documents and source notes

The original phase reports are included in `docs/`. The supplied laboratory-results PDF contains oscilloscope captures and board photographs; its cover page is labeled “Phase 2” even though its contents are the laboratory measurements. The file is retained as supplied and renamed descriptively here.

The LTspice schematic and MATLAB files are preserved from the submitted archive. Component values vary across project stages, so use the corresponding phase report when interpreting a particular simulation.

---
*Academic circuit-design project. Reported values above are transcribed from the supplied project documents.*
