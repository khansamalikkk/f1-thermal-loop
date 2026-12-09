# Model inputs and assumptions

| Input | Unit | A · Nominal | B · High thermal load | C · Hot ambient |
| --- | --- | ---: | ---: | ---: |
| Ambient temperature | °C | 25 | 25 | 40 |
| Initial battery, inverter, radiator wall, and pipe-fluid temperatures | °C | 25 | 25 | 40 |
| Battery heat input | W | 1,000 | 1,500 | 1,000 |
| Inverter heat input | W | 500 | 750 | 500 |
| Imposed pump speed | rad/s | 100 | 150 | 100 |

Case C increases both ambient and initial temperatures by 15 K relative to A. Case B changes heat input and pump speed together. The B–A comparison measures the combined response to those changes.

## Shared parameters

- The loop uses the Modelica Standard Library `FluidHeatFlow.Media.Water` record with constant density 995.6 kg/m³ and specific heat capacity 4,177 J/(kg·K). See [references](../references/README.md).
- Battery, inverter, and radiator wall have lumped heat capacities of 22,000, 5,000, and 1,500 J/K respectively. Each fluid section includes 0.1 kg of coolant for thermal storage. The ideal pump has zero fluid storage.
- The battery and inverter thermal conductances to coolant are 200 and 100 W/K. The coolant-to-wall and wall-to-air radiator conductances are both 750 W/K. The two radiator conductances in series have a steady-state equivalent of 375 W/K.
- The pump's reference angular speed is 100 rad/s. At that speed its zero-flow head is 30,000 Pa and its zero-head flow is 0.00015 m³/s. The pressure reference at the pump inlet is 101,325 Pa.
- Nominal loss coefficients are set by specifying drops of 2,000 Pa in each heated pipe and 6,000 Pa in the radiator at a nominal flow of 0.0001 m³/s. All three use a laminar transition flow of 0.00001 m³/s and a drop of 50 Pa at that transition.

## Scope

The cases use constant heat input, pump speed, conductances, coolant properties, and ambient temperature. The radiator represents airflow through a fixed wall-to-air conductance. The model has no independent air-side flow dynamics, vehicle speed or duty cycle, detailed component geometry, or control logic. These parameterized simulations support comparisons within the model. Hardware correlation would require measured loads, pump and radiator performance, and thermal test data.
