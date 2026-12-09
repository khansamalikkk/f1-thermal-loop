# Analytical checks

The values labeled **simulation** come from the archived CSVs and their unit conversions. The values labeled **analytical** are calculated from the model parameters and the balances below. These checks assess the internal behavior of the model. Experimental validation would require measured data.

## Series flow and pressure

Continuity requires the pump, battery section, inverter section, and radiator to carry the same volumetric flow. Summing the signed drops around the loop should give zero:

`Pump.dp + pipe1.dp + pipe2.dp + radiator.dp = 0`

Both checks hold at every saved sample to numerical precision. The largest absolute pressure residual is below 1e-8 Pa.

The operating point can also be calculated independently using the pump and friction curves. Let `q` denote volumetric flow in m³/s, `x = q / 0.0001`, and `s = speed / 100`. The positive pump rise is `30000 s² (1 − q / (0.00015 s))`. For flow above the laminar transition, summing the three Modelica pipe friction curves gives `1500 x + 8500 ((x − 0.1) / 0.9)²` Pa. Equating the rise and drop yields the results below. The positive roots are in the applicable flow range.

| Case | Analytical flow (L/min) | Simulated flow (L/min) | Analytical pump rise (kPa) | Simulated pump rise (kPa) |
| --- | ---: | ---: | ---: | ---: |
| A | 6.0000 | 6.0000 | 10.0000 | 10.0000 |
| B | 8.9686 | 8.9686 | 22.6568 | 22.6568 |
| C | 6.0000 | 6.0000 | 10.0000 | 10.0000 |

## Coolant temperature rise

The steady-state estimate across both heated sections is `ΔT = (Q_battery + Q_inverter) / (ρ q cp)`. The estimate uses the Modelica water properties and the flow at the analytical operating point. The simulation rise is the radiator inlet temperature minus its outlet temperature. The signed percentage difference is 100 times the simulated minus estimated rise divided by the estimate.

| Case | Time (s) | Simulated rise (K) | Steady-state estimate (K) | Difference (%) |
| --- | ---: | ---: | ---: | ---: |
| A | 600 | 3.50420 | 3.60696 | −2.85 |
| B | 600 | 3.51395 | 3.61958 | −2.92 |
| C | 600 | 3.50420 | 3.60696 | −2.85 |
| B | 1,200 | 3.61601 | 3.61958 | −0.10 |
| C | 1,200 | 3.60348 | 3.60696 | −0.10 |

At 600 s, some input heat still goes into warming the thermal masses. Substituting the exported heat actually transferred from the battery and inverter to the coolant gives 3.50601 K for A and C and 3.51564 K for B. Those estimates are within about 0.002 K of the simulated rises. The small residual is consistent with transient heat storage in the fluid sections.

## Radiator and whole-loop heat balance

The modeled wall-to-air rate is `750 W/K × (T_wall − T_ambient)`. This relation reproduces the exported `Rad_WallToAir.Q_flow` at every sample after conversion to W. For example, in C at 1,200 s the wall is at 315.148039 K and ambient is 313.15 K, giving 1,498.529 W.

In the steady-state model the radiator rejects the sum of the battery and inverter inputs. The shortfall in the transient simulation represents net thermal storage across the loop.

| Case | Time (s) | Imposed heat (W) | Simulated radiator rejection (W) | Imposed minus rejected (W) | Rejected (%) |
| --- | ---: | ---: | ---: | ---: | ---: |
| A | 600 | 1,500 | 1,456.62 | 43.38 | 97.11 |
| B | 600 | 2,250 | 2,183.29 | 66.71 | 97.04 |
| C | 600 | 1,500 | 1,456.62 | 43.38 | 97.11 |
| B | 1,200 | 2,250 | 2,247.75 | 2.25 | 99.90 |
| C | 1,200 | 1,500 | 1,498.53 | 1.47 | 99.90 |

## Hot ambient offset

With constant properties and conductances, raising the ambient and all thermal initial conditions by 15 K should shift the temperature traces by 15 K while leaving the hydraulic operating point and temperature differences effectively unchanged. At 600 s the C–A shifts are 15.000005 K for the battery and 15.000024 K for the inverter. The archived flows and signed drops are identical at the exported precision.
