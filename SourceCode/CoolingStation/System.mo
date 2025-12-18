within CoolingStation;
package System "制冷系统模型"
  model SingleChiller "单台主机制冷循环"
    Component.ChillerWithHex                chillerWithHex(
      m1_flow_nominal=294.4,
      m2_flow_nominal=266.4,
      hexdp1_nominal=50000,
      hexdp2_nominal=50000,
      Q_flow_nominal=6682000,
      T_a1_nominal=290.15,
      T_a2_nominal=297.15,
      hexm1_flow_nominal=277,
      hexm2_flow_nominal=277)
      annotation (Placement(transformation(extent={{-18,-44},{76,50}})));
    Modelica.Blocks.Sources.BooleanExpression booleanExpression(y=true)
      annotation (Placement(transformation(extent={{-72,-10},{-52,10}})));
    Modelica.Blocks.Sources.Constant const(k=273.15 + 18)
      annotation (Placement(transformation(extent={{-108,4},{-88,24}})));
    Modelica.Blocks.Sources.RealExpression realExpression(y=1)
      annotation (Placement(transformation(extent={{-96,72},{-76,92}})));
    Modelica.Blocks.Sources.RealExpression realExpression1(y=0)
      annotation (Placement(transformation(extent={{-96,58},{-76,78}})));
    Modelica.Blocks.Sources.RealExpression realExpression2(y=1)
      annotation (Placement(transformation(extent={{-96,44},{-76,64}})));
    Modelica.Blocks.Sources.RealExpression realExpression3(y=0)
      annotation (Placement(transformation(extent={{-96,30},{-76,50}})));
    Modelica.Blocks.Sources.RealExpression realExpression4(y=0)
      annotation (Placement(transformation(extent={{-110,-30},{-90,-10}})));
    Modelica.Blocks.Sources.RealExpression realExpression5(y=1)
      annotation (Placement(transformation(extent={{-110,-44},{-90,-24}})));
    Modelica.Blocks.Sources.RealExpression realExpression6(y=0)
      annotation (Placement(transformation(extent={{-110,-58},{-90,-38}})));
    Modelica.Blocks.Sources.RealExpression realExpression7(y=1)
      annotation (Placement(transformation(extent={{-110,-72},{-90,-52}})));
    Buildings.Fluid.Sources.Boundary_pT bou1(redeclare package Medium =
          Buildings.Media.Water, nPorts=1)
      annotation (Placement(transformation(extent={{90,-12},{110,8}})));
    Buildings.Fluid.Sources.MassFlowSource_T boundary(
      redeclare package Medium = Buildings.Media.Water,
      m_flow=266.4,
      T=297.15,
      nPorts=1)
      annotation (Placement(transformation(extent={{108,54},{128,74}})));
    Buildings.Fluid.Sensors.Temperature senTem(redeclare package Medium =
          Buildings.Media.Water)
      annotation (Placement(transformation(extent={{-16,74},{4,94}})));
    Buildings.Fluid.Sensors.Temperature senTem1(redeclare package Medium =
          Buildings.Media.Water)
      annotation (Placement(transformation(extent={{60,58},{80,78}})));
    Buildings.Fluid.Sensors.Temperature senTem2(redeclare package Medium =
          Buildings.Media.Water)
      annotation (Placement(transformation(extent={{-58,-92},{-38,-72}})));
    Buildings.Fluid.Sensors.Temperature senTem3(redeclare package Medium =
          Buildings.Media.Water)
      annotation (Placement(transformation(extent={{118,-12},{138,8}})));
    Buildings.Fluid.HeatExchangers.CoolingTowers.Merkel merkel(
      redeclare package Medium = Buildings.Media.Water,
      m_flow_nominal=296.4,
      dp_nominal(displayUnit="kPa") = 60000,
      TWatIn_nominal=311.15,
      TWatOut_nominal=305.15,
      redeclare Buildings.Fluid.HeatExchangers.CoolingTowers.Data.UAMerkel
        UACor)
      annotation (Placement(transformation(extent={{-278,-6},{-198,72}})));
    Modelica.Blocks.Sources.Step step(
      height=1,
      offset=0,
      startTime=0)
      annotation (Placement(transformation(extent={{-360,82},{-340,102}})));
    Buildings.Fluid.Movers.SpeedControlled_y mov(
      redeclare package Medium = Buildings.Media.Water,
      redeclare CoolingStation.Component.Data.CoolingTowerPumpData per,
      addPowerToMedium=false)
      annotation (Placement(transformation(extent={{-214,-138},{-270,-82}})));
    Modelica.Blocks.Sources.Ramp ramp(
      height=1,
      duration=10,
      startTime=0)
      annotation (Placement(transformation(extent={{-278,-56},{-258,-36}})));
    Buildings.Fluid.Sources.Boundary_pT bou2(
      redeclare package Medium = Buildings.Media.Water,
      p=100000,
      nPorts=1)
      annotation (Placement(transformation(extent={{-166,-162},{-146,-142}})));
    Modelica.Blocks.Sources.Step step1(
      height=1,
      offset=33 + 273.15,
      startTime=0)
      annotation (Placement(transformation(extent={{-362,36},{-342,56}})));
  equation
    connect(booleanExpression.y,chillerWithHex. Chiswitch) annotation (Line(
          points={{-51,0},{-32,0},{-32,8.17},{-22.23,8.17}},     color={255,0,
            255}));
    connect(const.y,chillerWithHex. Tset) annotation (Line(points={{-87,14},{
            -32,14},{-32,17.1},{-21.76,17.1}},  color={0,0,127}));
    connect(realExpression.y,chillerWithHex. uL1) annotation (Line(points={{-75,82},
            {-22,82},{-22,64},{-2.49,64},{-2.49,54.23}},   color={0,0,127}));
    connect(realExpression1.y,chillerWithHex. uL2) annotation (Line(points={{-75,68},
            {8.79,68},{8.79,54.23}},                       color={0,0,127}));
    connect(realExpression2.y,chillerWithHex. uL3) annotation (Line(points={{-75,54},
            {-10,54},{-10,62},{20.07,62},{20.07,54.23}},  color={0,0,127}));
    connect(realExpression3.y,chillerWithHex. uL4) annotation (Line(points={{-75,40},
            {-24,40},{-24,64},{30.41,64},{30.41,54.23}}, color={0,0,127}));
    connect(realExpression4.y,chillerWithHex. uR1) annotation (Line(points={{-89,-20},
            {-32,-20},{-32,-2.64},{-21.76,-2.64}},       color={0,0,127}));
    connect(realExpression5.y,chillerWithHex. uR2) annotation (Line(points={{-89,-34},
            {-32,-34},{-32,-10.16},{-21.76,-10.16}},       color={0,0,127}));
    connect(realExpression6.y,chillerWithHex. uR3) annotation (Line(points={{-89,-48},
            {-32,-48},{-32,-17.68},{-21.76,-17.68}},         color={0,0,127}));
    connect(realExpression7.y,chillerWithHex. uR4) annotation (Line(points={{-89,-62},
            {-32,-62},{-32,-25.2},{-21.76,-25.2}},           color={0,0,127}));
    connect(bou1.ports[1], chillerWithHex.port_b2) annotation (Line(points={{
            110,-2},{114,-2},{114,-37.42},{77.88,-37.42}}, color={0,127,255}));
    connect(boundary.ports[1],chillerWithHex. port_a2) annotation (Line(
          points={{128,64},{132,64},{132,31.2},{76.94,31.2}},color={0,127,255}));
    connect(senTem.port,chillerWithHex. port_a1) annotation (Line(points={{-6,74},
            {-6,62},{-28,62},{-28,31.2},{-18,31.2}},
                                                   color={0,127,255}));
    connect(senTem1.port,chillerWithHex. port_a2) annotation (Line(points={{70,58},
            {70,56},{84,56},{84,31.2},{76.94,31.2}},        color={0,127,255}));
    connect(senTem3.port, chillerWithHex.port_b2) annotation (Line(points={{
            128,-12},{128,-37.42},{77.88,-37.42}}, color={0,127,255}));
    connect(senTem2.port,chillerWithHex.port_b1)  annotation (Line(points={{-48,-92},
            {-48,-98},{-28,-98},{-28,-37.42},{-18,-37.42}},          color={0,
            127,255}));
    connect(merkel.port_b, chillerWithHex.port_a1) annotation (Line(points={{
            -198,33},{-98,33},{-98,28},{-28,28},{-28,31.2},{-18,31.2}}, color=
           {0,127,255}));
    connect(step.y, merkel.y) annotation (Line(points={{-339,92},{-286,92},{
            -286,64.2}},  color={0,0,127}));
    connect(chillerWithHex.port_b1, mov.port_a) annotation (Line(points={{-18,
            -37.42},{-28,-37.42},{-28,-110},{-214,-110}}, color={0,127,255}));
    connect(mov.port_b, merkel.port_a) annotation (Line(points={{-270,-110},{
            -288,-110},{-288,33},{-278,33}}, color={0,127,255}));
    connect(ramp.y, mov.y) annotation (Line(points={{-257,-46},{-242,-46},{
            -242,-76.4}}, color={0,0,127}));
    connect(bou2.ports[1], mov.port_a) annotation (Line(points={{-146,-152},{
            -140,-152},{-140,-110},{-214,-110}}, color={0,127,255}));
    connect(step1.y, merkel.TAir) annotation (Line(points={{-341,46},{-300,46},
            {-300,48.6},{-286,48.6}}, color={0,0,127}));
    annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
          coordinateSystem(preserveAspectRatio=false)),
      experiment(StopTime=7300, __Dymola_Algorithm="Dassl"));
  end SingleChiller;

  model System
    Buildings.Fluid.Chillers.ElectricEIR chi(
      redeclare package Medium1 = Buildings.Media.Water,
      redeclare package Medium2 = Buildings.Media.Water,
      m1_flow_nominal=294.4,
      m2_flow_nominal=266.4,
      dp1_nominal(displayUnit="kPa") = 60000,
      dp2_nominal(displayUnit="kPa") = 60000,
      have_switchover=false,
      per=CoolingStation.Component.Data.Chiller())
      annotation (Placement(transformation(extent={{14,-68},{-50,-4}})));
    Modelica.Blocks.Sources.BooleanExpression booleanExpression(y=true)
      annotation (Placement(transformation(extent={{88,12},{108,32}})));
    Modelica.Blocks.Sources.Step step(
      height=1,
      offset=273.15 + 18,
      startTime=3600)
      annotation (Placement(transformation(extent={{120,-54},{140,-34}})));
    Buildings.Fluid.HeatExchangers.CoolingTowers.Merkel merkel(
      redeclare package Medium = Buildings.Media.Water,
      m_flow_nominal=296.4,
      dp_nominal(displayUnit="kPa") = 60000,
      TWatIn_nominal=311.15,
      TWatOut_nominal=305.15,
      redeclare Buildings.Fluid.HeatExchangers.CoolingTowers.Data.UAMerkel
        UACor)
      annotation (Placement(transformation(extent={{-48,64},{8,112}})));
    Modelica.Blocks.Sources.Step step1(
      height=1,
      offset=0,
      startTime=3600)
      annotation (Placement(transformation(extent={{-184,156},{-164,176}})));
    Modelica.Blocks.Sources.Sine sine(
      amplitude=3,
      f=0.001,
      offset=33 + 273.15,
      startTime=1800)
      annotation (Placement(transformation(extent={{-180,126},{-160,146}})));
    Buildings.Fluid.Movers.SpeedControlled_y mov(
      redeclare package Medium = Buildings.Media.Water,
      redeclare Component.Data.ChillerPumpData per,
      addPowerToMedium=false) annotation (Placement(transformation(
          extent={{10,-10},{-10,10}},
          rotation=90,
          origin={36,34})));
    Modelica.Blocks.Sources.Ramp ramp(
      height=1,
      duration=3600,
      startTime=3600)
      annotation (Placement(transformation(extent={{-234,108},{-214,128}})));
    Buildings.Fluid.Sources.Boundary_pT bou1(
      redeclare package Medium = Buildings.Media.Water,
      p=150000,
      nPorts=1)
      annotation (Placement(transformation(extent={{-4,40},{16,60}})));
    Buildings.Fluid.Movers.SpeedControlled_y mov1(
      redeclare package Medium = Buildings.Media.Water,
      redeclare Component.Data.ChillerPumpData per,
      addPowerToMedium=false) annotation (Placement(transformation(
          extent={{-10,-10},{10,10}},
          rotation=90,
          origin={-94,-114})));
    Modelica.Blocks.Sources.Ramp ramp1(
      height=1,
      duration=3600,
      startTime=3600)
      annotation (Placement(transformation(extent={{-164,-128},{-144,-108}})));
    Buildings.Fluid.HeatExchangers.PlateHeatExchangerEffectivenessNTU hex(
      redeclare package Medium1 = Buildings.Media.Water,
      redeclare package Medium2 = Buildings.Media.Water,
      m1_flow_nominal=277,
      m2_flow_nominal=277,
      dp1_nominal=50000,
      dp2_nominal=50000,
      configuration=Buildings.Fluid.Types.HeatExchangerConfiguration.CounterFlow,
      use_Q_flow_nominal=true,
      Q_flow_nominal(displayUnit="kW") = 6682000,
      T_a1_nominal=290.15,
      T_a2_nominal=297.15,
      eps_nominal=1)
      annotation (Placement(transformation(extent={{16,-17},{-16,17}},
          rotation=180,
          origin={-18,-169})));

    Buildings.Fluid.Sources.Boundary_pT bou2(
      redeclare package Medium = Buildings.Media.Water,
      p=150000,
      nPorts=1)
      annotation (Placement(transformation(extent={{-148,-170},{-128,-150}})));
    Buildings.Fluid.Sources.MassFlowSource_T boundary(
      redeclare package Medium = Buildings.Media.Water,
      m_flow=266.4,
      T=297.15,
      nPorts=1)
      annotation (Placement(transformation(extent={{-88,-222},{-68,-202}})));
    Buildings.Fluid.Sensors.Temperature senTem3(redeclare package Medium =
          Buildings.Media.Water)
      annotation (Placement(transformation(extent={{-84,-190},{-64,-170}})));
    Buildings.Fluid.Sources.Boundary_pT bou(redeclare package Medium =
          Buildings.Media.Water, nPorts=1)
      annotation (Placement(transformation(extent={{14,-232},{34,-212}})));
    Buildings.Fluid.Sensors.Temperature senTem1(redeclare package Medium =
          Buildings.Media.Water)
      annotation (Placement(transformation(extent={{62,-194},{82,-174}})));
    Buildings.Fluid.Sensors.Temperature senTem2(redeclare package Medium =
          Buildings.Media.Water)
      annotation (Placement(transformation(extent={{-54,-136},{-34,-116}})));
    Buildings.Fluid.Sensors.Temperature senTem4(redeclare package Medium =
          Buildings.Media.Water)
      annotation (Placement(transformation(extent={{-6,-134},{14,-114}})));
    Buildings.Fluid.Sensors.Temperature senTem5(redeclare package Medium =
          Buildings.Media.Water)
      annotation (Placement(transformation(extent={{-58,138},{-38,158}})));
    Buildings.Fluid.Sensors.Temperature senTem6(redeclare package Medium =
          Buildings.Media.Water)
      annotation (Placement(transformation(extent={{18,128},{38,148}})));
    Buildings.Fluid.Actuators.Valves.TwoWayLinear val(
      redeclare package Medium = Buildings.Media.Water,
      m_flow_nominal=296,
      CvData=Buildings.Fluid.Types.CvTypes.OpPoint,
      dpValve_nominal(displayUnit="kPa") = 2000000,
      dpFixed_nominal=1) annotation (Placement(transformation(
          extent={{10,-10},{-10,10}},
          rotation=90,
          origin={82,78})));
    Modelica.Blocks.Sources.Step step2(
      height=1,
      offset=0,
      startTime=3600)
      annotation (Placement(transformation(extent={{54,134},{74,154}})));
  equation
    connect(booleanExpression.y, chi.on) annotation (Line(points={{109,22},{
            114,22},{114,-26},{34,-26},{34,-26.4},{20.4,-26.4}}, color={255,0,
            255}));
    connect(step.y, chi.TSet) annotation (Line(points={{141,-44},{146,-44},{
            146,-60},{34,-60},{34,-45.6},{20.4,-45.6}}, color={0,0,127}));
    connect(step1.y, merkel.y) annotation (Line(points={{-163,166},{-88,166},
            {-88,107.2},{-53.6,107.2}}, color={0,0,127}));
    connect(sine.y, merkel.TAir) annotation (Line(points={{-159,136},{-84,136},
            {-84,97.6},{-53.6,97.6}}, color={0,0,127}));
    connect(ramp.y, mov.y) annotation (Line(points={{-213,118},{-90,118},{-90,
            86},{-56,86},{-56,34},{24,34}}, color={0,0,127}));
    connect(mov.port_b, chi.port_a1) annotation (Line(points={{36,24},{52,24},
            {52,0},{14,0},{14,-16.8}}, color={0,127,255}));
    connect(chi.port_b1, merkel.port_a) annotation (Line(points={{-50,-16.8},
            {-62,-16.8},{-62,88},{-48,88}}, color={0,127,255}));
    connect(bou1.ports[1], mov.port_a)
      annotation (Line(points={{16,50},{36,50},{36,44}}, color={0,127,255}));
    connect(mov1.port_b, chi.port_a2) annotation (Line(points={{-94,-104},{
            -94,-55.2},{-50,-55.2}}, color={0,127,255}));
    connect(chi.port_b2, hex.port_a2) annotation (Line(points={{14,-55.2},{14,
            -158.8},{-2,-158.8}}, color={0,127,255}));
    connect(hex.port_b2, mov1.port_a) annotation (Line(points={{-34,-158.8},{
            -94,-158.8},{-94,-124}}, color={0,127,255}));
    connect(ramp1.y, mov1.y) annotation (Line(points={{-143,-118},{-124,-118},
            {-124,-114},{-106,-114}}, color={0,0,127}));
    connect(bou2.ports[1], hex.port_b2) annotation (Line(points={{-128,-160},
            {-94,-160},{-94,-158.8},{-34,-158.8}}, color={0,127,255}));
    connect(boundary.ports[1], hex.port_a1) annotation (Line(points={{-68,
            -212},{-40,-212},{-40,-179.2},{-34,-179.2}}, color={0,127,255}));
    connect(senTem3.port, hex.port_a1) annotation (Line(points={{-74,-190},{
            -74,-196},{-40,-196},{-40,-179.2},{-34,-179.2}}, color={0,127,255}));
    connect(bou.ports[1], hex.port_b1) annotation (Line(points={{34,-222},{40,
            -222},{40,-179.2},{-2,-179.2}}, color={0,127,255}));
    connect(senTem1.port, hex.port_b1) annotation (Line(points={{72,-194},{72,
            -200},{40,-200},{40,-179.2},{-2,-179.2}}, color={0,127,255}));
    connect(senTem2.port, hex.port_b2) annotation (Line(points={{-44,-136},{
            -44,-158.8},{-34,-158.8}}, color={0,127,255}));
    connect(senTem4.port, hex.port_a2) annotation (Line(points={{4,-134},{4,
            -146},{-2,-146},{-2,-158.8}}, color={0,127,255}));
    connect(senTem5.port, merkel.port_a) annotation (Line(points={{-48,138},{
            -48,118},{-62,118},{-62,88},{-48,88}}, color={0,127,255}));
    connect(senTem6.port, merkel.port_b)
      annotation (Line(points={{28,128},{28,88},{8,88}}, color={0,127,255}));
    connect(merkel.port_b, val.port_a) annotation (Line(points={{8,88},{28,88},
            {28,94},{82,94},{82,88}}, color={0,127,255}));
    connect(val.port_b, mov.port_a) annotation (Line(points={{82,68},{82,50},
            {36,50},{36,44}}, color={0,127,255}));
    connect(step2.y, val.y) annotation (Line(points={{75,144},{80,144},{80,90},
            {62,90},{62,78},{70,78}}, color={0,0,127}));
    annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
          coordinateSystem(preserveAspectRatio=false)));
  end System;

  model System2
    Buildings.Fluid.Chillers.ElectricEIR chi(
      redeclare package Medium1 = Buildings.Media.Water,
      redeclare package Medium2 = Buildings.Media.Water,
      m1_flow_nominal=294.4,
      m2_flow_nominal=266.4,
      dp1_nominal(displayUnit="kPa") = 60000,
      dp2_nominal(displayUnit="kPa") = 60000,
      have_switchover=false,
      per=CoolingStation.Component.Data.Chiller())
      annotation (Placement(transformation(extent={{14,-68},{-50,-4}})));
    Modelica.Blocks.Sources.BooleanExpression booleanExpression(y=true)
      annotation (Placement(transformation(extent={{88,12},{108,32}})));
    Modelica.Blocks.Sources.Step step(
      height=1,
      offset=273.15 + 18,
      startTime=3600)
      annotation (Placement(transformation(extent={{30,-96},{50,-76}})));
    Buildings.Fluid.HeatExchangers.CoolingTowers.Merkel merkel(
      redeclare package Medium = Buildings.Media.Water,
      m_flow_nominal=296.4,
      dp_nominal(displayUnit="kPa") = 60000,
      TWatIn_nominal=311.15,
      TWatOut_nominal=305.15,
      redeclare Buildings.Fluid.HeatExchangers.CoolingTowers.Data.UAMerkel
        UACor)
      annotation (Placement(transformation(extent={{-48,64},{8,112}})));
    Modelica.Blocks.Sources.Step step1(
      height=1,
      offset=0,
      startTime=3600)
      annotation (Placement(transformation(extent={{-184,156},{-164,176}})));
    Modelica.Blocks.Sources.Sine sine(
      amplitude=3,
      f=0.001,
      offset=33 + 273.15,
      startTime=1800)
      annotation (Placement(transformation(extent={{-180,126},{-160,146}})));
    Buildings.Fluid.Movers.SpeedControlled_y mov(
      redeclare package Medium = Buildings.Media.Water,
      redeclare Component.Data.ChillerPumpData per,
      addPowerToMedium=false) annotation (Placement(transformation(
          extent={{10,-10},{-10,10}},
          rotation=90,
          origin={36,34})));
    Modelica.Blocks.Sources.Ramp ramp(
      height=1,
      duration=3600,
      startTime=3600)
      annotation (Placement(transformation(extent={{-234,108},{-214,128}})));
    Buildings.Fluid.Sources.Boundary_pT bou1(
      redeclare package Medium = Buildings.Media.Water,
      p=150000,
      nPorts=1)
      annotation (Placement(transformation(extent={{-4,40},{16,60}})));
    Buildings.Fluid.Movers.SpeedControlled_y mov1(
      redeclare package Medium = Buildings.Media.Water,
      redeclare Component.Data.ChillerPumpData per,
      addPowerToMedium=false) annotation (Placement(transformation(
          extent={{-10,-10},{10,10}},
          rotation=90,
          origin={-94,-114})));
    Modelica.Blocks.Sources.Ramp ramp1(
      height=1,
      duration=3600,
      startTime=3600)
      annotation (Placement(transformation(extent={{-164,-128},{-144,-108}})));
    Buildings.Fluid.HeatExchangers.PlateHeatExchangerEffectivenessNTU hex(
      redeclare package Medium1 = Buildings.Media.Water,
      redeclare package Medium2 = Buildings.Media.Water,
      m1_flow_nominal=277,
      m2_flow_nominal=277,
      dp1_nominal=50000,
      dp2_nominal=50000,
      configuration=Buildings.Fluid.Types.HeatExchangerConfiguration.CounterFlow,
      use_Q_flow_nominal=true,
      Q_flow_nominal(displayUnit="kW") = 6682000,
      T_a1_nominal=290.15,
      T_a2_nominal=297.15,
      eps_nominal=1)
      annotation (Placement(transformation(extent={{16,-17},{-16,17}},
          rotation=180,
          origin={-18,-243})));

    Buildings.Fluid.Sources.Boundary_pT bou2(
      redeclare package Medium = Buildings.Media.Water,
      p=150000,
      nPorts=3)
      annotation (Placement(transformation(extent={{-146,-186},{-126,-166}})));
    Buildings.Fluid.Sources.MassFlowSource_T boundary(
      redeclare package Medium = Buildings.Media.Water,
      m_flow=266.4,
      T=297.15,
      nPorts=1)
      annotation (Placement(transformation(extent={{-88,-296},{-68,-276}})));
    Buildings.Fluid.Sensors.Temperature senTem3(redeclare package Medium =
          Buildings.Media.Water)
      annotation (Placement(transformation(extent={{-84,-264},{-64,-244}})));
    Buildings.Fluid.Sources.Boundary_pT bou(redeclare package Medium =
          Buildings.Media.Water, nPorts=1)
      annotation (Placement(transformation(extent={{14,-306},{34,-286}})));
    Buildings.Fluid.Sensors.Temperature senTem1(redeclare package Medium =
          Buildings.Media.Water)
      annotation (Placement(transformation(extent={{62,-268},{82,-248}})));
    Buildings.Fluid.Sensors.Temperature senTem2(redeclare package Medium =
          Buildings.Media.Water)
      annotation (Placement(transformation(extent={{-54,-210},{-34,-190}})));
    Buildings.Fluid.Sensors.Temperature senTem4(redeclare package Medium =
          Buildings.Media.Water)
      annotation (Placement(transformation(extent={{-6,-208},{14,-188}})));
    Buildings.Fluid.Sensors.Temperature senTem5(redeclare package Medium =
          Buildings.Media.Water)
      annotation (Placement(transformation(extent={{-58,138},{-38,158}})));
    Buildings.Fluid.Sensors.Temperature senTem6(redeclare package Medium =
          Buildings.Media.Water)
      annotation (Placement(transformation(extent={{18,128},{38,148}})));
    Buildings.Fluid.Actuators.Valves.TwoWayLinear val(
      redeclare package Medium = Buildings.Media.Water,
      m_flow_nominal=296,
      CvData=Buildings.Fluid.Types.CvTypes.OpPoint,
      dpValve_nominal(displayUnit="kPa") = 2000000,
      dpFixed_nominal=1) annotation (Placement(transformation(
          extent={{10,-10},{-10,10}},
          rotation=90,
          origin={82,78})));
    Modelica.Blocks.Sources.Step step2(
      height=1,
      offset=0,
      startTime=3600)
      annotation (Placement(transformation(extent={{54,134},{74,154}})));
    Buildings.Fluid.Chillers.ElectricEIR chi1(
      redeclare package Medium1 = Buildings.Media.Water,
      redeclare package Medium2 = Buildings.Media.Water,
      m1_flow_nominal=294.4,
      m2_flow_nominal=266.4,
      dp1_nominal(displayUnit="kPa") = 60000,
      dp2_nominal(displayUnit="kPa") = 60000,
      have_switchover=false,
      per=CoolingStation.Component.Data.Chiller())
      annotation (Placement(transformation(extent={{470,-64},{406,0}})));
    Modelica.Blocks.Sources.BooleanExpression booleanExpression1(y=true)
      annotation (Placement(transformation(extent={{544,16},{564,36}})));
    Modelica.Blocks.Sources.Step step3(
      height=1,
      offset=273.15 + 18,
      startTime=3600)
      annotation (Placement(transformation(extent={{576,-50},{596,-30}})));
    Buildings.Fluid.HeatExchangers.CoolingTowers.Merkel merkel1(
      redeclare package Medium = Buildings.Media.Water,
      m_flow_nominal=296.4,
      dp_nominal(displayUnit="kPa") = 60000,
      TWatIn_nominal=311.15,
      TWatOut_nominal=305.15,
      redeclare Buildings.Fluid.HeatExchangers.CoolingTowers.Data.UAMerkel
        UACor)
      annotation (Placement(transformation(extent={{408,68},{464,116}})));
    Modelica.Blocks.Sources.Step step4(
      height=1,
      offset=0,
      startTime=3600)
      annotation (Placement(transformation(extent={{272,160},{292,180}})));
    Modelica.Blocks.Sources.Sine sine1(
      amplitude=3,
      f=0.001,
      offset=33 + 273.15,
      startTime=1800)
      annotation (Placement(transformation(extent={{276,130},{296,150}})));
    Buildings.Fluid.Movers.SpeedControlled_y mov2(
      redeclare package Medium = Buildings.Media.Water,
      redeclare Component.Data.ChillerPumpData per,
      addPowerToMedium=false) annotation (Placement(transformation(
          extent={{10,-10},{-10,10}},
          rotation=90,
          origin={492,38})));
    Modelica.Blocks.Sources.Ramp ramp2(
      height=1,
      duration=3600,
      startTime=3600)
      annotation (Placement(transformation(extent={{222,112},{242,132}})));
    Buildings.Fluid.Sources.Boundary_pT bou3(
      redeclare package Medium = Buildings.Media.Water,
      p=150000,
      nPorts=1)
      annotation (Placement(transformation(extent={{452,44},{472,64}})));
    Buildings.Fluid.Movers.SpeedControlled_y mov3(
      redeclare package Medium = Buildings.Media.Water,
      redeclare Component.Data.ChillerPumpData per,
      addPowerToMedium=false) annotation (Placement(transformation(
          extent={{-10,-10},{10,10}},
          rotation=90,
          origin={362,-110})));
    Modelica.Blocks.Sources.Ramp ramp3(
      height=1,
      duration=3600,
      startTime=3600)
      annotation (Placement(transformation(extent={{292,-124},{312,-104}})));
    Buildings.Fluid.Sensors.Temperature senTem7(redeclare package Medium =
          Buildings.Media.Water)
      annotation (Placement(transformation(extent={{398,142},{418,162}})));
    Buildings.Fluid.Sensors.Temperature senTem8(redeclare package Medium =
          Buildings.Media.Water)
      annotation (Placement(transformation(extent={{474,132},{494,152}})));
    Buildings.Fluid.Actuators.Valves.TwoWayLinear val1(
      redeclare package Medium = Buildings.Media.Water,
      m_flow_nominal=296,
      CvData=Buildings.Fluid.Types.CvTypes.OpPoint,
      dpValve_nominal(displayUnit="kPa") = 2000000,
      dpFixed_nominal=1) annotation (Placement(transformation(
          extent={{10,-10},{-10,10}},
          rotation=90,
          origin={538,82})));
    Modelica.Blocks.Sources.Step step5(
      height=1,
      offset=0,
      startTime=3600)
      annotation (Placement(transformation(extent={{510,138},{530,158}})));
    Buildings.Fluid.Sources.Boundary_pT bou4(
      redeclare package Medium = Buildings.Media.Water,
      nPorts=3)
      annotation (Placement(transformation(extent={{96,-210},{116,-190}})));
  equation
    connect(booleanExpression.y, chi.on) annotation (Line(points={{109,22},{
            114,22},{114,-26},{34,-26},{34,-26.4},{20.4,-26.4}}, color={255,0,
            255}));
    connect(step.y, chi.TSet) annotation (Line(points={{51,-86},{51,-88},{60,
            -88},{60,-45.6},{20.4,-45.6}}, color={0,0,127}));
    connect(step1.y, merkel.y) annotation (Line(points={{-163,166},{-88,166},
            {-88,107.2},{-53.6,107.2}}, color={0,0,127}));
    connect(sine.y, merkel.TAir) annotation (Line(points={{-159,136},{-84,136},
            {-84,97.6},{-53.6,97.6}}, color={0,0,127}));
    connect(ramp.y, mov.y) annotation (Line(points={{-213,118},{-90,118},{-90,
            86},{-56,86},{-56,34},{24,34}}, color={0,0,127}));
    connect(mov.port_b, chi.port_a1) annotation (Line(points={{36,24},{52,24},
            {52,0},{14,0},{14,-16.8}}, color={0,127,255}));
    connect(chi.port_b1, merkel.port_a) annotation (Line(points={{-50,-16.8},
            {-62,-16.8},{-62,88},{-48,88}}, color={0,127,255}));
    connect(bou1.ports[1], mov.port_a)
      annotation (Line(points={{16,50},{36,50},{36,44}}, color={0,127,255}));
    connect(mov1.port_b, chi.port_a2) annotation (Line(points={{-94,-104},{
            -94,-55.2},{-50,-55.2}}, color={0,127,255}));
    connect(ramp1.y, mov1.y) annotation (Line(points={{-143,-118},{-124,-118},
            {-124,-114},{-106,-114}}, color={0,0,127}));
    connect(boundary.ports[1], hex.port_a1) annotation (Line(points={{-68,
            -286},{-40,-286},{-40,-253.2},{-34,-253.2}}, color={0,127,255}));
    connect(senTem3.port, hex.port_a1) annotation (Line(points={{-74,-264},{
            -74,-270},{-40,-270},{-40,-253.2},{-34,-253.2}}, color={0,127,255}));
    connect(bou.ports[1], hex.port_b1) annotation (Line(points={{34,-296},{40,
            -296},{40,-253.2},{-2,-253.2}}, color={0,127,255}));
    connect(senTem1.port, hex.port_b1) annotation (Line(points={{72,-268},{72,
            -274},{40,-274},{40,-253.2},{-2,-253.2}}, color={0,127,255}));
    connect(senTem2.port, hex.port_b2) annotation (Line(points={{-44,-210},{
            -44,-232.8},{-34,-232.8}}, color={0,127,255}));
    connect(senTem4.port, hex.port_a2) annotation (Line(points={{4,-208},{4,
            -220},{-2,-220},{-2,-232.8}}, color={0,127,255}));
    connect(senTem5.port, merkel.port_a) annotation (Line(points={{-48,138},{
            -48,118},{-62,118},{-62,88},{-48,88}}, color={0,127,255}));
    connect(senTem6.port, merkel.port_b)
      annotation (Line(points={{28,128},{28,88},{8,88}}, color={0,127,255}));
    connect(merkel.port_b, val.port_a) annotation (Line(points={{8,88},{28,88},
            {28,94},{82,94},{82,88}}, color={0,127,255}));
    connect(val.port_b, mov.port_a) annotation (Line(points={{82,68},{82,50},
            {36,50},{36,44}}, color={0,127,255}));
    connect(step2.y, val.y) annotation (Line(points={{75,144},{80,144},{80,90},
            {62,90},{62,78},{70,78}}, color={0,0,127}));
    connect(booleanExpression1.y, chi1.on) annotation (Line(points={{565,26},
            {572,26},{572,-22.4},{476.4,-22.4}}, color={255,0,255}));
    connect(step3.y, chi1.TSet) annotation (Line(points={{597,-40},{604,-40},
            {604,-24},{496,-24},{496,-41.6},{476.4,-41.6}}, color={0,0,127}));
    connect(step4.y, merkel1.y) annotation (Line(points={{293,170},{388,170},
            {388,111.2},{402.4,111.2}}, color={0,0,127}));
    connect(sine1.y, merkel1.TAir) annotation (Line(points={{297,140},{384,
            140},{384,101.6},{402.4,101.6}}, color={0,0,127}));
    connect(ramp2.y, mov2.y) annotation (Line(points={{243,122},{384,122},{
            384,20},{512,20},{512,56},{480,56},{480,38}}, color={0,0,127}));
    connect(mov2.port_b, chi1.port_a1) annotation (Line(points={{492,28},{492,
            -12.8},{470,-12.8}}, color={0,127,255}));
    connect(chi1.port_b1, merkel1.port_a) annotation (Line(points={{406,-12.8},
            {388,-12.8},{388,92},{408,92}}, color={0,127,255}));
    connect(bou3.ports[1], mov2.port_a) annotation (Line(points={{472,54},{
            480,54},{480,48},{492,48}}, color={0,127,255}));
    connect(mov3.port_b, chi1.port_a2) annotation (Line(points={{362,-100},{
            362,-51.2},{406,-51.2}}, color={0,127,255}));
    connect(ramp3.y, mov3.y) annotation (Line(points={{313,-114},{313,-110},{
            350,-110}}, color={0,0,127}));
    connect(senTem7.port, merkel1.port_a) annotation (Line(points={{408,142},
            {408,128},{388,128},{388,92},{408,92}}, color={0,127,255}));
    connect(senTem8.port, merkel1.port_b) annotation (Line(points={{484,132},
            {484,92},{464,92}}, color={0,127,255}));
    connect(merkel1.port_b, val1.port_a)
      annotation (Line(points={{464,92},{538,92}}, color={0,127,255}));
    connect(val1.port_b, mov2.port_a) annotation (Line(points={{538,72},{538,
            60},{492,60},{492,48}}, color={0,127,255}));
    connect(step5.y, val1.y) annotation (Line(points={{531,148},{540,148},{
            540,100},{520,100},{520,82},{526,82}}, color={0,0,127}));
    connect(mov1.port_a, bou2.ports[1]) annotation (Line(points={{-94,-124},{-96,-124},{-96,-173.333},{-126,-173.333}},
                                                       color={0,127,255}));
    connect(bou2.ports[2], hex.port_b2) annotation (Line(points={{-126,-176},
            {-68,-176},{-68,-224},{-44,-224},{-44,-232.8},{-34,-232.8}},
          color={0,127,255}));
    connect(mov3.port_a, bou2.ports[3]) annotation (Line(points={{362,-120},{362,-136},{-96,-136},{-96,-178.667},{-126,-178.667}},
                                                                  color={0,
            127,255}));
    connect(chi.port_b2, bou4.ports[1]) annotation (Line(points={{14,-55.2},{14,-168},{28,-168},{28,-172},{124,-172},{124,-197.333},{116,
            -197.333}}, color={0,127,255}));
    connect(chi1.port_b2, bou4.ports[2]) annotation (Line(points={{470,-51.2},
            {484,-51.2},{484,-196},{128,-196},{128,-200},{116,-200}}, color={
            0,127,255}));
    connect(bou4.ports[3], hex.port_a2) annotation (Line(points={{116,-202.667},{116,-204},{124,-204},{124,-172},{24,-172},{24,-232.8},{-2,
            -232.8}},     color={0,127,255}));
    annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
          coordinateSystem(preserveAspectRatio=false)),
      experiment(StopTime=1000, __Dymola_Algorithm="Dassl"));
  end System2;

  model Coolingstation "完整的制冷系统模型"
    CoolingStation.Component.MultipleChiller singleChiller
      annotation (Placement(transformation(extent={{-78,12},{-4,90}})));

    Buildings.Fluid.Sensors.Temperature Tsupply(redeclare package Medium =
          Buildings.Media.Water)
      annotation (Placement(transformation(extent={{24,-60},{44,-40}})));
    Buildings.Fluid.Sensors.Temperature Treturn(redeclare package Medium =
          Buildings.Media.Water)
      annotation (Placement(transformation(extent={{82,-22},{102,-2}})));
    Modelica.Blocks.Sources.Step step(
      height=1,
      offset=1,
      startTime=3600)
      annotation (Placement(transformation(extent={{-142,118},{-122,138}})));
    Modelica.Blocks.Sources.Step step1(
      height=0,
      offset=1,
      startTime=3600)
      annotation (Placement(transformation(extent={{-142,88},{-122,108}})));
    Modelica.Blocks.Sources.Step step2(
      height=0,
      offset=1,
      startTime=3600)
      annotation (Placement(transformation(extent={{-144,56},{-124,76}})));
    Modelica.Blocks.Sources.Step step3(
      height=0,
      offset=1,
      startTime=3600)
      annotation (Placement(transformation(extent={{-176,30},{-156,50}})));
    Modelica.Blocks.Sources.Step step4(
      height=1,
      offset=273.15 + 27,
      startTime=3600)
      annotation (Placement(transformation(extent={{-142,-52},{-122,-32}})));
    Modelica.Blocks.Sources.Step step5(
      height=1,
      offset=273.15 + 17,
      startTime=3600)
      annotation (Placement(transformation(extent={{-142,-16},{-122,4}})));
    Modelica.Blocks.Sources.BooleanExpression booleanExpression(y=true)
      annotation (Placement(transformation(extent={{-144,8},{-124,28}})));
    Buildings.Fluid.Actuators.Valves.TwoWayLinear val(
      redeclare package Medium = Buildings.Media.Water,
      m_flow_nominal=265*4,
      CvData=Buildings.Fluid.Types.CvTypes.OpPoint,
      dpValve_nominal(displayUnit="kPa") = 1500000,
      dpFixed_nominal=1) annotation (Placement(transformation(
          extent={{10,-10},{-10,10}},
          rotation=90,
          origin={8,-56})));
    Modelica.Blocks.Sources.Step step6(
      height=1,
      offset=0,
      startTime=3600)
      annotation (Placement(transformation(extent={{-34,-64},{-14,-44}})));
    Buildings.Fluid.Sources.Boundary_pT bou(
      redeclare package Medium = Buildings.Media.Water,
      p=150000,
      nPorts=3)
      annotation (Placement(transformation(extent={{124,68},{144,88}})));
    Component.Loadpipe.Load2 load(
      mlim=50,
      Qmax(displayUnit="kW") = 7000000*4,
      T_trans=150) annotation (Placement(transformation(extent={{40,-82},{60,-62}})));
    Modelica.Blocks.Sources.IntegerExpression integerExpression(y=4)
      annotation (Placement(transformation(extent={{-104,136},{-84,156}})));
    Component.StorageTankWithPump storageTankWithPump
      annotation (Placement(transformation(extent={{-33,-33},{33,33}},
          rotation=-90,
          origin={43,-175})));
    Modelica.Blocks.Sources.Step step7(
      height=1,
      offset=0,
      startTime=3600)
      annotation (Placement(transformation(extent={{-6,-6},{6,6}},
          rotation=-90,
          origin={74,-100})));
    Modelica.Blocks.Sources.Step step8(
      height=-1,
      offset=1,
      startTime=3600)
      annotation (Placement(transformation(extent={{-7,-7},{7,7}},
          rotation=-90,
          origin={43,-101})));
    Modelica.Blocks.Sources.Step step9(
      height=-1,
      offset=1,
      startTime=3600)
      annotation (Placement(transformation(extent={{-7,-7},{7,7}},
          rotation=-90,
          origin={17,-101})));
    Buildings.Fluid.Sensors.MassFlowRate senMasFlo(redeclare package Medium =
          Buildings.Media.Water)
      annotation (Placement(transformation(extent={{-10,-10},{10,10}},
          rotation=-90,
          origin={-8,-132})));
    Buildings.Fluid.Sensors.MassFlowRate senMasFlo1(redeclare package Medium =
          Buildings.Media.Water)
      annotation (Placement(transformation(extent={{-10,-10},{10,10}},
          rotation=-90,
          origin={126,-124})));
    Buildings.Fluid.Sources.Boundary_pT bou1(redeclare package Medium =
          Buildings.Media.Water, nPorts=2)
      annotation (Placement(transformation(extent={{-94,-94},{-74,-74}})));
    Modelica.Blocks.Sources.RealExpression realExpression(y=1000) annotation (Placement(transformation(extent={{14,-32},{34,-12}})));
  equation
    connect(step.y, singleChiller.u1) annotation (Line(points={{-121,128},{-92,128},
            {-92,76.74},{-81.7,76.74}},        color={0,0,127}));
    connect(step1.y, singleChiller.u2) annotation (Line(points={{-121,98},{-94,98},
            {-94,67.38},{-81.7,67.38}},         color={0,0,127}));
    connect(step2.y, singleChiller.Cpump) annotation (Line(points={{-123,66},{-90,
            66},{-90,58.02},{-81.7,58.02}},      color={0,0,127}));
    connect(step3.y, singleChiller.CTpump) annotation (Line(points={{-155,40},{-98,
            40},{-98,47.88},{-81.7,47.88}},      color={0,0,127}));
    connect(step4.y, singleChiller.Twb) annotation (Line(points={{-121,-42},{-92,-42},
            {-92,16.68},{-81.7,16.68}},          color={0,0,127}));
    connect(step5.y, singleChiller.Tset) annotation (Line(points={{-121,-6},{-94,-6},
            {-94,26.04},{-81.7,26.04}},       color={0,0,127}));
    connect(booleanExpression.y, singleChiller.u) annotation (Line(points={{-123,18},
            {-96,18},{-96,37.74},{-81.7,37.74}},        color={255,0,255}));
    connect(singleChiller.port_b, val.port_a) annotation (Line(points={{-4,
            22.14},{-4,-46},{8,-46}}, color={0,127,255}));
    connect(step6.y, val.y) annotation (Line(points={{-13,-54},{-8,-54},{-8,
            -56},{-4,-56}}, color={0,0,127}));
    connect(val.port_b, load.port_a) annotation (Line(points={{8,-66},{8,-72},
            {40,-72}},               color={0,127,255}));
    connect(Tsupply.port, load.port_a) annotation (Line(points={{34,-60},{34,
            -72},{40,-72}},              color={0,127,255}));
    connect(integerExpression.y, singleChiller.n) annotation (Line(points={{
            -83,146},{-80,146},{-80,94},{-81.7,94},{-81.7,85.32}}, color={255,
            127,0}));
    connect(senMasFlo.port_b, storageTankWithPump.port_a) annotation (Line(
          points={{-8,-142},{-8,-159.16},{19.9,-159.16}}, color={0,127,255}));
    connect(storageTankWithPump.port_b, senMasFlo1.port_b) annotation (Line(
          points={{66.76,-158.5},{126,-158.5},{126,-134}}, color={0,127,255}));
    connect(step7.y, storageTankWithPump.Val9) annotation (Line(points={{74,
            -106.6},{74,-136},{56.2,-136},{56.2,-154.54}}, color={0,0,127}));
    connect(step8.y, storageTankWithPump.Val10)
      annotation (Line(points={{43,-108.7},{43,-154.54}}, color={0,0,127}));
    connect(step9.y, storageTankWithPump.StoragePumpSignal) annotation (Line(
          points={{17,-108.7},{17,-136},{29.8,-136},{29.8,-154.54}}, color={0,
            0,127}));
    connect(singleChiller.port_a, bou.ports[1]) annotation (Line(points={{-4,68.94},{66,68.94},{66,68},{150,68},{150,80.6667},{144,80.6667}},
          color={0,127,255}));
    connect(load.port_b, bou.ports[2]) annotation (Line(points={{60,-72},{92,
            -72},{92,-50},{146,-50},{146,60},{150,60},{150,78},{144,78}},
          color={0,127,255}));
    connect(senMasFlo1.port_a, bou.ports[3]) annotation (Line(points={{126,-114},{126,-50},{146,-50},{146,60},{150,60},{150,75.3333},{144,
            75.3333}}, color={0,127,255}));
    connect(bou1.ports[1], senMasFlo.port_a) annotation (Line(points={{-74,-82},{-20,-82},{-20,-84},{-8,-84},{-8,-122}},
                                                          color={0,127,255}));
    connect(Treturn.port, load.port_b) annotation (Line(points={{92,-22},{92,
            -72},{60,-72}}, color={0,127,255}));
    connect(singleChiller.port_b, bou1.ports[2]) annotation (Line(points={{-4,22.14},{-4,-38},{-68,-38},{-68,-86},{-74,-86}},
                                                            color={0,127,255}));
    connect(realExpression.y, load.CoolingLoad) annotation (Line(points={{35,-22},{50,-22},{50,-64.2}}, color={0,0,127}));
    annotation (
      Icon(coordinateSystem(preserveAspectRatio=false, extent={{-260,-220},{260,
              160}})),
      Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-260,-220},{
              260,160}})),
      experiment(StopTime=7200, __Dymola_Algorithm="Dassl"));
  end Coolingstation;

  model Coolingstation2 "完整的制冷系统模型 with new updated feature"
    //component
    Component.Chiller.SingleChiller2 singleChiller annotation (Placement(transformation(extent={{-190,66},{-134,104}})));

    Buildings.Fluid.Sources.Boundary_pT bou(
      redeclare package Medium = Buildings.Media.Water,
      p=100000,
      nPorts=6)
      annotation (Placement(transformation(extent={{150,72},{130,92}})));
    Buildings.Fluid.MixingVolumes.MixingVolume
                                        vol1(redeclare package Medium =
          Buildings.Media.Water,
      m_flow_nominal=296,
      V=0.1,                     nPorts=5)
      annotation (Placement(transformation(extent={{-128,-130},{-148,-150}})));
    Component.Chiller.SingleChiller2 singleChiller1 annotation (Placement(transformation(extent={{-188,16},{-132,54}})));
    Component.User_2pipe_Tref user(m_flow_nominal=296, dp_nominal=380000) annotation (Placement(transformation(extent={{14,-54},{72,-20}})));
    Component.Chiller.SingleChiller2 singleChiller2 annotation (Placement(transformation(extent={{-188,-34},{-132,4}})));
    Component.Chiller.SingleChiller2 singleChiller3 annotation (Placement(transformation(extent={{-188,-84},{-132,-46}})));
    Modelica.Blocks.Sources.Step step(
      height=1,
      offset=1,
      startTime=3600)
      annotation (Placement(transformation(extent={{-240,110},{-220,130}})));
    Modelica.Blocks.Sources.Step step1(
      height=0,
      offset=1,
      startTime=3600)
      annotation (Placement(transformation(extent={{-240,80},{-220,100}})));
    Modelica.Blocks.Sources.Step step2(
      height=0,
      offset=1,
      startTime=3600)
      annotation (Placement(transformation(extent={{-242,48},{-222,68}})));
    Modelica.Blocks.Sources.Step step3(
      height=0,
      offset=1,
      startTime=3600)
      annotation (Placement(transformation(extent={{-242,18},{-222,38}})));
    Modelica.Blocks.Sources.Step step4(
      height=1,
      offset=273.15 + 27,
      startTime=3600)
      annotation (Placement(transformation(extent={{-242,-52},{-222,-32}})));
    Modelica.Blocks.Sources.Step step5(
      height=1,
      offset=273.15 + 17,
      startTime=3600)
      annotation (Placement(transformation(extent={{-242,-22},{-222,-2}})));
    Modelica.Blocks.Sources.BooleanExpression booleanExpression(y=true)
      annotation (Placement(transformation(extent={{-242,0},{-222,20}})));
    Modelica.Blocks.Sources.RealExpression realExpression(y=80 + 273.15)
      annotation (Placement(transformation(extent={{-50,-30},{-30,-10}})));
    Modelica.Units.SI.Power Power_total=singleChiller.Power*4;
    Modelica.Blocks.Sources.RealExpression realExpression1(y=4)
      annotation (Placement(transformation(extent={{-24,-40},{-4,-20}})));
    Buildings.Fluid.Sensors.MassFlowRate senMasFlo_usera annotation (Placement(transformation(extent={{-72,-100},{-52,-80}})));
    Buildings.Fluid.Sensors.MassFlowRate senMasFlo_userb annotation (Placement(transformation(extent={{106,-46},{126,-26}})));
  equation
    connect(singleChiller.port_a,bou. ports[1]) annotation (Line(points={{
            -133.689,99.06},{124,99.06},{124,66},{130,66},{130,85.3333}},
          color={0,127,255}));
    connect(singleChiller.port_b,vol1. ports[1])
      annotation (Line(points={{-133.689,77.4},{-133.689,16},{-134.8,16},{-134.8,-130}},
                                                                                  color={0,127,255}));
    connect(singleChiller1.port_a,bou. ports[3])
      annotation (Line(points={{-131.689,49.06},{146,49.06},{146,60},{130,60},{
            130,82.6667}},                                                               color={0,127,255}));
    connect(singleChiller1.port_b,vol1. ports[2])
      annotation (Line(points={{-131.689,27.4},{-131.689,16.7},{-136.4,16.7},{-136.4,-130}},
                                                                                      color={0,127,255}));
    connect(singleChiller2.port_a,bou. ports[4])
      annotation (Line(points={{-131.689,-0.94},{-139.711,-0.94},{-139.711,
            81.3333},{130,81.3333}},                                                              color={0,127,255}));
    connect(singleChiller2.port_b,vol1. ports[3])
      annotation (Line(points={{-131.689,-22.6},{-120,-22.6},{-120,-90},{-154,-90},{-154,-130},{-138,-130}},      color={0,127,255}));
    connect(singleChiller3.port_b,vol1. ports[4])
      annotation (Line(points={{-131.689,-72.6},{-120,-72.6},{-120,-90},{-154,-90},{-154,-130},{-139.6,-130}},         color={0,127,255}));
    connect(singleChiller3.port_a,bou. ports[5])
      annotation (Line(points={{-131.689,-50.94},{-139.711,-50.94},{-139.711,80},
            {130,80}},                                                                              color={0,127,255}));

    //connector
    connect(step.y, singleChiller.Tset) annotation (Line(points={{-219,120},{-219,118},{-192,118},{-192,92.22},{-190,92.22}}, color={0,0,127}));
    connect(step1.y, singleChiller.fan_Spd) annotation (Line(points={{-219,90},{-196,90},{-196,88.8},{-190,88.8}}, color={0,0,127}));
    connect(singleChiller.Twb, step2.y) annotation (Line(points={{-190,85},{-214,85},{-214,58},{-221,58}}, color={0,0,127}));
    connect(singleChiller.controlValve_opening, step3.y)
      annotation (Line(points={{-190,81.2},{-212,81.2},{-212,28},{-221,28}}, color={0,0,127}));
    connect(booleanExpression.y, singleChiller.u) annotation (Line(points={{-221,10},{-192,10},{-192,78.16},{-190,78.16}}, color={255,0,255}));
    connect(singleChiller.coolingWaterPump_Spd, step5.y)
      annotation (Line(points={{-190,74.74},{-194,74.74},{-194,-12},{-221,-12}}, color={0,0,127}));
    connect(singleChiller.chilledWaterPump_Spd, step4.y);

    connect(step.y, singleChiller1.Tset);
    connect(step1.y, singleChiller1.fan_Spd);
    connect(singleChiller1.Twb, step2.y);
    connect(singleChiller1.controlValve_opening, step3.y);
    connect(booleanExpression.y, singleChiller1.u);
    connect(singleChiller1.coolingWaterPump_Spd, step5.y);
    connect(singleChiller1.chilledWaterPump_Spd, step4.y);

    connect(step.y, singleChiller2.Tset);
    connect(step1.y, singleChiller2.fan_Spd);
    connect(singleChiller2.Twb, step2.y);
    connect(singleChiller2.controlValve_opening, step3.y);
    connect(booleanExpression.y, singleChiller2.u);
    connect(singleChiller2.coolingWaterPump_Spd, step5.y);
    connect(singleChiller2.chilledWaterPump_Spd, step4.y);

    connect(step.y, singleChiller3.Tset);
    connect(step1.y, singleChiller3.fan_Spd);
    connect(singleChiller3.Twb, step2.y);
    connect(singleChiller3.controlValve_opening, step3.y);
    connect(booleanExpression.y, singleChiller3.u);
    connect(singleChiller3.coolingWaterPump_Spd, step5.y);
    connect(singleChiller3.chilledWaterPump_Spd, step4.y);

    connect(singleChiller3.port_a, singleChiller.port_b)
      annotation (Line(points={{-131.689,-50.94},{-139.711,-50.94},{-139.711,
            77.4},{-133.689,77.4}},                                                                  color={0,127,255}));
    connect(user.Tref, realExpression.y)
      annotation (Line(points={{14.29,-43.63},{2,-43.63},{2,-32},{4,-32},{4,-20},{-29,-20}}, color={0,0,127}));
    connect(user.port_a, senMasFlo_usera.port_b) annotation (Line(points={{14,-35.98},{2,-35.98},{2,-90},{-52,-90}}, color={0,127,255}));
    connect(senMasFlo_usera.port_a, vol1.ports[5])
      annotation (Line(points={{-72,-90},{-154,-90},{-154,-130},{-141.2,-130}}, color={0,127,255}));
    connect(user.port_b, senMasFlo_userb.port_a) annotation (Line(points={{72,-37},{89,-37},{89,-36},{106,-36}}, color={0,127,255}));
    connect(senMasFlo_userb.port_b, bou.ports[6])
      annotation (Line(points={{126,-36},{146,-36},{146,60},{130,60},{130,78.6667}}, color={0,127,255}));
    annotation (
      Icon(coordinateSystem(preserveAspectRatio=false, extent={{-200,-160},{200,100}})),
      Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-200,-160},{200,100}})),
      experiment(
        StopTime=7200,
        Tolerance=1e-05,
        __Dymola_Algorithm="Dassl"),
      Icon(coordinateSystem(preserveAspectRatio=false, extent={{-200,-100},{200,100}})),
      Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-200,-100},{200,100}})),
      experiment(StopTime=7200, __Dymola_Algorithm="Dassl"));
  end Coolingstation2;

  model Coolingstation_FMU "FMU"
    //component
    Component.Chiller.SingleChiller2 singleChiller annotation (Placement(transformation(extent={{-186,64},{-94,100}})));

    Buildings.Fluid.Sources.Boundary_pT bou(
      redeclare package Medium = Buildings.Media.Water,
      p=100000,
      nPorts=7) "定压点"
      annotation (Placement(transformation(extent={{204,88},{184,108}})));
    Component.StorageTankWithPump2 storageTankWithPump2_1
      annotation (Placement(transformation(extent={{-42,-48},{42,48}},
          rotation=-90,
          origin={84,-160})));
    Modelica.Blocks.Sources.Step step7(
      height=1,
      offset=0,
      startTime=3600)
      annotation (Placement(transformation(extent={{-6,-6},{6,6}},
          rotation=-90,
          origin={74,-100})));
    Modelica.Blocks.Sources.Step step8(
      height=-1,
      offset=1,
      startTime=3600)
      annotation (Placement(transformation(extent={{-7,-7},{7,7}},
          rotation=-90,
          origin={43,-101})));
    Modelica.Blocks.Sources.Step step9(
      height=-1,
      offset=1,
      startTime=3600)
      annotation (Placement(transformation(extent={{-7,-7},{7,7}},
          rotation=-90,
          origin={17,-101})));
    Buildings.Fluid.Sensors.MassFlowRate senMasFlo(redeclare package Medium =
          Buildings.Media.Water)
      annotation (Placement(transformation(extent={{-10,-10},{10,10}},
          rotation=-90,
          origin={-8,-132})));
    Buildings.Fluid.Sensors.MassFlowRate senMasFlo1(redeclare package Medium =
          Buildings.Media.Water)
      annotation (Placement(transformation(extent={{-10,-10},{10,10}},
          rotation=-90,
          origin={200,-126})));
    Buildings.Fluid.MixingVolumes.MixingVolume
                                        vol1(redeclare package Medium =
          Buildings.Media.Water,
      m_flow_nominal=296,
      V=0.1,                     nPorts=6)
      annotation (Placement(transformation(extent={{-130,-194},{-110,-174}})));
    Component.Chiller.SingleChiller2 singleChiller1 annotation (Placement(transformation(extent={{-186,18},{-94,54}})));
    Component.User.User_4pipe_Load user(m_flow_nominal=296, dp_nominal(displayUnit="kPa") = 380000)
      annotation (Placement(transformation(extent={{42,-82},{128,-10}})));
    Component.Chiller.SingleChiller2 singleChiller2 annotation (Placement(transformation(extent={{-188,-34},{-94,2}})));
    Component.Chiller.SingleChiller2 singleChiller3 annotation (Placement(transformation(extent={{-188,-84},{-94,-50}})));
    Modelica.Blocks.Sources.BooleanExpression chiller1_opening(y=true) annotation (Placement(transformation(extent={{-218,66},{-198,86}})));
    Modelica.Units.SI.Power Power_total=singleChiller.Power*4+storageTankWithPump2_1.Power;
    Modelica.Blocks.Interfaces.RealInput x "free_cooling/total_capacity"
      annotation (Placement(transformation(extent={{-300,4},{-260,44}}), iconTransformation(extent={{-300,4},{-260,44}})));
    //actuator
    Modelica.Blocks.Interfaces.RealInput pump_Spd "coolingpumpspeed" annotation (Placement(transformation(extent={{-300,-36},{-260,4}}),
          iconTransformation(extent={{-300,-36},{-260,4}})));
    Modelica.Blocks.Interfaces.RealInput pump2_Spd "coolingpumpspeed" annotation (Placement(transformation(extent={{-300,-74},{-260,-34}}),
          iconTransformation(extent={{-300,-74},{-260,-34}})));
    Modelica.Blocks.Interfaces.RealInput fan_rpm "coolingTowerFanSpeed" annotation (Placement(transformation(extent={{-300,-116},{-260,-76}}),
          iconTransformation(extent={{-300,-116},{-260,-76}})));
    Modelica.Blocks.Interfaces.RealInput controlValveOpening
      annotation (Placement(transformation(extent={{-300,-156},{-260,-116}}), iconTransformation(extent={{-300,-156},{-260,-116}})));

    //set point
    Modelica.Blocks.Interfaces.RealInput Tchws_set "冷冻水供水温度设定值"
      annotation (Placement(transformation(extent={{-298,170},{-258,210}}), iconTransformation(extent={{-298,170},{-258,210}})));
    Modelica.Blocks.Interfaces.RealOutput Tcws_set "冷却水供水温度设定值"
      annotation (Placement(transformation(extent={{-298,134},{-258,174}}), iconTransformation(extent={{-298,134},{-258,174}})));
    Modelica.Blocks.Interfaces.RealInput Twb "室外湿球温度" annotation (Placement(transformation(extent={{-300,84},{-260,124}}),
          iconTransformation(extent={{-300,84},{-260,124}})));
    //预留
    Modelica.Blocks.Interfaces.RealInput Act "冷却塔出水逼近温度设定值"
      annotation (Placement(transformation(extent={{-300,-198},{-260,-158}}),
      iconTransformation(extent={{-300,-198},{-260,-158}})));
    Modelica.Blocks.Interfaces.RealInput Ap "板换热交换逼近温度"
      annotation (Placement(transformation(extent={{-300,-178},{-260,-138}}),
      iconTransformation(extent={{-300,-240},{-260,-200}})));
    Modelica.Blocks.Interfaces.RealOutput DP_user "末端压差" annotation (Placement(transformation(extent={{282,64},{302,84}})));
    Modelica.Blocks.Sources.RealExpression realExpression1(y=user.pip1.dp) annotation (Placement(transformation(extent={{224,64},{244,84}})));
    Modelica.Blocks.Sources.RealExpression realExpression2(y=singleChiller.senTem1.T)
      annotation (Placement(transformation(extent={{224,42},{244,62}})));
    Modelica.Blocks.Interfaces.RealOutput Tchws "冷冻水供水温度" annotation (Placement(transformation(extent={{282,42},{302,62}})));
    Modelica.Blocks.Interfaces.RealInput n "opened chiller number" annotation (Placement(transformation(extent={{-300,44},{-260,84}}),
          iconTransformation(extent={{-300,44},{-260,84}})));
    Modelica.Blocks.Sources.BooleanExpression chiller2_opening(y=if n > 1 then true else false)
      annotation (Placement(transformation(extent={{-218,16},{-198,36}})));
    Modelica.Blocks.Sources.BooleanExpression chiller3_opening(y=if n > 2 then true else false)
      annotation (Placement(transformation(extent={{-216,-32},{-196,-12}})));
    Modelica.Blocks.Sources.BooleanExpression chiller4_opening(y=if n > 3 then true else false)
      annotation (Placement(transformation(extent={{-216,-82},{-196,-62}})));

    Modelica.Blocks.Sources.RealExpression realExpression3(y=singleChiller.senTem3.T)
      annotation (Placement(transformation(extent={{224,20},{244,40}})));
    Modelica.Blocks.Interfaces.RealOutput Tchwr "冷冻水供水温度" annotation (Placement(transformation(extent={{282,20},{302,40}})));
    Modelica.Blocks.Sources.RealExpression realExpression4(y=singleChiller.chiller.senTem1.T)
      annotation (Placement(transformation(extent={{224,-2},{244,18}})));
    Modelica.Blocks.Interfaces.RealOutput Tchwp "冷冻水经过板换后出水温度"
      annotation (Placement(transformation(extent={{282,-2},{302,18}})));
    Modelica.Blocks.Sources.RealExpression realExpression5(y=singleChiller.senTem.T)
      annotation (Placement(transformation(extent={{224,-24},{244,-4}})));
    Modelica.Blocks.Interfaces.RealOutput Tcws "冷却水供水温度" annotation (Placement(transformation(extent={{282,-24},{302,-4}})));
    Modelica.Blocks.Sources.RealExpression realExpression6(y=singleChiller.senTem2.T)
      annotation (Placement(transformation(extent={{224,-46},{244,-26}})));
    Modelica.Blocks.Interfaces.RealOutput Tcwr "冷却水回水温度" annotation (Placement(transformation(extent={{282,-46},{302,-26}})));
    Modelica.Blocks.Sources.RealExpression realExpression7(y=singleChiller.senTem2.T)
      annotation (Placement(transformation(extent={{224,-68},{244,-48}})));
    Modelica.Blocks.Interfaces.RealOutput Mchw "冷冻水质量流量" annotation (Placement(transformation(extent={{282,-68},{302,-48}})));
    Modelica.Blocks.Sources.RealExpression realExpression8(y=singleChiller.senTem2.T)
      annotation (Placement(transformation(extent={{224,-90},{244,-70}})));
    Modelica.Blocks.Interfaces.RealOutput Mcw "冷却水质量流量" annotation (Placement(transformation(extent={{282,-90},{302,-70}})));


    Modelica.Blocks.Sources.RealExpression realExpression10(y=Twb + Act)
      annotation (Placement(transformation(extent={{-318,122},{-298,142}})));
    //Modelica.Units.SI.Temperature Tchwp_set "冷冻水经过板换后的出水温度设定值";


    Modelica.Blocks.Interfaces.RealInput Load "负荷"
      annotation (Placement(transformation(extent={{-300,-228},{-260,-188}}),
      iconTransformation(extent={{-300,-280},{-260,-240}})));
    Modelica.Blocks.Sources.RealExpression realExpression9(y=singleChiller.senTem4.T)
      annotation (Placement(transformation(extent={{226,-112},{246,-92}})));
    Modelica.Blocks.Interfaces.RealOutput T_ct "冷却塔出口温度"
                                                                      annotation (Placement(transformation(extent={{284,-112},{304,-92}})));
    Modelica.Blocks.Sources.RealExpression realExpression11(y=Power_total)
      annotation (Placement(transformation(extent={{226,-132},{246,-112}})));
    Modelica.Blocks.Interfaces.RealOutput Power   annotation (Placement(transformation(extent={{284,-132},{304,-112}})));
  equation

    connect(senMasFlo.port_b, storageTankWithPump2_1.port_a)
      annotation (Line(points={{-8,-142},{-8,-148},{30,-148},{30,-118},{84,-118}},
                                                                         color={0,127,255}));
    connect(storageTankWithPump2_1.port_b, senMasFlo1.port_b)
      annotation (Line(points={{118.56,-139},{184,-139},{184,-140},{200,-140},{200,-136}},
                                                                        color={0,127,255}));
    connect(step7.y, storageTankWithPump2_1.Val9)
      annotation (Line(points={{74,-106.6},{74,-110},{100,-110},{100,-104},{128,-104},{128,-108},{129.12,-108},{129.12,-112.96}},
                                                                                    color={0,0,127}));
    connect(step8.y, storageTankWithPump2_1.Val10)
      annotation (Line(points={{43,-108.7},{62,-108.7},{62,-88},{118.56,-88},{118.56,-112.96}}, color={0,0,127}));
    connect(singleChiller.port_a,bou. ports[1]) annotation (Line(points={{-93.4889,95.32},{176,95.32},{176,82},{184,82},{184,101.429}},
          color={0,127,255}));
    connect(senMasFlo1.port_a,bou. ports[3]) annotation (Line(points={{200,-116},{200,82},{184,82},{184,99.1429}},
                       color={0,127,255}));
    connect(vol1.ports[1], senMasFlo.port_a) annotation (Line(points={{-123.333,-194},{-123.333,-170},{-116,-170},{-116,-112},{-8,-112},{-8,
            -122}},                                       color={0,127,255}));
    connect(singleChiller.port_b,vol1. ports[2])
      annotation (Line(points={{-93.4889,74.8},{-84,74.8},{-84,-112},{-116,-112},{-116,-194},{-122,-194}},
                                                                                  color={0,127,255}));
    connect(user.port_a,vol1. ports[3]) annotation (Line(points={{42,-46},{-84,-46},{-84,-112},{-116,-112},{-116,-194},{-120.667,-194}},
                                                                                                                          color={0,127,255}));
    connect(user.port_b,bou. ports[4]) annotation (Line(points={{128,-46},{184,-46},{184,98}},                  color={0,127,255}));
    connect(singleChiller1.port_a,bou. ports[5])
      annotation (Line(points={{-93.4889,49.32},{184,49.32},{184,96.8571}},              color={0,127,255}));
    connect(singleChiller1.port_b,vol1. ports[4])
      annotation (Line(points={{-93.4889,28.8},{-84,28.8},{-84,-112},{-116,-112},{-116,-194},{-119.333,-194}},
                                                                                      color={0,127,255}));
    connect(singleChiller2.port_a,bou. ports[6])
      annotation (Line(points={{-93.4778,-2.68},{-104,-2.68},{-104,-6},{-108,-6},{-108,95.7143},{184,95.7143}},
                                                                                                  color={0,127,255}));
    connect(singleChiller2.port_b,vol1. ports[5])
      annotation (Line(points={{-93.4778,-23.2},{-106,-23.2},{-106,-194},{-118,-194}},                            color={0,127,255}));
    connect(singleChiller3.port_b,vol1. ports[6])
      annotation (Line(points={{-93.4778,-73.8},{-116,-73.8},{-116,-78},{-116.667,-78},{-116.667,-194}},               color={0,127,255}));
    connect(singleChiller3.port_a,bou. ports[7])
      annotation (Line(points={{-93.4778,-54.42},{-84,-54.42},{-84,-6},{-76,-6},{-76,94},{184,94},{184,94.5714}},
                                                                                                    color={0,127,255}));

    //connector
    connect(chiller1_opening.y, singleChiller.u) annotation (Line(points={{-197,76},{-197,75.52},{-186,75.52}},           color={255,0,255}));

    connect(step9.y, storageTankWithPump2_1.StoragePump_POS)
      annotation (Line(points={{17,-108.7},{10,-108.7},{10,-126},{50,-126},{50,-124},{68,-124},{68,-132},{108,-132},{108,-112.96}},
                                                                                     color={0,0,127}));
    connect(realExpression1.y, DP_user) annotation (Line(points={{245,74},{292,74}}, color={0,0,127}));
    connect(realExpression2.y, Tchws) annotation (Line(points={{245,52},{292,52}}, color={0,0,127}));
    connect(chiller3_opening.y, singleChiller2.u) annotation (Line(points={{-195,-22},{-188,-22.48}}, color={255,0,255}));
    connect(singleChiller3.u, chiller4_opening.y) annotation (Line(points={{-188,-73.12},{-188,-72},{-195,-72}}, color={255,0,255}));
    connect(singleChiller1.u, chiller2_opening.y) annotation (Line(points={{-186,29.52},{-188,29.52},{-188,26},{-197,26}}, color={255,0,255}));

    //设定点温度连接
    connect(Tchws_set, singleChiller3.Tset);
    connect(Tchws_set, singleChiller2.Tset);
    connect(Tchws_set, singleChiller1.Tset);
    connect(Tchws_set, singleChiller.Tset);
    //风机转速连接
    connect(fan_rpm, singleChiller.fan_Spd);
    connect(fan_rpm, singleChiller1.fan_Spd);
    connect(fan_rpm, singleChiller2.fan_Spd);
    connect(fan_rpm, singleChiller3.fan_Spd);
    //阀门连接
    connect(singleChiller.controlValve_opening, controlValveOpening);
    connect(singleChiller1.controlValve_opening, controlValveOpening);
    connect(singleChiller2.controlValve_opening, controlValveOpening);
    connect(singleChiller3.controlValve_opening, controlValveOpening);
    //冷冻水泵连接
    connect(singleChiller.coolingWaterPump_Spd, pump_Spd);
    connect(singleChiller1.coolingWaterPump_Spd, pump_Spd);
    connect(singleChiller2.coolingWaterPump_Spd, pump_Spd);
    connect(singleChiller3.coolingWaterPump_Spd, pump_Spd);
    //冷却水泵链接
    connect(singleChiller.chilledWaterPump_Spd, pump2_Spd);
    connect(singleChiller1.chilledWaterPump_Spd, pump2_Spd);
    connect(singleChiller2.chilledWaterPump_Spd, pump2_Spd);
    connect(singleChiller3.chilledWaterPump_Spd, pump2_Spd);
    //室外温度连接
    connect(Twb, singleChiller.Twb);
    connect(Twb, singleChiller1.Twb);
    connect(Twb, singleChiller2.Twb);
    connect(Twb, singleChiller3.Twb);


    connect(realExpression3.y, Tchwr) annotation (Line(points={{245,30},{292,30}}, color={0,0,127}));
    connect(realExpression4.y, Tchwp) annotation (Line(points={{245,8},{292,8}}, color={0,0,127}));
    connect(realExpression5.y, Tcws) annotation (Line(points={{245,-14},{292,-14}}, color={0,0,127}));
    connect(realExpression6.y, Tcwr) annotation (Line(points={{245,-36},{292,-36}}, color={0,0,127}));
    connect(realExpression7.y, Mchw) annotation (Line(points={{245,-58},{292,-58}}, color={0,0,127}));
    connect(realExpression8.y, Mcw) annotation (Line(points={{245,-80},{292,-80}}, color={0,0,127}));
    connect(realExpression10.y, Tcws_set) annotation (Line(points={{-297,132},{-288,132},{-288,154},{-278,154}},
                                                                                           color={0,0,127}));
    connect(Load, user.Load) annotation (Line(points={{-280,-208},{-119,-208},{-119,-34.12},{41.57,-34.12}}, color={0,0,127}));
    connect(realExpression9.y, T_ct) annotation (Line(points={{247,-102},{294,-102}}, color={0,0,127}));
    connect(n, user.n) annotation (Line(points={{-280,64},{-240,64},{-240,-24},{26,-24},{26,-22.6},{41.57,-22.6}},
                                                                                                                 color={0,0,127}));
    connect(realExpression11.y, Power) annotation (Line(points={{247,-122},{294,-122}}, color={0,0,127}));
    annotation (
      Icon(coordinateSystem(preserveAspectRatio=false, extent={{-300,-180},{320,140}})),
      Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-300,-180},{320,140}})),
      experiment(StopTime=7200, __Dymola_Algorithm="Dassl"),
      Icon(coordinateSystem(preserveAspectRatio=false, extent={{-200,-100},{200,100}})),
      Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-200,-100},{200,100}})),
      experiment(StopTime=7200, __Dymola_Algorithm="Dassl"));
  end Coolingstation_FMU;

  model Coolingstation3_Tref "完整的制冷系统模型 with new updated feature"
    //component
    Component.Chiller.SingleChiller2 singleChiller(
      m1_flow_nominal=296,
      m2_flow_nominal=296,
      chidp2_nominal=20000,
      valdp1_nominal(displayUnit="Pa") = 10,
      valdp2_nominal(displayUnit="Pa") = 10,
      hexdp2_nominal=20000,
      Q_flow_nominal=5000000,
      T_a1_nominal=291.15,
      T_a2_nominal=305.15,
      hexm1_flow_nominal=296,
      hexm2_flow_nominal=296) annotation (Placement(transformation(extent={{-132,26},{-66,66}})));

    Buildings.Fluid.Sources.Boundary_pT bou(
      redeclare package Medium = Buildings.Media.Water,
      p=100000,
      T=297.15,
      nPorts=3)
      annotation (Placement(transformation(extent={{150,72},{130,92}})));
    Buildings.Fluid.MixingVolumes.MixingVolume
                                        vol1(redeclare package Medium =
          Buildings.Media.Water,
      m_flow_nominal=296,
      V=0.1,                     nPorts=1)
      annotation (Placement(transformation(extent={{-60,-96},{-80,-116}})));
    Component.User.User_1pipe_Tref user(m_flow_nominal=296, dp_nominal=360000)
      annotation (Placement(transformation(extent={{18,-80},{78,-16}})));
    Modelica.Blocks.Sources.Step step3(
      height=0,
      offset=1,
      startTime=3600)
      annotation (Placement(transformation(extent={{-246,52},{-226,72}})));
    Modelica.Blocks.Sources.BooleanExpression booleanExpression(y=true)
      annotation (Placement(transformation(extent={{-218,-12},{-198,8}})));
    Modelica.Blocks.Sources.RealExpression realExpression(y=200 + 273.15)
      annotation (Placement(transformation(extent={{-24,-38},{-4,-18}})));
    Modelica.Units.SI.Power Power_total=singleChiller.Power*4;
    Modelica.Blocks.Sources.RealExpression pump2_SPD(y=50) "HZ" annotation (Placement(transformation(extent={{-218,-28},{-198,-8}})));
    Modelica.Blocks.Sources.RealExpression pump1_SPD(y=44) "Hz" annotation (Placement(transformation(extent={{-218,2},{-198,22}})));
    Modelica.Blocks.Sources.RealExpression fan_SPD(y=50) "Hz"
                                                             annotation (Placement(transformation(extent={{-218,64},{-198,84}})));
    Modelica.Blocks.Sources.RealExpression tset(y=18 + 273.15) "K" annotation (Placement(transformation(extent={{-216,80},{-196,100}})));
    Modelica.Blocks.Sources.RealExpression Tair(y=38 + 273.15) "K" annotation (Placement(transformation(extent={{-218,18},{-198,38}})));
    Modelica.Blocks.Sources.CombiTimeTable combiTimeTable(table=[0.0,25; 1000,25; 1000,50; 2000,50])
      annotation (Placement(transformation(extent={{-244,22},{-224,42}})));
  equation

    //connector
    connect(singleChiller.controlValve_opening, step3.y)
      annotation (Line(points={{-132,42},{-192,42},{-192,62},{-225,62}},     color={0,0,127}));
    connect(booleanExpression.y, singleChiller.u) annotation (Line(points={{-197,-2},{-160,-2},{-160,38.8},{-132,38.8}},   color={255,0,255}));

    connect(pump2_SPD.y, singleChiller.chilledWaterPump_Spd)
      annotation (Line(points={{-197,-18},{-138,-18},{-138,31.6},{-132,31.6}}, color={0,0,127}));
    connect(pump1_SPD.y, singleChiller.coolingWaterPump_Spd)
      annotation (Line(points={{-197,12},{-140,12},{-140,35.2},{-132,35.2}}, color={0,0,127}));
    connect(singleChiller.port_b, vol1.ports[1])
      annotation (Line(points={{-65.6333,38},{-56,38},{-56,-12},{-72,-12},{-72,-92},{-70,-92},{-70,-96}},
                                                                                  color={0,127,255}));
    connect(singleChiller.port_a, bou.ports[2])
      annotation (Line(points={{-65.6333,60.8},{134,60.8},{134,60},{130,60},{130,82}}, color={0,127,255}));
    connect(vol1.ports[1], user.port_a)
      annotation (Line(points={{-70,-96},{-70,-92},{-72,-92},{-72,-12},{8,-12},{8,-48.64},{18.6,-48.64}}, color={0,127,255}));
    connect(user.port_b, bou.ports[3]) annotation (Line(points={{78.6,-48.64},{130,-48.64},{130,79.3333}}, color={0,127,255}));
    connect(realExpression.y, user.Tref) annotation (Line(points={{-3,-28},{6,-28},{6,-60.48},{18.3,-60.48}}, color={0,0,127}));
    connect(singleChiller.Tset, tset.y) annotation (Line(points={{-132,53.6},{-134,53.6},{-134,90},{-195,90}}, color={0,0,127}));
    connect(singleChiller.Twb, Tair.y)
      annotation (Line(points={{-132,46},{-194,46},{-194,40},{-188,40},{-188,28},{-197,28}}, color={0,0,127}));
    connect(singleChiller.fan_Spd, combiTimeTable.y[1])
      annotation (Line(points={{-132,50},{-218,50},{-218,40},{-223,40},{-223,32}}, color={0,0,127}));
    annotation (
      Icon(coordinateSystem(preserveAspectRatio=false, extent={{-200,-160},{200,100}})),
      Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-200,-160},{200,100}})),
      experiment(
        StopTime=7200,
        Tolerance=1e-05,
        __Dymola_Algorithm="Dassl"),
      Icon(coordinateSystem(preserveAspectRatio=false, extent={{-200,-100},{200,100}})),
      Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-200,-100},{200,100}})),
      experiment(StopTime=7200, __Dymola_Algorithm="Dassl"));
  end Coolingstation3_Tref;

  model Coolingstation3_Load "load as an input/failed case"
    //component
    Component.Chiller.SingleChiller2 singleChiller(
      m1_flow_nominal=322,
      m2_flow_nominal=294.6,
      chidp1_nominal=45000,
      chidp2_nominal=120000,
      valdp1_nominal(displayUnit="Pa") = 10,
      valdp2_nominal(displayUnit="Pa") = 10,
      hexdp1_nominal=45000,
      hexdp2_nominal=72000,
      Q_flow_nominal=5000000,
      T_a1_nominal=297.15,
      T_a2_nominal=311.15,
      hexm1_flow_nominal=322,
      hexm2_flow_nominal=294.6) annotation (Placement(transformation(extent={{-130,28},{-74,66}})));

    Buildings.Fluid.Sources.Boundary_pT bou(
      redeclare package Medium = Buildings.Media.Water,
      p=100000,
      nPorts=3)
      annotation (Placement(transformation(extent={{150,72},{130,92}})));
    Buildings.Fluid.MixingVolumes.MixingVolume
                                        vol1(redeclare package Medium =
          Buildings.Media.Water,
      m_flow_nominal=296,
      V=0.1,                     nPorts=1)
      annotation (Placement(transformation(extent={{-86,-98},{-106,-118}})));
    Component.User.User_1pipe_Load user(m_flow_nominal=296, dp_nominal=290000)
      annotation (Placement(transformation(extent={{18,-80},{78,-16}})));
    Modelica.Blocks.Sources.Step step(
      height=1,
      offset=18,
      startTime=3600)
      annotation (Placement(transformation(extent={{-216,98},{-196,118}})));
    Modelica.Blocks.Sources.Step step1(
      height=0,
      offset=1,
      startTime=3600)
      annotation (Placement(transformation(extent={{-216,68},{-196,88}})));
    Modelica.Blocks.Sources.Step step2(
      height=0,
      offset=1,
      startTime=3600)
      annotation (Placement(transformation(extent={{-218,36},{-198,56}})));
    Modelica.Blocks.Sources.Step step3(
      height=0,
      offset=1,
      startTime=3600)
      annotation (Placement(transformation(extent={{-256,26},{-236,46}})));
    Modelica.Blocks.Sources.BooleanExpression booleanExpression(y=true)
      annotation (Placement(transformation(extent={{-218,-12},{-198,8}})));
    Modelica.Blocks.Sources.RealExpression realExpression(y=5000)
      annotation (Placement(transformation(extent={{-24,-38},{-4,-18}})));
    Modelica.Units.SI.Power Power_total=singleChiller.Power*4;
    Modelica.Blocks.Sources.RealExpression pump2_SPD(y=50) "HZ" annotation (Placement(transformation(extent={{-218,-28},{-198,-8}})));
    Modelica.Blocks.Sources.RealExpression pump1_SPD(y=50) "Hz" annotation (Placement(transformation(extent={{-218,2},{-198,22}})));
  equation

    //connector
    connect(step.y, singleChiller.Tset) annotation (Line(points={{-195,108},{-136,108},{-136,54.22},{-130,54.22}},            color={0,0,127}));
    connect(step1.y, singleChiller.fan_Spd) annotation (Line(points={{-195,78},{-138,78},{-138,50.8},{-130,50.8}}, color={0,0,127}));
    connect(singleChiller.Twb, step2.y) annotation (Line(points={{-130,47},{-130,46},{-197,46}},           color={0,0,127}));
    connect(singleChiller.controlValve_opening, step3.y)
      annotation (Line(points={{-130,43.2},{-140,43.2},{-140,60},{-192,60},{-192,62},{-228,62},{-228,36},{-235,36}},
                                                                             color={0,0,127}));
    connect(booleanExpression.y, singleChiller.u) annotation (Line(points={{-197,-2},{-160,-2},{-160,40.16},{-130,40.16}}, color={255,0,255}));

    connect(pump2_SPD.y, singleChiller.chilledWaterPump_Spd)
      annotation (Line(points={{-197,-18},{-138,-18},{-138,33.32},{-130,33.32}}, color={0,0,127}));
    connect(pump1_SPD.y, singleChiller.coolingWaterPump_Spd)
      annotation (Line(points={{-197,12},{-140,12},{-140,36.74},{-130,36.74}}, color={0,0,127}));
    connect(singleChiller.port_b, vol1.ports[1])
      annotation (Line(points={{-73.6889,39.4},{-73.6889,-92},{-94,-92},{-96,-92},{-96,-98}}, color={0,127,255}));
    connect(singleChiller.port_a, bou.ports[2])
      annotation (Line(points={{-73.6889,61.06},{134,61.06},{134,60},{130,60},{130,82}}, color={0,127,255}));
    connect(vol1.ports[1], user.port_a)
      annotation (Line(points={{-96,-98},{-96,-92},{-72,-92},{-72,-12},{8,-12},{8,-48},{18,-48}}, color={0,127,255}));
    connect(user.port_b, bou.ports[3]) annotation (Line(points={{78,-47.36},{130,-47.36},{130,79.3333}}, color={0,127,255}));
    connect(realExpression.y, user.Load) annotation (Line(points={{-3,-28},{6,-28},{6,-37.44},{17.7,-37.44}}, color={0,0,127}));
    annotation (
      Icon(coordinateSystem(preserveAspectRatio=false, extent={{-200,-160},{200,100}})),
      Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-200,-160},{200,100}})),
      experiment(
        StopTime=7200,
        Tolerance=1e-05,
        __Dymola_Algorithm="Dassl"),
      Icon(coordinateSystem(preserveAspectRatio=false, extent={{-200,-100},{200,100}})),
      Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-200,-100},{200,100}})),
      experiment(StopTime=7200, __Dymola_Algorithm="Dassl"));
  end Coolingstation3_Load;

  package Base "制冷系统模型"

    model Coolingstation_1Circuit_sum "完整的制冷系统模型 with new updated feature"
      //component
      Component.Chiller.SingleChiller_sum singleChiller(
        m1_flow_nominal=296,
        m2_flow_nominal=296,
        chidp1_nominal(displayUnit="kPa") = 45000,
        chidp2_nominal(displayUnit="kPa") = 80000,
        valdp1_nominal(displayUnit="Pa") = 10,
        valdp2_nominal(displayUnit="Pa") = 10,
        hexdp1_nominal(displayUnit="bar") = 45000,
        hexdp2_nominal(displayUnit="bar") = 80000,
        Q_flow_nominal=9000e3,
        T_a1_nominal=291.15,
        T_a2_nominal=299.15,
        hexm1_flow_nominal=296,
        hexm2_flow_nominal=296) annotation (Placement(transformation(extent={{-100,46},{-12,120}})));

      Buildings.Fluid.Sources.Boundary_pT bou(
        redeclare package Medium = Buildings.Media.Water,
        p=100000,
        T=297.15,
        nPorts=3)
        annotation (Placement(transformation(extent={{150,72},{130,92}})));
      Buildings.Fluid.MixingVolumes.MixingVolume
                                          vol1(redeclare package Medium =
            Buildings.Media.Water,
        m_flow_nominal=296,
        V=0.1,                     nPorts=1)
        annotation (Placement(transformation(extent={{30,-146},{10,-166}})));
      Component.User.User_1pipe_Tref user(m_flow_nominal=296, dp_nominal=205000)
        annotation (Placement(transformation(extent={{58,-80},{118,-16}})));
      Modelica.Blocks.Sources.RealExpression realExpression(y=300 + 273.15)
        annotation (Placement(transformation(extent={{26,-70},{46,-50}})));
      Modelica.Units.SI.Power Power_total=singleChiller.Power*4;
      Modelica.Blocks.Sources.RealExpression realExpression10(y=Twb + Act)
        annotation (Placement(transformation(extent={{-234,56},{-214,76}})));
      Modelica.Blocks.Interfaces.RealInput x "free_cooling/total_capacity"
        annotation (Placement(transformation(extent={{-214,-20},{-174,20}}),
                                                                           iconTransformation(extent={{-300,4},{-260,44}})));
      Modelica.Blocks.Interfaces.RealInput pump_Spd "coolingpumpspeed" annotation (Placement(transformation(extent={{-214,-60},{-174,-20}}),
            iconTransformation(extent={{-300,-36},{-260,4}})));
      Modelica.Blocks.Interfaces.RealInput pump2_Spd "chilledpumpspeed" annotation (Placement(transformation(extent={{-214,-98},{-174,-58}}),
            iconTransformation(extent={{-300,-74},{-260,-34}})));
      Modelica.Blocks.Interfaces.RealInput fan_rpm "coolingTowerFanSpeed" annotation (Placement(transformation(extent={{-214,-140},{-174,-100}}),
            iconTransformation(extent={{-300,-116},{-260,-76}})));
      Modelica.Blocks.Interfaces.RealInput controlValveOpening
        annotation (Placement(transformation(extent={{-214,-180},{-174,-140}}), iconTransformation(extent={{-300,-156},{-260,-116}})));
      Modelica.Blocks.Interfaces.RealInput Tchws_set "冷冻水供水温度设定值"
        annotation (Placement(transformation(extent={{-214,104},{-174,144}}), iconTransformation(extent={{-298,170},{-258,210}})));
      Modelica.Blocks.Interfaces.RealOutput Tcws_set "冷却水供水温度设定值"
        annotation (Placement(transformation(extent={{-214,68},{-174,108}}),  iconTransformation(extent={{-298,134},{-258,174}})));
      Modelica.Blocks.Interfaces.RealInput Twb "室外湿球温度" annotation (Placement(transformation(extent={{-216,18},{-176,58}}),
            iconTransformation(extent={{-300,84},{-260,124}})));
      Modelica.Blocks.Interfaces.RealInput Act "冷却塔出水逼近温度设定值"
        annotation (Placement(transformation(extent={{-214,-222},{-174,-182}}),
        iconTransformation(extent={{-300,-198},{-260,-158}})));
      Modelica.Blocks.Interfaces.RealInput Ap "板换热交换逼近温度"
        annotation (Placement(transformation(extent={{-214,-202},{-174,-162}}),
        iconTransformation(extent={{-300,-240},{-260,-200}})));
      Modelica.Blocks.Sources.RealExpression realExpression1(y=user.pip.dp) annotation (Placement(transformation(extent={{168,64},{188,84}})));
      Modelica.Blocks.Sources.RealExpression realExpression2(y=singleChiller.senTem1.T)
        annotation (Placement(transformation(extent={{168,42},{188,62}})));
      Modelica.Blocks.Sources.RealExpression realExpression3(y=singleChiller.senTem3.T)
        annotation (Placement(transformation(extent={{168,20},{188,40}})));
      Modelica.Blocks.Sources.RealExpression realExpression4(y=singleChiller.chiller.senTem1.T)
        annotation (Placement(transformation(extent={{168,-2},{188,18}})));
      Modelica.Blocks.Sources.RealExpression realExpression5(y=singleChiller.senTem.T)
        annotation (Placement(transformation(extent={{166,-24},{186,-4}})));
      Modelica.Blocks.Sources.RealExpression realExpression6(y=singleChiller.senTem2.T)
        annotation (Placement(transformation(extent={{168,-46},{188,-26}})));
      Modelica.Blocks.Sources.RealExpression realExpression7(y=singleChiller.senTem2.T)
        annotation (Placement(transformation(extent={{168,-68},{188,-48}})));
      Modelica.Blocks.Sources.RealExpression realExpression8(y=singleChiller.senTem2.T)
        annotation (Placement(transformation(extent={{168,-90},{188,-70}})));
      Modelica.Blocks.Sources.RealExpression realExpression9(y=singleChiller.senTem4.T)
        annotation (Placement(transformation(extent={{170,-112},{190,-92}})));
      Modelica.Blocks.Sources.RealExpression realExpression11(y=Power_total)
        annotation (Placement(transformation(extent={{170,-132},{190,-112}})));
      Modelica.Blocks.Interfaces.RealOutput DP_user "末端压差" annotation (Placement(transformation(extent={{226,64},{246,84}})));
      Modelica.Blocks.Interfaces.RealOutput Tchws "冷冻水供水温度" annotation (Placement(transformation(extent={{226,42},{246,62}})));
      Modelica.Blocks.Interfaces.RealOutput Tchwr "冷冻水供水温度" annotation (Placement(transformation(extent={{226,20},{246,40}})));
      Modelica.Blocks.Interfaces.RealOutput Tchwp "冷冻水经过板换后出水温度"
        annotation (Placement(transformation(extent={{226,-2},{246,18}})));
      Modelica.Blocks.Interfaces.RealOutput Tcws "冷却水供水温度" annotation (Placement(transformation(extent={{226,-24},{246,-4}})));
      Modelica.Blocks.Interfaces.RealOutput Tcwr "冷却水回水温度" annotation (Placement(transformation(extent={{226,-46},{246,-26}})));
      Modelica.Blocks.Interfaces.RealOutput Mchw "冷冻水质量流量" annotation (Placement(transformation(extent={{226,-68},{246,-48}})));
      Modelica.Blocks.Interfaces.RealOutput Mcw "冷却水质量流量" annotation (Placement(transformation(extent={{226,-90},{246,-70}})));
      Modelica.Blocks.Interfaces.RealOutput T_ct "冷却塔出口温度"
                                                                        annotation (Placement(transformation(extent={{228,-112},{248,-92}})));
      Modelica.Blocks.Interfaces.RealOutput Power   annotation (Placement(transformation(extent={{228,-132},{248,-112}})));
      Modelica.Blocks.Sources.BooleanExpression booleanExpression(y=true) annotation (Placement(transformation(extent={{-106,30},{-86,50}})));
      Modelica.Blocks.Sources.RealExpression realExpression12(y=singleChiller.senTem2.T - singleChiller.senTem.T)
        annotation (Placement(transformation(extent={{170,-152},{190,-132}})));
      Modelica.Blocks.Interfaces.RealOutput delta_Tcws "deltaC" annotation (Placement(transformation(extent={{228,-152},{248,-132}})));
    equation

      //connector

      connect(singleChiller.port_b, vol1.ports[1])
        annotation (Line(points={{-11.5111,68.2},{20,68.2},{20,-146}},              color={0,127,255}));
      connect(singleChiller.port_a, bou.ports[2])
        annotation (Line(points={{-12,110.38},{122,110.38},{122,66},{130,66},{130,82}},  color={0,127,255}));
      connect(vol1.ports[1], user.port_a)
        annotation (Line(points={{20,-146},{20,-8},{58.6,-8},{58.6,-48.64}},                                color={0,127,255}));
      connect(user.port_b, bou.ports[3]) annotation (Line(points={{118.6,-48.64},
              {130,-48.64},{130,83.3333}},                                                                   color={0,127,255}));
      connect(realExpression10.y,Tcws_set)  annotation (Line(points={{-213,66},{-204,66},{-204,88},{-194,88}},
                                                                                             color={0,0,127}));
      connect(realExpression1.y,DP_user)  annotation (Line(points={{189,74},{236,74}}, color={0,0,127}));
      connect(realExpression2.y,Tchws)  annotation (Line(points={{189,52},{236,52}}, color={0,0,127}));
      connect(realExpression3.y,Tchwr)  annotation (Line(points={{189,30},{236,30}}, color={0,0,127}));
      connect(realExpression4.y,Tchwp)  annotation (Line(points={{189,8},{236,8}}, color={0,0,127}));
      connect(realExpression5.y,Tcws)  annotation (Line(points={{187,-14},{236,-14}}, color={0,0,127}));
      connect(realExpression6.y,Tcwr)  annotation (Line(points={{189,-36},{236,-36}}, color={0,0,127}));
      connect(realExpression7.y,Mchw)  annotation (Line(points={{189,-58},{236,-58}}, color={0,0,127}));
      connect(realExpression8.y,Mcw)  annotation (Line(points={{189,-80},{236,-80}}, color={0,0,127}));
      connect(realExpression9.y,T_ct)  annotation (Line(points={{191,-102},{238,-102}}, color={0,0,127}));
      connect(realExpression11.y,Power)  annotation (Line(points={{191,-122},{238,-122}}, color={0,0,127}));

      //connector
      connect(Twb, singleChiller.Twb) annotation (Line(points={{-196,38},{-112,38},{-112,83},{-100,83}}, color={0,0,127}));
      connect(pump_Spd, singleChiller.coolingWaterPump_Spd)
        annotation (Line(points={{-194,-40},{-166,-40},{-166,54},{-110,54},{-110,63.02},{-100,63.02}},
                                                                                 color={0,0,127}));
      connect(pump2_Spd, singleChiller.chilledWaterPump_Spd)
        annotation (Line(points={{-194,-78},{-162,-78},{-162,56.36},{-100,56.36}},
                                                                                 color={0,0,127}));
      connect(singleChiller.fan_Spd, fan_rpm) annotation (Line(points={{-100,90.4},{-116,90.4},{-116,-120},{-194,-120}},
                                                                                                                     color={0,0,127}));
      connect(controlValveOpening, singleChiller.controlValve_opening)
        annotation (Line(points={{-194,-160},{-194,-60},{-100,-60},{-100,75.6}},
                                                                               color={0,0,127}));
      connect(Tchws_set, singleChiller.Tset) annotation (Line(points={{-194,124},{-133,124},{-133,97.06},{-100,97.06}},
                                                                                                                      color={0,0,127}));
      connect(booleanExpression.y, singleChiller.u) annotation (Line(points={{-85,40},{-82,40},{-82,34},{-84,34},{-84,28},{-108,28},{-108,
              69.68},{-100,69.68}},
                           color={255,0,255}));
      //singlechiller1
      //singlechiller2
      //singlchiller3

      connect(realExpression12.y, delta_Tcws) annotation (Line(points={{191,-142},{238,-142}}, color={0,0,127}));
      connect(realExpression.y, user.Tref) annotation (Line(points={{47,-60},{58.3,-60.48}}, color={0,0,127}));
      annotation (
        Icon(coordinateSystem(preserveAspectRatio=false, extent={{-200,-160},{160,100}})),
        Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-200,-160},{160,100}})),
        experiment(
          StopTime=7200,
          Tolerance=1e-05,
          __Dymola_Algorithm="Dassl"),
        Icon(coordinateSystem(preserveAspectRatio=false, extent={{-200,-100},{200,100}})),
        Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-200,-100},{200,100}})),
        experiment(StopTime=7200, __Dymola_Algorithm="Dassl"));
    end Coolingstation_1Circuit_sum;

    model Coolingstation_4Circuit_sum "完整的制冷系统模型 with new updated feature"
      //component
      Component.Chiller.SingleChiller_sum singleChiller(
        m1_flow_nominal=296,
        m2_flow_nominal=296,
        chidp1_nominal=45000,
        chidp2_nominal=80000,
        valdp1_nominal(displayUnit="Pa") = 10,
        valdp2_nominal(displayUnit="Pa") = 10,
        hexdp1_nominal=45000,
        hexdp2_nominal=80000,
        Q_flow_nominal=5000000,
        T_a1_nominal=291.15,
        T_a2_nominal=305.15,
        hexm1_flow_nominal=296,
        hexm2_flow_nominal=296) annotation (Placement(transformation(extent={{-96,46},{-8,120}})));

      Buildings.Fluid.Sources.Boundary_pT bou(
        redeclare package Medium = Buildings.Media.Water,
        p=100000,
        T=297.15,
        nPorts=6)
        annotation (Placement(transformation(extent={{150,72},{130,92}})));
      Buildings.Fluid.MixingVolumes.MixingVolume
                                          vol1(redeclare package Medium =
            Buildings.Media.Water,
        m_flow_nominal=296,
        V=0.1,                     nPorts=4)
        annotation (Placement(transformation(extent={{30,-146},{10,-166}})));
      Component.User.User_4pipe_Tref user(m_flow_nominal=296, dp_nominal=205000)
        annotation (Placement(transformation(extent={{58,-80},{118,-16}})));
      Modelica.Blocks.Sources.RealExpression realExpression(y=300 + 273.15)
        annotation (Placement(transformation(extent={{26,-70},{46,-50}})));
      Modelica.Units.SI.Power Power_total=singleChiller.Power*4;
      Modelica.Blocks.Sources.RealExpression realExpression10(y=Twb + Act)
        annotation (Placement(transformation(extent={{-234,56},{-214,76}})));
      Modelica.Blocks.Interfaces.RealInput x "free_cooling/total_capacity"
        annotation (Placement(transformation(extent={{-214,-20},{-174,20}}),
                                                                           iconTransformation(extent={{-300,4},{-260,44}})));
      Modelica.Blocks.Interfaces.RealInput pump_Spd "coolingpumpspeed" annotation (Placement(transformation(extent={{-214,-60},{-174,-20}}),
            iconTransformation(extent={{-300,-36},{-260,4}})));
      Modelica.Blocks.Interfaces.RealInput pump2_Spd "chilledpumpspeed" annotation (Placement(transformation(extent={{-214,-98},{-174,-58}}),
            iconTransformation(extent={{-300,-74},{-260,-34}})));
      Modelica.Blocks.Interfaces.RealInput fan_rpm "coolingTowerFanSpeed" annotation (Placement(transformation(extent={{-214,-140},{-174,-100}}),
            iconTransformation(extent={{-300,-116},{-260,-76}})));
      Modelica.Blocks.Interfaces.RealInput controlValveOpening
        annotation (Placement(transformation(extent={{-214,-180},{-174,-140}}), iconTransformation(extent={{-300,-156},{-260,-116}})));
      Modelica.Blocks.Interfaces.RealInput Tchws_set "冷冻水供水温度设定值"
        annotation (Placement(transformation(extent={{-214,104},{-174,144}}), iconTransformation(extent={{-298,170},{-258,210}})));
      Modelica.Blocks.Interfaces.RealOutput Tcws_set "冷却水供水温度设定值"
        annotation (Placement(transformation(extent={{-214,68},{-174,108}}),  iconTransformation(extent={{-298,134},{-258,174}})));
      Modelica.Blocks.Interfaces.RealInput Twb "室外湿球温度" annotation (Placement(transformation(extent={{-216,18},{-176,58}}),
            iconTransformation(extent={{-300,84},{-260,124}})));
      Modelica.Blocks.Interfaces.RealInput Act "冷却塔出水逼近温度设定值"
        annotation (Placement(transformation(extent={{-214,-222},{-174,-182}}),
        iconTransformation(extent={{-300,-198},{-260,-158}})));
      Modelica.Blocks.Interfaces.RealInput Ap "板换热交换逼近温度"
        annotation (Placement(transformation(extent={{-214,-202},{-174,-162}}),
        iconTransformation(extent={{-300,-240},{-260,-200}})));
      Modelica.Blocks.Sources.RealExpression realExpression1(y=user.pip.dp) annotation (Placement(transformation(extent={{168,64},{188,84}})));
      Modelica.Blocks.Sources.RealExpression realExpression2(y=singleChiller.senTem1.T)
        annotation (Placement(transformation(extent={{168,42},{188,62}})));
      Modelica.Blocks.Sources.RealExpression realExpression3(y=singleChiller.senTem3.T)
        annotation (Placement(transformation(extent={{168,20},{188,40}})));
      Modelica.Blocks.Sources.RealExpression realExpression4(y=singleChiller.chiller.senTem1.T)
        annotation (Placement(transformation(extent={{168,-2},{188,18}})));
      Modelica.Blocks.Sources.RealExpression realExpression5(y=singleChiller.senTem.T)
        annotation (Placement(transformation(extent={{166,-24},{186,-4}})));
      Modelica.Blocks.Sources.RealExpression realExpression6(y=singleChiller.senTem2.T)
        annotation (Placement(transformation(extent={{168,-46},{188,-26}})));
      Modelica.Blocks.Sources.RealExpression realExpression7(y=singleChiller.senTem2.T)
        annotation (Placement(transformation(extent={{168,-68},{188,-48}})));
      Modelica.Blocks.Sources.RealExpression realExpression8(y=singleChiller.senTem2.T)
        annotation (Placement(transformation(extent={{168,-90},{188,-70}})));
      Modelica.Blocks.Sources.RealExpression realExpression9(y=singleChiller.senTem4.T)
        annotation (Placement(transformation(extent={{170,-112},{190,-92}})));
      Modelica.Blocks.Sources.RealExpression realExpression11(y=Power_total)
        annotation (Placement(transformation(extent={{170,-132},{190,-112}})));
      Modelica.Blocks.Interfaces.RealOutput DP_user "末端压差" annotation (Placement(transformation(extent={{226,64},{246,84}})));
      Modelica.Blocks.Interfaces.RealOutput Tchws "冷冻水供水温度" annotation (Placement(transformation(extent={{226,42},{246,62}})));
      Modelica.Blocks.Interfaces.RealOutput Tchwr "冷冻水供水温度" annotation (Placement(transformation(extent={{226,20},{246,40}})));
      Modelica.Blocks.Interfaces.RealOutput Tchwp "冷冻水经过板换后出水温度"
        annotation (Placement(transformation(extent={{226,-2},{246,18}})));
      Modelica.Blocks.Interfaces.RealOutput Tcws "冷却水供水温度" annotation (Placement(transformation(extent={{226,-24},{246,-4}})));
      Modelica.Blocks.Interfaces.RealOutput Tcwr "冷却水回水温度" annotation (Placement(transformation(extent={{226,-46},{246,-26}})));
      Modelica.Blocks.Interfaces.RealOutput Mchw "冷冻水质量流量" annotation (Placement(transformation(extent={{226,-68},{246,-48}})));
      Modelica.Blocks.Interfaces.RealOutput Mcw "冷却水质量流量" annotation (Placement(transformation(extent={{226,-90},{246,-70}})));
      Modelica.Blocks.Interfaces.RealOutput T_ct "冷却塔出口温度"
                                                                        annotation (Placement(transformation(extent={{228,-112},{248,-92}})));
      Modelica.Blocks.Interfaces.RealOutput Power   annotation (Placement(transformation(extent={{228,-132},{248,-112}})));
      Modelica.Blocks.Sources.BooleanExpression booleanExpression(y=true) annotation (Placement(transformation(extent={{-106,30},{-86,50}})));
      Modelica.Blocks.Sources.RealExpression realExpression12(y=singleChiller.senTem2.T - singleChiller.senTem.T)
        annotation (Placement(transformation(extent={{170,-152},{190,-132}})));
      Modelica.Blocks.Interfaces.RealOutput delta_Tcws "deltaC" annotation (Placement(transformation(extent={{228,-152},{248,-132}})));
      Component.Chiller.SingleChiller_sum singleChiller1(
        m1_flow_nominal=296,
        m2_flow_nominal=296,
        chidp1_nominal=45000,
        chidp2_nominal=80000,
        valdp1_nominal(displayUnit="Pa") = 10,
        valdp2_nominal(displayUnit="Pa") = 10,
        hexdp1_nominal=45000,
        hexdp2_nominal=80000,
        Q_flow_nominal=5000000,
        T_a1_nominal=291.15,
        T_a2_nominal=305.15,
        hexm1_flow_nominal=296,
        hexm2_flow_nominal=296) annotation (Placement(transformation(extent={{-86,-22},{-26,22}})));
      Component.Chiller.SingleChiller_sum singleChiller2(
        m1_flow_nominal=296,
        m2_flow_nominal=296,
        chidp1_nominal=45000,
        chidp2_nominal=80000,
        valdp1_nominal(displayUnit="Pa") = 10,
        valdp2_nominal(displayUnit="Pa") = 10,
        hexdp1_nominal=45000,
        hexdp2_nominal=80000,
        Q_flow_nominal=5000000,
        T_a1_nominal=291.15,
        T_a2_nominal=305.15,
        hexm1_flow_nominal=296,
        hexm2_flow_nominal=296) annotation (Placement(transformation(extent={{-88,-92},{-28,-42}})));
      Component.Chiller.SingleChiller_sum singleChiller3(
        m1_flow_nominal=296,
        m2_flow_nominal=296,
        chidp1_nominal=45000,
        chidp2_nominal=80000,
        valdp1_nominal(displayUnit="Pa") = 10,
        valdp2_nominal(displayUnit="Pa") = 10,
        hexdp1_nominal=45000,
        hexdp2_nominal=80000,
        Q_flow_nominal=5000000,
        T_a1_nominal=291.15,
        T_a2_nominal=305.15,
        hexm1_flow_nominal=296,
        hexm2_flow_nominal=296) annotation (Placement(transformation(extent={{-90,-160},{-28,-108}})));
    equation

      //connector

      connect(singleChiller.port_b, vol1.ports[1])
        annotation (Line(points={{-7.51111,68.2},{23,68.2},{23,-146}},              color={0,127,255}));
      connect(singleChiller.port_a, bou.ports[2])
        annotation (Line(points={{-8,110.38},{122,110.38},{122,66},{130,66},{130,84}},   color={0,127,255}));
      connect(vol1.ports[1], user.port_a)
        annotation (Line(points={{23,-146},{23,-8},{58.6,-8},{58.6,-48.64}},                                color={0,127,255}));
      connect(user.port_b, bou.ports[3]) annotation (Line(points={{118.6,-48.64},{130,-48.64},{130,82.6667}},color={0,127,255}));
      connect(realExpression10.y,Tcws_set)  annotation (Line(points={{-213,66},{-204,66},{-204,88},{-194,88}},
                                                                                             color={0,0,127}));
      connect(realExpression1.y,DP_user)  annotation (Line(points={{189,74},{236,74}}, color={0,0,127}));
      connect(realExpression2.y,Tchws)  annotation (Line(points={{189,52},{236,52}}, color={0,0,127}));
      connect(realExpression3.y,Tchwr)  annotation (Line(points={{189,30},{236,30}}, color={0,0,127}));
      connect(realExpression4.y,Tchwp)  annotation (Line(points={{189,8},{236,8}}, color={0,0,127}));
      connect(realExpression5.y,Tcws)  annotation (Line(points={{187,-14},{236,-14}}, color={0,0,127}));
      connect(realExpression6.y,Tcwr)  annotation (Line(points={{189,-36},{236,-36}}, color={0,0,127}));
      connect(realExpression7.y,Mchw)  annotation (Line(points={{189,-58},{236,-58}}, color={0,0,127}));
      connect(realExpression8.y,Mcw)  annotation (Line(points={{189,-80},{236,-80}}, color={0,0,127}));
      connect(realExpression9.y,T_ct)  annotation (Line(points={{191,-102},{238,-102}}, color={0,0,127}));
      connect(realExpression11.y,Power)  annotation (Line(points={{191,-122},{238,-122}}, color={0,0,127}));

      //connector
      connect(Twb, singleChiller.Twb) annotation (Line(points={{-196,38},{-112,38},{-112,83},{-96,83}},  color={0,0,127}));
      connect(pump_Spd, singleChiller.coolingWaterPump_Spd)
        annotation (Line(points={{-194,-40},{-166,-40},{-166,54},{-110,54},{-110,63.02},{-96,63.02}},
                                                                                 color={0,0,127}));
      connect(pump2_Spd, singleChiller.chilledWaterPump_Spd)
        annotation (Line(points={{-194,-78},{-162,-78},{-162,56.36},{-96,56.36}},color={0,0,127}));
      connect(singleChiller.fan_Spd, fan_rpm) annotation (Line(points={{-96,90.4},{-116,90.4},{-116,-120},{-194,-120}},
                                                                                                                     color={0,0,127}));
      connect(controlValveOpening, singleChiller.controlValve_opening)
        annotation (Line(points={{-194,-160},{-194,-60},{-96,-60},{-96,75.6}}, color={0,0,127}));
      connect(Tchws_set, singleChiller.Tset) annotation (Line(points={{-194,124},{-133,124},{-133,97.06},{-96,97.06}},color={0,0,127}));
      connect(booleanExpression.y, singleChiller.u) annotation (Line(points={{-85,40},{-82,40},{-82,34},{-84,34},{-84,28},{-108,28},{-108,69.68},{
              -96,69.68}}, color={255,0,255}));
      //singlechiller1
      connect(Twb, singleChiller1.Twb);
      connect(pump_Spd, singleChiller1.coolingWaterPump_Spd);
      connect(pump2_Spd, singleChiller1.chilledWaterPump_Spd);
      connect(singleChiller1.fan_Spd, fan_rpm);
      connect(controlValveOpening, singleChiller1.controlValve_opening);
      connect(Tchws_set, singleChiller1.Tset);
      connect(booleanExpression.y, singleChiller1.u);
      //singlechiller2
      connect(Twb, singleChiller2.Twb);
      connect(pump_Spd, singleChiller2.coolingWaterPump_Spd);
      connect(pump2_Spd, singleChiller2.chilledWaterPump_Spd);
      connect(singleChiller2.fan_Spd, fan_rpm);
      connect(controlValveOpening, singleChiller2.controlValve_opening);
      connect(Tchws_set, singleChiller2.Tset);
      connect(booleanExpression.y, singleChiller2.u);
      //singlchiller3
      connect(Twb, singleChiller3.Twb);
      connect(pump_Spd, singleChiller3.coolingWaterPump_Spd);
      connect(pump2_Spd, singleChiller3.chilledWaterPump_Spd);
      connect(singleChiller3.fan_Spd, fan_rpm);
      connect(controlValveOpening, singleChiller3.controlValve_opening);
      connect(Tchws_set, singleChiller3.Tset);
      connect(booleanExpression.y, singleChiller3.u);


      connect(realExpression12.y, delta_Tcws) annotation (Line(points={{191,-142},{238,-142}}, color={0,0,127}));
      connect(realExpression.y, user.Tref) annotation (Line(points={{47,-60},{58.3,-60.48}}, color={0,0,127}));
      connect(singleChiller1.port_a, bou.ports[4]) annotation (Line(points={{-26,16.28},{130,16.28},{130,81.3333}}, color={0,127,255}));
      connect(singleChiller2.port_a, bou.ports[5])
        annotation (Line(points={{-28,-48.5},{18,-48.5},{18,16},{130,16},{130,80}}, color={0,127,255}));
      connect(singleChiller3.port_a, bou.ports[6])
        annotation (Line(points={{-28,-114.76},{14,-114.76},{14,-48},{18,-48},{18,16},{130,16},{130,78.6667}}, color={0,127,255}));
      connect(singleChiller3.port_b, vol1.ports[2])
        annotation (Line(points={{-27.6556,-144.4},{4,-144.4},{4,-136},{22,-136},{22,-142},{21,-142},{21,-146}}, color={0,127,255}));
      connect(singleChiller2.port_b, vol1.ports[3])
        annotation (Line(points={{-27.6667,-77},{22,-77},{22,-142},{19,-142},{19,-146}}, color={0,127,255}));
      connect(singleChiller1.port_b, vol1.ports[4])
        annotation (Line(points={{-25.6667,-8.8},{22,-8.8},{22,-142},{17,-142},{17,-146}}, color={0,127,255}));
      annotation (
        Icon(coordinateSystem(preserveAspectRatio=false, extent={{-200,-160},{160,100}})),
        Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-200,-160},{160,100}})),
        experiment(
          StopTime=7200,
          Tolerance=1e-05,
          __Dymola_Algorithm="Dassl"),
        Icon(coordinateSystem(preserveAspectRatio=false, extent={{-200,-100},{200,100}})),
        Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-200,-100},{200,100}})),
        experiment(StopTime=7200, __Dymola_Algorithm="Dassl"));
    end Coolingstation_4Circuit_sum;

    model Coolingstation_1Circuit_win "冬季只含一个coolingstation的模型"
      //component
      Component.Chiller.SingleChiller_sum singleChiller(
        m1_flow_nominal=296,
        m2_flow_nominal=296,
        chidp1_nominal=45000,
        chidp2_nominal=80000,
        valdp1_nominal(displayUnit="Pa") = 10,
        valdp2_nominal(displayUnit="Pa") = 10,
        hexdp1_nominal=45000,
        hexdp2_nominal=80000,
        Q_flow_nominal=5000000,
        T_a1_nominal=291.15,
        T_a2_nominal=305.15,
        hexm1_flow_nominal=296,
        hexm2_flow_nominal=296) annotation (Placement(transformation(extent={{-96,46},{-8,120}})));

      Buildings.Fluid.Sources.Boundary_pT bou(
        redeclare package Medium = Buildings.Media.Water,
        p=100000,
        T=297.15,
        nPorts=3)
        annotation (Placement(transformation(extent={{150,72},{130,92}})));
      Buildings.Fluid.MixingVolumes.MixingVolume
                                          vol1(redeclare package Medium =
            Buildings.Media.Water,
        m_flow_nominal=296,
        V=0.1,                     nPorts=1)
        annotation (Placement(transformation(extent={{30,-146},{10,-166}})));
      Component.User.User_4pipe_Tref user(m_flow_nominal=296, dp_nominal=205000)
        annotation (Placement(transformation(extent={{58,-80},{118,-16}})));
      Modelica.Blocks.Sources.RealExpression realExpression(y=300 + 273.15)
        annotation (Placement(transformation(extent={{26,-70},{46,-50}})));
      Modelica.Units.SI.Power Power_total=singleChiller.Power*4;
      Modelica.Blocks.Sources.RealExpression realExpression10(y=Twb + Act)
        annotation (Placement(transformation(extent={{-234,56},{-214,76}})));
      Modelica.Blocks.Interfaces.RealInput x "free_cooling/total_capacity"
        annotation (Placement(transformation(extent={{-214,-20},{-174,20}}),
                                                                           iconTransformation(extent={{-300,4},{-260,44}})));
      Modelica.Blocks.Interfaces.RealInput pump_Spd "coolingpumpspeed" annotation (Placement(transformation(extent={{-214,-60},{-174,-20}}),
            iconTransformation(extent={{-300,-36},{-260,4}})));
      Modelica.Blocks.Interfaces.RealInput pump2_Spd "chilledpumpspeed" annotation (Placement(transformation(extent={{-214,-98},{-174,-58}}),
            iconTransformation(extent={{-300,-74},{-260,-34}})));
      Modelica.Blocks.Interfaces.RealInput fan_rpm "coolingTowerFanSpeed" annotation (Placement(transformation(extent={{-214,-140},{-174,-100}}),
            iconTransformation(extent={{-300,-116},{-260,-76}})));
      Modelica.Blocks.Interfaces.RealInput controlValveOpening
        annotation (Placement(transformation(extent={{-214,-180},{-174,-140}}), iconTransformation(extent={{-300,-156},{-260,-116}})));
      Modelica.Blocks.Interfaces.RealInput Tchws_set "冷冻水供水温度设定值"
        annotation (Placement(transformation(extent={{-214,104},{-174,144}}), iconTransformation(extent={{-298,170},{-258,210}})));
      Modelica.Blocks.Interfaces.RealOutput Tcws_set "冷却水供水温度设定值"
        annotation (Placement(transformation(extent={{-214,68},{-174,108}}),  iconTransformation(extent={{-298,134},{-258,174}})));
      Modelica.Blocks.Interfaces.RealInput Twb "室外湿球温度" annotation (Placement(transformation(extent={{-216,18},{-176,58}}),
            iconTransformation(extent={{-300,84},{-260,124}})));
      Modelica.Blocks.Interfaces.RealInput Act "冷却塔出水逼近温度设定值"
        annotation (Placement(transformation(extent={{-214,-222},{-174,-182}}),
        iconTransformation(extent={{-300,-198},{-260,-158}})));
      Modelica.Blocks.Interfaces.RealInput Ap "板换热交换逼近温度"
        annotation (Placement(transformation(extent={{-214,-202},{-174,-162}}),
        iconTransformation(extent={{-300,-240},{-260,-200}})));
      Modelica.Blocks.Sources.RealExpression realExpression1(y=user.pip.dp) annotation (Placement(transformation(extent={{168,64},{188,84}})));
      Modelica.Blocks.Sources.RealExpression realExpression2(y=singleChiller.senTem1.T)
        annotation (Placement(transformation(extent={{168,42},{188,62}})));
      Modelica.Blocks.Sources.RealExpression realExpression3(y=singleChiller.senTem3.T)
        annotation (Placement(transformation(extent={{168,20},{188,40}})));
      Modelica.Blocks.Sources.RealExpression realExpression4(y=singleChiller.chiller.senTem1.T)
        annotation (Placement(transformation(extent={{168,-2},{188,18}})));
      Modelica.Blocks.Sources.RealExpression realExpression5(y=singleChiller.senTem.T)
        annotation (Placement(transformation(extent={{166,-24},{186,-4}})));
      Modelica.Blocks.Sources.RealExpression realExpression6(y=singleChiller.senTem2.T)
        annotation (Placement(transformation(extent={{168,-46},{188,-26}})));
      Modelica.Blocks.Sources.RealExpression realExpression7(y=singleChiller.senTem2.T)
        annotation (Placement(transformation(extent={{168,-68},{188,-48}})));
      Modelica.Blocks.Sources.RealExpression realExpression8(y=singleChiller.senTem2.T)
        annotation (Placement(transformation(extent={{168,-90},{188,-70}})));
      Modelica.Blocks.Sources.RealExpression realExpression9(y=singleChiller.senTem4.T)
        annotation (Placement(transformation(extent={{170,-112},{190,-92}})));
      Modelica.Blocks.Sources.RealExpression realExpression11(y=Power_total)
        annotation (Placement(transformation(extent={{170,-132},{190,-112}})));
      Modelica.Blocks.Interfaces.RealOutput DP_user "末端压差" annotation (Placement(transformation(extent={{226,64},{246,84}})));
      Modelica.Blocks.Interfaces.RealOutput Tchws "冷冻水供水温度" annotation (Placement(transformation(extent={{226,42},{246,62}})));
      Modelica.Blocks.Interfaces.RealOutput Tchwr "冷冻水供水温度" annotation (Placement(transformation(extent={{226,20},{246,40}})));
      Modelica.Blocks.Interfaces.RealOutput Tchwp "冷冻水经过板换后出水温度"
        annotation (Placement(transformation(extent={{226,-2},{246,18}})));
      Modelica.Blocks.Interfaces.RealOutput Tcws "冷却水供水温度" annotation (Placement(transformation(extent={{226,-24},{246,-4}})));
      Modelica.Blocks.Interfaces.RealOutput Tcwr "冷却水回水温度" annotation (Placement(transformation(extent={{226,-46},{246,-26}})));
      Modelica.Blocks.Interfaces.RealOutput Mchw "冷冻水质量流量" annotation (Placement(transformation(extent={{226,-68},{246,-48}})));
      Modelica.Blocks.Interfaces.RealOutput Mcw "冷却水质量流量" annotation (Placement(transformation(extent={{226,-90},{246,-70}})));
      Modelica.Blocks.Interfaces.RealOutput T_ct "冷却塔出口温度"
                                                                        annotation (Placement(transformation(extent={{228,-112},{248,-92}})));
      Modelica.Blocks.Interfaces.RealOutput Power   annotation (Placement(transformation(extent={{228,-132},{248,-112}})));
      Modelica.Blocks.Sources.BooleanExpression booleanExpression(y=true) annotation (Placement(transformation(extent={{-106,30},{-86,50}})));
      Modelica.Blocks.Sources.RealExpression realExpression12(y=singleChiller.senTem2.T - singleChiller.senTem.T)
        annotation (Placement(transformation(extent={{170,-152},{190,-132}})));
      Modelica.Blocks.Interfaces.RealOutput delta_Tcws "deltaC" annotation (Placement(transformation(extent={{228,-152},{248,-132}})));
    equation

      //connector

      connect(singleChiller.port_b, vol1.ports[1])
        annotation (Line(points={{-7.51111,68.2},{20,68.2},{20,-146}},              color={0,127,255}));
      connect(singleChiller.port_a, bou.ports[2])
        annotation (Line(points={{-8,110.38},{122,110.38},{122,66},{130,66},{130,82}},   color={0,127,255}));
      connect(vol1.ports[1], user.port_a)
        annotation (Line(points={{20,-146},{20,-8},{58.6,-8},{58.6,-48.64}},                                color={0,127,255}));
      connect(user.port_b, bou.ports[3]) annotation (Line(points={{118.6,-48.64},{130,-48.64},{130,79.3333}},color={0,127,255}));
      connect(realExpression10.y,Tcws_set)  annotation (Line(points={{-213,66},{-204,66},{-204,88},{-194,88}},
                                                                                             color={0,0,127}));
      connect(realExpression1.y,DP_user)  annotation (Line(points={{189,74},{236,74}}, color={0,0,127}));
      connect(realExpression2.y,Tchws)  annotation (Line(points={{189,52},{236,52}}, color={0,0,127}));
      connect(realExpression3.y,Tchwr)  annotation (Line(points={{189,30},{236,30}}, color={0,0,127}));
      connect(realExpression4.y,Tchwp)  annotation (Line(points={{189,8},{236,8}}, color={0,0,127}));
      connect(realExpression5.y,Tcws)  annotation (Line(points={{187,-14},{236,-14}}, color={0,0,127}));
      connect(realExpression6.y,Tcwr)  annotation (Line(points={{189,-36},{236,-36}}, color={0,0,127}));
      connect(realExpression7.y,Mchw)  annotation (Line(points={{189,-58},{236,-58}}, color={0,0,127}));
      connect(realExpression8.y,Mcw)  annotation (Line(points={{189,-80},{236,-80}}, color={0,0,127}));
      connect(realExpression9.y,T_ct)  annotation (Line(points={{191,-102},{238,-102}}, color={0,0,127}));
      connect(realExpression11.y,Power)  annotation (Line(points={{191,-122},{238,-122}}, color={0,0,127}));

      //connector
      connect(Twb, singleChiller.Twb) annotation (Line(points={{-196,38},{-112,38},{-112,83},{-96,83}},  color={0,0,127}));
      connect(pump_Spd, singleChiller.coolingWaterPump_Spd)
        annotation (Line(points={{-194,-40},{-166,-40},{-166,54},{-110,54},{-110,63.02},{-96,63.02}},
                                                                                 color={0,0,127}));
      connect(pump2_Spd, singleChiller.chilledWaterPump_Spd)
        annotation (Line(points={{-194,-78},{-162,-78},{-162,56.36},{-96,56.36}},color={0,0,127}));
      connect(singleChiller.fan_Spd, fan_rpm) annotation (Line(points={{-96,90.4},{-116,90.4},{-116,-120},{-194,-120}},
                                                                                                                     color={0,0,127}));
      connect(controlValveOpening, singleChiller.controlValve_opening)
        annotation (Line(points={{-194,-160},{-194,-60},{-96,-60},{-96,75.6}}, color={0,0,127}));
      connect(Tchws_set, singleChiller.Tset) annotation (Line(points={{-194,124},{-133,124},{-133,97.06},{-96,97.06}},color={0,0,127}));
      connect(booleanExpression.y, singleChiller.u) annotation (Line(points={{-85,40},{-82,40},{-82,34},{-84,34},{-84,28},{-108,28},{-108,69.68},{
              -96,69.68}}, color={255,0,255}));
      //singlechiller1
      //singlechiller2
      //singlchiller3

      connect(realExpression12.y, delta_Tcws) annotation (Line(points={{191,-142},{238,-142}}, color={0,0,127}));
      connect(realExpression.y, user.Tref) annotation (Line(points={{47,-60},{58.3,-60.48}}, color={0,0,127}));
      annotation (
        Icon(coordinateSystem(preserveAspectRatio=false, extent={{-200,-160},{160,100}})),
        Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-200,-160},{160,100}})),
        experiment(
          StopTime=7200,
          Tolerance=1e-05,
          __Dymola_Algorithm="Dassl"),
        Icon(coordinateSystem(preserveAspectRatio=false, extent={{-200,-100},{200,100}})),
        Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-200,-100},{200,100}})),
        experiment(StopTime=7200, __Dymola_Algorithm="Dassl"));
    end Coolingstation_1Circuit_win;

    model Coolingstation_4Circuit_win "完整的制冷系统模型 with new updated feature"
      //component
      Component.Chiller.SingleChiller_win singleChiller(
        m1_flow_nominal=296,
        m2_flow_nominal=296,
        chidp1_nominal=45000,
        chidp2_nominal=80000,
        valdp1_nominal(displayUnit="Pa") = 10,
        valdp2_nominal(displayUnit="Pa") = 10,
        hexdp1_nominal=45000,
        hexdp2_nominal=80000,
        Q_flow_nominal=5000000,
        T_a1_nominal=291.15,
        T_a2_nominal=305.15,
        hexm1_flow_nominal=296,
        hexm2_flow_nominal=296) annotation (Placement(transformation(extent={{-64,24},{2,64}})));

      Buildings.Fluid.Sources.Boundary_pT bou(
        redeclare package Medium = Buildings.Media.Water,
        p=100000,
        T=297.15,
        nPorts=7)
        annotation (Placement(transformation(extent={{150,72},{130,92}})));
      Buildings.Fluid.MixingVolumes.MixingVolume
                                          vol1(redeclare package Medium =
            Buildings.Media.Water,
        m_flow_nominal=296,
        V=0.1,                     nPorts=5)
        annotation (Placement(transformation(extent={{20,-122},{0,-142}})));
      Component.User.User_1pipe_Tref user(m_flow_nominal=296, dp_nominal=305000)
        annotation (Placement(transformation(extent={{66,-78},{126,-14}})));
      Modelica.Blocks.Sources.RealExpression realExpression(y=220 + 273.15)
        annotation (Placement(transformation(extent={{38,-70},{58,-50}})));
      Modelica.Units.SI.Power Power_total=singleChiller.Power*4;
      Modelica.Blocks.Sources.RealExpression realExpression10(y=Twb + Act)
        annotation (Placement(transformation(extent={{-234,56},{-214,76}})));
      Modelica.Blocks.Interfaces.RealInput x "free_cooling/total_capacity"
        annotation (Placement(transformation(extent={{-214,-20},{-174,20}}),
                                                                           iconTransformation(extent={{-300,4},{-260,44}})));
      Modelica.Blocks.Interfaces.RealInput pump_Spd "coolingpumpspeed" annotation (Placement(transformation(extent={{-214,-60},{-174,-20}}),
            iconTransformation(extent={{-300,-36},{-260,4}})));
      Modelica.Blocks.Interfaces.RealInput pump2_Spd "chilledpumpspeed" annotation (Placement(transformation(extent={{-214,-98},{-174,-58}}),
            iconTransformation(extent={{-300,-74},{-260,-34}})));
      Modelica.Blocks.Interfaces.RealInput fan_rpm "coolingTowerFanSpeed" annotation (Placement(transformation(extent={{-214,-140},{-174,-100}}),
            iconTransformation(extent={{-300,-116},{-260,-76}})));
      Modelica.Blocks.Interfaces.RealInput controlValveOpening
        annotation (Placement(transformation(extent={{-214,-180},{-174,-140}}), iconTransformation(extent={{-300,-156},{-260,-116}})));
      Modelica.Blocks.Interfaces.RealInput Tchws_set "冷冻水供水温度设定值"
        annotation (Placement(transformation(extent={{-214,104},{-174,144}}), iconTransformation(extent={{-298,170},{-258,210}})));
      Modelica.Blocks.Interfaces.RealOutput Tcws_set "冷却水供水温度设定值"
        annotation (Placement(transformation(extent={{-214,68},{-174,108}}),  iconTransformation(extent={{-298,134},{-258,174}})));
      Modelica.Blocks.Interfaces.RealInput Twb "室外湿球温度" annotation (Placement(transformation(extent={{-216,18},{-176,58}}),
            iconTransformation(extent={{-300,84},{-260,124}})));
      Modelica.Blocks.Interfaces.RealInput Act "冷却塔出水逼近温度设定值"
        annotation (Placement(transformation(extent={{-214,-222},{-174,-182}}),
        iconTransformation(extent={{-300,-198},{-260,-158}})));
      Modelica.Blocks.Interfaces.RealInput Ap "板换热交换逼近温度"
        annotation (Placement(transformation(extent={{-214,-202},{-174,-162}}),
        iconTransformation(extent={{-300,-240},{-260,-200}})));
      Modelica.Blocks.Sources.RealExpression realExpression1(y=user.pip.dp) annotation (Placement(transformation(extent={{168,64},{188,84}})));
      Modelica.Blocks.Sources.RealExpression realExpression2(y=singleChiller.senTem1.T)
        annotation (Placement(transformation(extent={{168,42},{188,62}})));
      Modelica.Blocks.Sources.RealExpression realExpression3(y=singleChiller.senTem3.T)
        annotation (Placement(transformation(extent={{168,20},{188,40}})));
      Modelica.Blocks.Sources.RealExpression realExpression4(y=singleChiller.chiller.senTem1.T)
        annotation (Placement(transformation(extent={{168,-2},{188,18}})));
      Modelica.Blocks.Sources.RealExpression realExpression5(y=singleChiller.senTem.T)
        annotation (Placement(transformation(extent={{168,-24},{188,-4}})));
      Modelica.Blocks.Sources.RealExpression realExpression6(y=singleChiller.senTem2.T)
        annotation (Placement(transformation(extent={{168,-46},{188,-26}})));
      Modelica.Blocks.Sources.RealExpression realExpression7(y=singleChiller.senTem2.T)
        annotation (Placement(transformation(extent={{168,-68},{188,-48}})));
      Modelica.Blocks.Sources.RealExpression realExpression8(y=singleChiller.senTem2.T)
        annotation (Placement(transformation(extent={{168,-90},{188,-70}})));
      Modelica.Blocks.Sources.RealExpression realExpression9(y=singleChiller.senTem4.T)
        annotation (Placement(transformation(extent={{170,-112},{190,-92}})));
      Modelica.Blocks.Sources.RealExpression realExpression11(y=Power_total)
        annotation (Placement(transformation(extent={{170,-132},{190,-112}})));
      Modelica.Blocks.Interfaces.RealOutput DP_user "末端压差" annotation (Placement(transformation(extent={{226,64},{246,84}})));
      Modelica.Blocks.Interfaces.RealOutput Tchws "冷冻水供水温度" annotation (Placement(transformation(extent={{226,42},{246,62}})));
      Modelica.Blocks.Interfaces.RealOutput Tchwr "冷冻水供水温度" annotation (Placement(transformation(extent={{226,20},{246,40}})));
      Modelica.Blocks.Interfaces.RealOutput Tchwp "冷冻水经过板换后出水温度"
        annotation (Placement(transformation(extent={{226,-2},{246,18}})));
      Modelica.Blocks.Interfaces.RealOutput Tcws "冷却水供水温度" annotation (Placement(transformation(extent={{226,-24},{246,-4}})));
      Modelica.Blocks.Interfaces.RealOutput Tcwr "冷却水回水温度" annotation (Placement(transformation(extent={{226,-46},{246,-26}})));
      Modelica.Blocks.Interfaces.RealOutput Mchw "冷冻水质量流量" annotation (Placement(transformation(extent={{226,-68},{246,-48}})));
      Modelica.Blocks.Interfaces.RealOutput Mcw "冷却水质量流量" annotation (Placement(transformation(extent={{226,-90},{246,-70}})));
      Modelica.Blocks.Interfaces.RealOutput T_ct "冷却塔出口温度"
                                                                        annotation (Placement(transformation(extent={{228,-112},{248,-92}})));
      Modelica.Blocks.Interfaces.RealOutput Power   annotation (Placement(transformation(extent={{228,-132},{248,-112}})));
      Modelica.Blocks.Sources.BooleanExpression booleanExpression(y=true) annotation (Placement(transformation(extent={{-106,30},{-86,50}})));
      Modelica.Blocks.Sources.RealExpression realExpression12(y=singleChiller.senTem2.T - singleChiller.senTem.T)
        annotation (Placement(transformation(extent={{170,-152},{190,-132}})));
      Modelica.Blocks.Interfaces.RealOutput delta_Tcws "deltaC" annotation (Placement(transformation(extent={{228,-152},{248,-132}})));
      Component.Chiller.SingleChiller_sum singleChiller1(
        m1_flow_nominal=296,
        m2_flow_nominal=296,
        chidp1_nominal=45000,
        chidp2_nominal=80000,
        valdp1_nominal(displayUnit="Pa") = 10,
        valdp2_nominal(displayUnit="Pa") = 10,
        hexdp1_nominal=45000,
        hexdp2_nominal=80000,
        Q_flow_nominal=5000000,
        T_a1_nominal=291.15,
        T_a2_nominal=305.15,
        hexm1_flow_nominal=296,
        hexm2_flow_nominal=296) annotation (Placement(transformation(extent={{-88,-30},{-28,14}})));
      Component.Chiller.SingleChiller_sum singleChiller2(
        m1_flow_nominal=296,
        m2_flow_nominal=296,
        chidp1_nominal=45000,
        chidp2_nominal=80000,
        valdp1_nominal(displayUnit="Pa") = 10,
        valdp2_nominal(displayUnit="Pa") = 10,
        hexdp1_nominal=45000,
        hexdp2_nominal=80000,
        Q_flow_nominal=5000000,
        T_a1_nominal=291.15,
        T_a2_nominal=305.15,
        hexm1_flow_nominal=296,
        hexm2_flow_nominal=296) annotation (Placement(transformation(extent={{-90,-100},{-30,-50}})));
      Component.Chiller.SingleChiller_sum singleChiller3(
        m1_flow_nominal=296,
        m2_flow_nominal=296,
        chidp1_nominal=45000,
        chidp2_nominal=80000,
        valdp1_nominal(displayUnit="Pa") = 10,
        valdp2_nominal(displayUnit="Pa") = 10,
        hexdp1_nominal=45000,
        hexdp2_nominal=80000,
        Q_flow_nominal=5000000,
        T_a1_nominal=291.15,
        T_a2_nominal=305.15,
        hexm1_flow_nominal=296,
        hexm2_flow_nominal=296) annotation (Placement(transformation(extent={{-92,-168},{-30,-116}})));
      Component.StorageTankWithPump2 storageTankWithPump2_1
        annotation (Placement(transformation(extent={{-42,-48},{42,48}},
            rotation=-90,
            origin={124,-238})));
      Modelica.Blocks.Sources.Step step9(
        height=-1,
        offset=1,
        startTime=3600)
        annotation (Placement(transformation(extent={{-7,-7},{7,7}},
            rotation=-90,
            origin={133,-139})));
      Modelica.Blocks.Sources.Step step7(
        height=1,
        offset=0,
        startTime=3600)
        annotation (Placement(transformation(extent={{-6,-6},{6,6}},
            rotation=-90,
            origin={100,-164})));
      Modelica.Blocks.Sources.Step step8(
        height=-1,
        offset=1,
        startTime=3600)
        annotation (Placement(transformation(extent={{-7,-7},{7,7}},
            rotation=-90,
            origin={69,-165})));
    equation

      //connector

      connect(singleChiller.port_b, vol1.ports[1])
        annotation (Line(points={{2.36667,36},{10,36},{10,-108},{12,-108},{12,-122},{13.2,-122}},
                                                                                    color={0,127,255}));
      connect(singleChiller.port_a, bou.ports[2])
        annotation (Line(points={{2,58.8},{130,58.8},{130,84.2857}},                     color={0,127,255}));
      connect(vol1.ports[1], user.port_a)
        annotation (Line(points={{13.2,-122},{12,-122},{12,-108},{10,-108},{10,-46.64},{66.6,-46.64}},      color={0,127,255}));
      connect(user.port_b, bou.ports[3]) annotation (Line(points={{126.6,-46.64},{134,-46.64},{134,66},{130,66},{130,83.1429}},
                                                                                                             color={0,127,255}));
      connect(realExpression.y, user.Tref) annotation (Line(points={{59,-60},{58,-60},{58,-84},{66.3,-84},{66.3,-58.48}},
                                                                                                                color={0,0,127}));
      connect(realExpression10.y,Tcws_set)  annotation (Line(points={{-213,66},{-204,66},{-204,88},{-194,88}},
                                                                                             color={0,0,127}));
      connect(realExpression1.y,DP_user)  annotation (Line(points={{189,74},{236,74}}, color={0,0,127}));
      connect(realExpression2.y,Tchws)  annotation (Line(points={{189,52},{236,52}}, color={0,0,127}));
      connect(realExpression3.y,Tchwr)  annotation (Line(points={{189,30},{236,30}}, color={0,0,127}));
      connect(realExpression4.y,Tchwp)  annotation (Line(points={{189,8},{236,8}}, color={0,0,127}));
      connect(realExpression5.y,Tcws)  annotation (Line(points={{189,-14},{236,-14}}, color={0,0,127}));
      connect(realExpression6.y,Tcwr)  annotation (Line(points={{189,-36},{236,-36}}, color={0,0,127}));
      connect(realExpression7.y,Mchw)  annotation (Line(points={{189,-58},{236,-58}}, color={0,0,127}));
      connect(realExpression8.y,Mcw)  annotation (Line(points={{189,-80},{236,-80}}, color={0,0,127}));
      connect(realExpression9.y,T_ct)  annotation (Line(points={{191,-102},{238,-102}}, color={0,0,127}));
      connect(realExpression11.y,Power)  annotation (Line(points={{191,-122},{238,-122}}, color={0,0,127}));

      //connector
      connect(Twb, singleChiller.Twb) annotation (Line(points={{-196,38},{-136,38},{-136,44},{-64,44}},  color={0,0,127}));
      connect(pump_Spd, singleChiller.coolingWaterPump_Spd)
        annotation (Line(points={{-194,-40},{-134,-40},{-134,33.2},{-64,33.2}},  color={0,0,127}));
      connect(pump2_Spd, singleChiller.chilledWaterPump_Spd)
        annotation (Line(points={{-194,-78},{-134,-78},{-134,29.6},{-64,29.6}},  color={0,0,127}));
      connect(singleChiller.fan_Spd, fan_rpm) annotation (Line(points={{-64,48},{-132,48},{-132,-120},{-194,-120}},  color={0,0,127}));
      connect(controlValveOpening, singleChiller.controlValve_opening)
        annotation (Line(points={{-194,-160},{-194,-60},{-64,-60},{-64,40}},   color={0,0,127}));
      connect(Tchws_set, singleChiller.Tset) annotation (Line(points={{-194,124},{-133,124},{-133,51.6},{-64,51.6}},  color={0,0,127}));
      connect(booleanExpression.y, singleChiller.u) annotation (Line(points={{-85,40},{-70,40},{-70,36.8},{-64,36.8}},
                                                                                                     color={255,0,255}));
      //singlechiller1
      connect(Twb, singleChiller1.Twb);
      connect(pump_Spd, singleChiller1.coolingWaterPump_Spd);
      connect(pump2_Spd, singleChiller1.chilledWaterPump_Spd);
      connect(singleChiller1.fan_Spd, fan_rpm);
      connect(controlValveOpening, singleChiller1.controlValve_opening);
      connect(Tchws_set, singleChiller1.Tset);
      connect(booleanExpression.y, singleChiller1.u);
      //singlechiller2
      connect(Twb, singleChiller2.Twb);
      connect(pump_Spd, singleChiller2.coolingWaterPump_Spd);
      connect(pump2_Spd, singleChiller2.chilledWaterPump_Spd);
      connect(singleChiller2.fan_Spd, fan_rpm);
      connect(controlValveOpening, singleChiller2.controlValve_opening);
      connect(Tchws_set, singleChiller2.Tset);
      connect(booleanExpression.y, singleChiller2.u);
      //singlchiller3
      connect(Twb, singleChiller3.Twb);
      connect(pump_Spd, singleChiller3.coolingWaterPump_Spd);
      connect(pump2_Spd, singleChiller3.chilledWaterPump_Spd);
      connect(singleChiller3.fan_Spd, fan_rpm);
      connect(controlValveOpening, singleChiller3.controlValve_opening);
      connect(Tchws_set, singleChiller3.Tset);
      connect(booleanExpression.y, singleChiller3.u);

      connect(realExpression12.y, delta_Tcws) annotation (Line(points={{191,-142},{238,-142}}, color={0,0,127}));
      connect(singleChiller1.port_a, bou.ports[4])
        annotation (Line(points={{-28,8.28},{134,8.28},{134,66},{130,66},{130,82}},      color={0,127,255}));
      connect(singleChiller2.port_a, bou.ports[5])
        annotation (Line(points={{-30,-56.5},{8,-56.5},{8,8},{134,8},{134,66},{130,66},{130,80.8571}},
                                                                                                  color={0,127,255}));
      connect(singleChiller3.port_a, bou.ports[6])
        annotation (Line(points={{-30,-122.76},{-6,-122.76},{-6,-56},{8,-56},{8,8},{134,8},{134,66},{130,66},{130,79.7143}}, color={0,127,255}));
      connect(singleChiller1.port_b, vol1.ports[2])
        annotation (Line(points={{-27.6667,-16.8},{10,-16.8},{10,-114},{12,-114},{12,-118},{11.6,-118},{11.6,-122}},
                                                                                                                 color={0,127,255}));
      connect(singleChiller2.port_b, vol1.ports[3])
        annotation (Line(points={{-29.6667,-85},{10,-85},{10,-114},{12,-114},{12,-118},{10,-118},{10,-122}},
                                                                                                           color={0,127,255}));
      connect(singleChiller3.port_b, vol1.ports[4])
        annotation (Line(points={{-29.6556,-152.4},{26,-152.4},{26,-112},{12,-112},{12,-118},{8.4,-118},{8.4,-122}},
                                                                                                                 color={0,127,255}));
      connect(step7.y,storageTankWithPump2_1. Val9)
        annotation (Line(points={{100,-170.6},{100,-174},{126,-174},{126,-168},{154,-168},{154,-172},{169.12,-172},{169.12,-190.96}},
                                                                                      color={0,0,127}));
      connect(step8.y,storageTankWithPump2_1. Val10)
        annotation (Line(points={{69,-172.7},{88,-172.7},{88,-152},{158.56,-152},{158.56,-190.96}},
                                                                                                  color={0,0,127}));
      connect(storageTankWithPump2_1.StoragePump_POS, step9.y)
        annotation (Line(points={{148,-190.96},{111,-190.96},{111,-146.7},{133,-146.7}}, color={0,0,127}));
      connect(storageTankWithPump2_1.port_a, vol1.ports[5])
        annotation (Line(points={{124,-196},{124,-186},{26,-186},{26,-112},{12,-112},{12,-118},{6.8,-118},{6.8,-122}}, color={0,127,255}));
      connect(storageTankWithPump2_1.port_b, bou.ports[7])
        annotation (Line(points={{158.56,-217},{158.56,-66},{130,-66},{130,78.5714}}, color={0,127,255}));
      annotation (
        Icon(coordinateSystem(preserveAspectRatio=false, extent={{-200,-160},{160,100}})),
        Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-200,-160},{160,100}})),
        experiment(
          StopTime=7200,
          Tolerance=1e-05,
          __Dymola_Algorithm="Dassl"),
        Icon(coordinateSystem(preserveAspectRatio=false, extent={{-200,-100},{200,100}})),
        Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-200,-100},{200,100}})),
        experiment(StopTime=7200, __Dymola_Algorithm="Dassl"));
    end Coolingstation_4Circuit_win;

    package Load
      model Coolingstation3_Load "load as an input/failed case"
        //component
        Component.Chiller.SingleChiller2 singleChiller(
          m1_flow_nominal=296,
          m2_flow_nominal=296,
          chidp2_nominal=20000,
          valdp1_nominal(displayUnit="Pa") = 10,
          valdp2_nominal(displayUnit="Pa") = 10,
          hexdp2_nominal=20000,
          Q_flow_nominal=5000000,
          T_a1_nominal=291.15,
          T_a2_nominal=305.15,
          hexm1_flow_nominal=296,
          hexm2_flow_nominal=296) annotation (Placement(transformation(extent={{-130,28},{-74,66}})));

        Buildings.Fluid.Sources.Boundary_pT bou(
          redeclare package Medium = Buildings.Media.Water,
          p=100000,
          nPorts=3)
          annotation (Placement(transformation(extent={{150,72},{130,92}})));
        Buildings.Fluid.MixingVolumes.MixingVolume
                                            vol1(redeclare package Medium =
              Buildings.Media.Water,
          m_flow_nominal=296,
          V=0.1,                     nPorts=1)
          annotation (Placement(transformation(extent={{-86,-98},{-106,-118}})));
        Component.User.User_1pipe_Load user(m_flow_nominal=296, dp_nominal=360000)
          annotation (Placement(transformation(extent={{18,-80},{78,-16}})));
        Modelica.Blocks.Sources.Step step(
          height=1,
          offset=18,
          startTime=3600)
          annotation (Placement(transformation(extent={{-216,98},{-196,118}})));
        Modelica.Blocks.Sources.Step step1(
          height=0,
          offset=1,
          startTime=3600)
          annotation (Placement(transformation(extent={{-216,68},{-196,88}})));
        Modelica.Blocks.Sources.Step step2(
          height=0,
          offset=1,
          startTime=3600)
          annotation (Placement(transformation(extent={{-218,36},{-198,56}})));
        Modelica.Blocks.Sources.Step step3(
          height=0,
          offset=1,
          startTime=3600)
          annotation (Placement(transformation(extent={{-256,26},{-236,46}})));
        Modelica.Blocks.Sources.BooleanExpression booleanExpression(y=true)
          annotation (Placement(transformation(extent={{-218,-12},{-198,8}})));
        Modelica.Blocks.Sources.RealExpression realExpression(y=5000)
          annotation (Placement(transformation(extent={{-24,-38},{-4,-18}})));
        Modelica.Units.SI.Power Power_total=singleChiller.Power*4;
        Modelica.Blocks.Sources.RealExpression pump2_SPD(y=50) "HZ" annotation (Placement(transformation(extent={{-218,-28},{-198,-8}})));
        Modelica.Blocks.Sources.RealExpression pump1_SPD(y=50) "Hz" annotation (Placement(transformation(extent={{-218,2},{-198,22}})));
      equation

        //connector
        connect(step.y, singleChiller.Tset) annotation (Line(points={{-195,108},{-136,108},{-136,54.22},{-130,54.22}},            color={0,0,127}));
        connect(step1.y, singleChiller.fan_Spd) annotation (Line(points={{-195,78},{-138,78},{-138,50.8},{-130,50.8}}, color={0,0,127}));
        connect(singleChiller.Twb, step2.y) annotation (Line(points={{-130,47},{-130,46},{-197,46}},           color={0,0,127}));
        connect(singleChiller.controlValve_opening, step3.y)
          annotation (Line(points={{-130,43.2},{-140,43.2},{-140,60},{-192,60},{-192,62},{-228,62},{-228,36},{-235,36}},
                                                                                 color={0,0,127}));
        connect(booleanExpression.y, singleChiller.u) annotation (Line(points={{-197,-2},{-160,-2},{-160,40.16},{-130,40.16}}, color={255,0,255}));

        connect(pump2_SPD.y, singleChiller.chilledWaterPump_Spd)
          annotation (Line(points={{-197,-18},{-138,-18},{-138,33.32},{-130,33.32}}, color={0,0,127}));
        connect(pump1_SPD.y, singleChiller.coolingWaterPump_Spd)
          annotation (Line(points={{-197,12},{-140,12},{-140,36.74},{-130,36.74}}, color={0,0,127}));
        connect(singleChiller.port_b, vol1.ports[1])
          annotation (Line(points={{-73.6889,39.4},{-73.6889,-92},{-94,-92},{-96,-92},{-96,-98}}, color={0,127,255}));
        connect(singleChiller.port_a, bou.ports[2])
          annotation (Line(points={{-73.6889,61.06},{134,61.06},{134,60},{130,60},{130,82}}, color={0,127,255}));
        connect(vol1.ports[1], user.port_a)
          annotation (Line(points={{-96,-98},{-96,-92},{-72,-92},{-72,-12},{8,-12},{8,-48},{18,-48}}, color={0,127,255}));
        connect(user.port_b, bou.ports[3]) annotation (Line(points={{78,-47.36},{130,-47.36},{130,79.3333}}, color={0,127,255}));
        connect(realExpression.y, user.Load) annotation (Line(points={{-3,-28},{6,-28},{6,-37.44},{17.7,-37.44}}, color={0,0,127}));
        annotation (
          Icon(coordinateSystem(preserveAspectRatio=false, extent={{-200,-160},{200,100}})),
          Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-200,-160},{200,100}})),
          experiment(
            StopTime=7200,
            Tolerance=1e-05,
            __Dymola_Algorithm="Dassl"),
          Icon(coordinateSystem(preserveAspectRatio=false, extent={{-200,-100},{200,100}})),
          Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-200,-100},{200,100}})),
          experiment(StopTime=7200, __Dymola_Algorithm="Dassl"));
      end Coolingstation3_Load;
    end Load;
  end Base;
end System;
