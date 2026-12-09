# Methodology

## Model topology

```mermaid
flowchart LR
    P[Ideal pump] --> B[Battery coolant section]
    B --> I[Inverter coolant section]
    I --> R[Radiator coolant section]
    R --> P
    BC[Battery thermal mass] -. Heat transfer .-> B
    IC[Inverter thermal mass] -. Heat transfer .-> I
    R -. Heat transfer .-> W[Radiator wall]
    W -. Heat transfer .-> A[Fixed ambient]
```

`pipe1`, `pipe2`, and `radiator` represent the three fluid sections. `Thermal_Masses` and `Thermal_Masses1` represent the battery and inverter. Each prescribed heat source feeds a thermal mass, which transfers heat to the corresponding pipe through a thermal conductor. `Rad_CoolantToWall` and `Rad_WallToAir` connect the radiator coolant heat port, wall heat capacity, and ambient boundary.

The ideal pump is driven by an imposed rotational speed. The radiator outlet is the pump inlet and the location of `Temperature_Sensor.y`. An absolute-pressure boundary sets the pressure reference at that node.

## Solver and outputs

The case files declare Modelica Standard Library 4.1.0. Local OpenModelica run metadata records DASSL, tolerance `1e-6`, initial time 0 s, and a 0.5 s output interval for all three cases. A ran to 600 s. B and C ran to 1,200 s. The original runtime produced MAT output, and the archived CSVs are the project's OMEdit plot exports.

All three models were rerun with OpenModelica 1.27.1 and these settings. After unit and sign conversion, all 144,144 exported values matched the reruns to numerical precision. OpenModelica reported initialization warnings about default pipe elevation and alias start or nominal values, as well as unspecified pump initial temperature in A and B. All three simulations completed successfully.

Each case provides five CSVs. The filenames below are standardized for navigation. The file contents, headers, column order, and repeated terminal samples are preserved byte-for-byte.

| Export | Main variables | Export units |
| --- | --- | --- |
| `component_temperatures.csv` | `Thermal_Masses.T`, `Thermal_Masses1.T`, `Radiator_Wall.T`, `Temperature_Sensor.y` | K |
| `coolant_temperatures.csv` | `T_a` and `T_b` for `pipe1`, `pipe2`, and `radiator` | K |
| `coolant_flow.csv` | `V_flow` for the pump and the three fluid sections | m³/s |
| `pressure_drops.csv` | `dp` for the pump and the three fluid sections | Pa |
| `heat_transfer.csv` | Component heat-transfer rates and `const1.y`, `const2.y` | Mixed, see below |

All time columns are in seconds. The CSV headers use Modelica variable names without embedding the display units.

| Heat-transfer column | Case A | Case B | Case C |
| --- | --- | --- | --- |
| `ThermalConductor.Q_flow` (battery to coolant) | W | kW | W |
| `ThermalConductor1.Q_flow` (inverter to coolant) | W | W | W |
| `Rad_CoolantToWall.Q_flow` | kW | kW | kW |
| `Rad_WallToAir.Q_flow` | kW | kW | kW |
| `const1.y`, `const2.y` (imposed heat inputs) | W | W | W |

## Preparing the comparison

[The comparison CSV](../validation/case_comparison.csv) uses the exact 600 s sample in every case. It also records the 1,200 s endpoint for B and C. For duplicate endpoint times, it uses the last row in each export. This produces one row for A, which ends at the common comparison time, and two rows each for B and C.

The CSV converts K to °C by subtracting 273.15, m³/s to L/min by multiplying by 60,000, and kW to W by multiplying by 1,000 where specified above. Pump rise in kPa is `-Pump.dp / 1000` because the raw pressure variable is the signed component drop. Coolant rise is radiator inlet minus radiator outlet, equivalent to the rise across both heated sections. Reported values use up to nine significant digits. Case inputs are recorded in [assumptions](assumptions.md).

## Source mapping

- A uses `F1_Thermal_Loop_Model.mo`, which is byte-identical to the extensionless `Nominal_Case_Model` copy. Its five CSVs come from the original `Nominal_Case` folder.
- B uses the model and five CSVs from `High Thermal Case`.
- C uses the model and five CSVs from `Hot Ambient Case`.

The earlier `Baseline_Model` prototype has different hydraulic and radiator parameters. The three case files above are the models corresponding to the archived runs.
