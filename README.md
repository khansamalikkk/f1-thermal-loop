# F1 Thermal Loop in OpenModelica

A transient simulation of a closed water-cooling loop for a battery and inverter. An ideal pump sends coolant through the battery and inverter sections in series. A radiator transfers heat from the coolant through a lumped wall to a fixed ambient temperature.

## Simulation cases

- **A · Nominal** uses 25 °C ambient, 1,000 W battery heat, 500 W inverter heat, and 100 rad/s pump speed. [Model](models/F1_Thermal_Loop_Model.mo) · [CSV exports](results/case_a)
- **B · High thermal load** uses 25 °C ambient, 1,500 W battery heat, 750 W inverter heat, and 150 rad/s pump speed. [Model](models/High_thermal_load.mo) · [CSV exports](results/case_b)
- **C · Hot ambient** uses 40 °C ambient, 1,000 W battery heat, 500 W inverter heat, and 100 rad/s pump speed. [Model](models/Hot_Ambient_Case.mo) · [CSV exports](results/case_c)

At the common 600 s sample, battery and inverter temperatures respectively are **33.113 and 34.981 °C** in A, **37.448 and 39.397 °C** in B, and **48.113 and 49.981 °C** in C. Flow is **6.00 L/min** in A and C and **8.97 L/min** in B. B and C reach approximately 99.90% of their imposed heat load in radiator heat rejection at 1,200 s. A's export ends at 600 s, with radiator heat rejection at 97.11% of input.

## Run a case

1. Open the case's `.mo` file in OpenModelica Connection Editor (OMEdit) with Modelica Standard Library 4.1.0 installed.
2. In Simulation Setup, select DASSL, set start time to 0 s and tolerance to `1e-6`, and set the output interval to 0.5 s. Use a stop time of 600 s for A (1,200 intervals) and 1,200 s for B and C (2,400 intervals).
3. Simulate and select the variables listed in the [methodology](docs/methodology.md) to reproduce the plots or compare the time series. A solver CSV may use different units from the archived OMEdit plot exports.

## Repository guide

- [Methodology](docs/methodology.md) covers the model topology, run settings, export units, and data provenance.
- [Assumptions](docs/assumptions.md) records the inputs and modeling limitations.
- [Case comparison CSV](validation/case_comparison.csv) reports values derived from the saved simulation exports at 600 s and at the longer run endpoints.
- [Analytical checks](validation/analytical_checks.md) compare the exports with hydraulic and thermal balances.
- [References](references/README.md) links to the software and component documentation.

