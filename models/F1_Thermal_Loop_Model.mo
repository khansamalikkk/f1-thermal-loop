model F1_Thermal_Loop_Model
  Modelica.Thermal.FluidHeatFlow.Sources.IdealPump Pump( medium = Modelica.Thermal.FluidHeatFlow.Media.Water(), V_flow(start = 0.0001, displayUnit = "m3/s"), wNominal(displayUnit = "rad/s") = 100, dp0(displayUnit = "Pa") = 30000, V_flow0 = 0.00015, m = 0)  annotation(
    Placement(transformation(origin = {-86, 82}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow Battery_Heat_Source annotation(
    Placement(transformation(origin = {-40, 28}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow Inverter_Heat_Source annotation(
    Placement(transformation(origin = {62, 12}, extent = {{-10, -10}, {10, 10}}, rotation = 180)));
  Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Thermal_Masses(C = 22000, T(start = 298.15,fixed = true, displayUnit = "K"))  annotation(
    Placement(transformation(origin = {-8, 28}, extent = {{-10, -10}, {10, 10}}, rotation = -90)));
  Modelica.Thermal.FluidHeatFlow.Components.Pipe radiator(useHeatPort = true,  medium = Modelica.Thermal.FluidHeatFlow.Media.Water(), m = 0.1, T0(displayUnit = "K") = 298.15, V_flow(start = 0.0001), V_flowLaminar = 0.00001, dpLaminar(displayUnit = "Pa") = 50, V_flowNominal = 0.0001, dpNominal(displayUnit = "Pa") = 6000, T0fixed = true, tapT = 0.5)  annotation(
    Placement(transformation(origin = {118, 80}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Thermal.FluidHeatFlow.Sensors.TemperatureSensor Temperature_Sensor(medium = Modelica.Thermal.FluidHeatFlow.Media.Water())  annotation(
    Placement(transformation(origin = {160, 80}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Thermal_Masses1(C = 5000, T(start = 298.15,fixed = true, displayUnit = "K"))  annotation(
    Placement(transformation(origin = {36, 24}, extent = {{-10, -10}, {10, 10}}, rotation = 90)));
  Modelica.Thermal.HeatTransfer.Components.ThermalConductor ThermalConductor(G = 200)  annotation(
    Placement(transformation(origin = {-18, 60}, extent = {{-10, -10}, {10, 10}}, rotation = 90)));
  Modelica.Thermal.FluidHeatFlow.Components.Pipe pipe1(useHeatPort = true, medium = Modelica.Thermal.FluidHeatFlow.Media.Water(), m = 0.1, T0(displayUnit = "K") = 298.15, V_flow(start = 0.0001), V_flowLaminar = 0.00001, dpLaminar(displayUnit = "Pa") = 50, V_flowNominal = 0.0001, dpNominal(displayUnit = "Pa") = 2000, T0fixed = true, tapT = 0.5)  annotation(
    Placement(transformation(origin = {-18, 82}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Thermal.FluidHeatFlow.Components.Pipe pipe2(useHeatPort = true, medium = Modelica.Thermal.FluidHeatFlow.Media.Water(), m = 0.1, T0(displayUnit = "K") = 298.15, V_flow(start = 0.0001), V_flowLaminar = 0.00001, dpLaminar(displayUnit = "Pa") = 50, V_flowNominal = 0.0001, dpNominal(displayUnit = "Pa") = 2000, T0fixed = true, tapT = 0.5)  annotation(
    Placement(transformation(origin = {56, 80}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Thermal.HeatTransfer.Components.ThermalConductor ThermalConductor1(G = 100)  annotation(
    Placement(transformation(origin = {56, 52}, extent = {{-10, -10}, {10, 10}}, rotation = 90)));
  Modelica.Thermal.HeatTransfer.Sources.PrescribedTemperature PrescribedTemperature annotation(
    Placement(transformation(origin = {102, -80}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Sources.Constant const1(k = 1000)  annotation(
    Placement(transformation(origin = {-50, 58}, extent = {{-10, -10}, {10, 10}}, rotation = -90)));
  Modelica.Blocks.Sources.Constant const2(k = 500)  annotation(
    Placement(transformation(origin = {90, 36}, extent = {{-10, -10}, {10, 10}}, rotation = -90)));
  Modelica.Blocks.Sources.Constant const3(k = 298.15)  annotation(
    Placement(transformation(origin = {66, -80}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Mechanics.Rotational.Sources.Speed speed(phi(displayUnit = "rad"))  annotation(
    Placement(transformation(origin = {-86, 40}, extent = {{-10, -10}, {10, 10}}, rotation = 90)));
  Modelica.Blocks.Sources.Constant const4(k = 100)  annotation(
    Placement(transformation(origin = {-86, 8}, extent = {{-10, -10}, {10, 10}}, rotation = 90)));
  Modelica.Thermal.FluidHeatFlow.Sources.AbsolutePressure absolutePressure(p(displayUnit = "Pa") = 101325, medium = Modelica.Thermal.FluidHeatFlow.Media.Water())  annotation(
    Placement(transformation(origin = {-140, 82}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Thermal.HeatTransfer.Components.ThermalConductor Rad_CoolantToWall(G = 750)  annotation(
    Placement(transformation(origin = {122, 24}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Radiator_Wall(C = 1500, T(start = 298.15, fixed = true, displayUnit = "K"))  annotation(
    Placement(transformation(origin = {108, -14}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Thermal.HeatTransfer.Components.ThermalConductor Rad_WallToAir(G = 750)  annotation(
    Placement(transformation(origin = {-40, -32}, extent = {{-10, -10}, {10, 10}})));
equation
  connect(Battery_Heat_Source.port, Thermal_Masses.port) annotation(
    Line(points = {{-30, 28}, {-18, 28}}, color = {191, 0, 0}));
  connect(Thermal_Masses.port, ThermalConductor.port_a) annotation(
    Line(points = {{-18, 28}, {-18, 50}}, color = {191, 0, 0}));
  connect(ThermalConductor.port_b, pipe1.heatPort) annotation(
    Line(points = {{-18, 70}, {-19, 70}, {-19, 72}, {-18, 72}}, color = {191, 0, 0}));
  connect(Pump.flowPort_b, pipe1.flowPort_a) annotation(
    Line(points = {{-76, 82}, {-28, 82}}, color = {255, 0, 0}));
  connect(ThermalConductor1.port_b, pipe2.heatPort) annotation(
    Line(points = {{56, 62}, {57, 62}, {57, 70}, {56, 70}}, color = {191, 0, 0}));
  connect(Thermal_Masses1.port, Inverter_Heat_Source.port) annotation(
    Line(points = {{46, 24}, {46, 11}, {52, 11}, {52, 12}}, color = {191, 0, 0}));
  connect(Thermal_Masses1.port, ThermalConductor1.port_a) annotation(
    Line(points = {{46, 24}, {57, 24}, {57, 40}, {56.5, 40}, {56.5, 42}, {56, 42}}, color = {191, 0, 0}));
  connect(const1.y, Battery_Heat_Source.Q_flow) annotation(
    Line(points = {{-50, 47}, {-50, 28}}, color = {0, 0, 127}));
  connect(const2.y, Inverter_Heat_Source.Q_flow) annotation(
    Line(points = {{90, 25}, {89.5, 25}, {89.5, 12}, {72, 12}}, color = {0, 0, 127}));
  connect(const3.y, PrescribedTemperature.T) annotation(
    Line(points = {{77, -80}, {89, -80}}, color = {0, 0, 127}));
  connect(const4.y, speed.w_ref) annotation(
    Line(points = {{-86, 19}, {-86, 28}}, color = {0, 0, 127}));
  connect(Pump.flange_a, speed.flange) annotation(
    Line(points = {{-86, 72}, {-86, 50}}));
  connect(pipe1.flowPort_b, pipe2.flowPort_a) annotation(
    Line(points = {{-8, 82}, {-8, 81}, {10, 81}, {10, 82}, {46, 82}, {46, 80}}, color = {255, 0, 0}));
  connect(pipe2.flowPort_b, radiator.flowPort_a) annotation(
    Line(points = {{66, 80}, {108, 80}}, color = {255, 0, 0}));
  connect(radiator.flowPort_b, Pump.flowPort_a) annotation(
    Line(points = {{128, 80}, {139.922, 80}, {139.922, 6}, {139.375, 6}, {139.375, -4}, {138.75, -4}, {138.75, -12}, {139.5, -12}, {139.5, -50}, {-96, -50}, {-96, 82}}, color = {255, 0, 0}));
  connect(Temperature_Sensor.flowPort, radiator.flowPort_b) annotation(
    Line(points = {{150, 80}, {128, 80}}, color = {255, 0, 0}));
  connect(Pump.flowPort_a, absolutePressure.flowPort) annotation(
    Line(points = {{-96, 82}, {-150, 82}}, color = {255, 0, 0}));
  connect(radiator.heatPort, Rad_CoolantToWall.port_a) annotation(
    Line(points = {{118, 70}, {118, 50}, {112, 50}, {112, 24}}, color = {191, 0, 0}));
  connect(Rad_CoolantToWall.port_b, Radiator_Wall.port) annotation(
    Line(points = {{132, 24}, {108, 24}, {108, -24}}, color = {191, 0, 0}));
  connect(Radiator_Wall.port, Rad_WallToAir.port_a) annotation(
    Line(points = {{108, -24}, {-50, -24}, {-50, -32}}, color = {191, 0, 0}));
  connect(Rad_WallToAir.port_b, PrescribedTemperature.port) annotation(
    Line(points = {{-30, -32}, {112, -32}, {112, -80}}, color = {191, 0, 0}));
  annotation(
    uses(Modelica(version = "4.1.0")));
end F1_Thermal_Loop_Model;
