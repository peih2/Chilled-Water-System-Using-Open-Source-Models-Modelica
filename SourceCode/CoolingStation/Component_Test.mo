within CoolingStation;
package Component_Test "组件模型测试"
  model Test_Chiller
    Buildings.Fluid.Chillers.ElectricEIR chi(
      redeclare package Medium1 = Buildings.Media.Water,
      redeclare package Medium2 = Buildings.Media.Water,
      m1_flow_nominal=294.4,
      m2_flow_nominal=266.4,
      dp1_nominal(displayUnit="kPa") = 60000,
      dp2_nominal(displayUnit="kPa") = 60000,
      have_switchover=false,
      per=CoolingStation.Component.Data.Chiller())
      annotation (Placement(transformation(extent={{-18,-30},{46,34}})));
    Buildings.Fluid.Sources.MassFlowSource_T boundary(
      redeclare package Medium = Buildings.Media.Water,
      m_flow=266.4,
      T=297.15,
      nPorts=1)
      annotation (Placement(transformation(extent={{48,-74},{68,-54}})));
    Buildings.Fluid.Sources.MassFlowSource_T boundary1(
      redeclare package Medium = Buildings.Media.Water,
      m_flow=294.4,
      T=305.15,
      nPorts=1)
      annotation (Placement(transformation(extent={{-96,46},{-76,66}})));
    Buildings.Fluid.Sources.Boundary_pT bou(redeclare package Medium =
          Buildings.Media.Water, nPorts=1)
      annotation (Placement(transformation(extent={{-72,-76},{-52,-56}})));
    Buildings.Fluid.Sources.Boundary_pT bou1(redeclare package Medium =
          Buildings.Media.Water, nPorts=1)
      annotation (Placement(transformation(extent={{44,46},{64,66}})));
    Modelica.Blocks.Sources.Step step(
      height=1,
      offset=273.15 + 18,
      startTime=3600)
      annotation (Placement(transformation(extent={{-96,-22},{-76,-2}})));
    Modelica.Blocks.Sources.BooleanExpression booleanExpression(y=true)
      annotation (Placement(transformation(extent={{-96,4},{-76,24}})));
    Buildings.Fluid.Sensors.Temperature senTem(redeclare package Medium =
          Buildings.Media.Water)
      annotation (Placement(transformation(extent={{-44,68},{-24,88}})));
    Buildings.Fluid.Sensors.Temperature senTem1(redeclare package Medium =
          Buildings.Media.Water)
      annotation (Placement(transformation(extent={{20,70},{40,90}})));
    Buildings.Fluid.Sensors.Temperature senTem2(redeclare package Medium =
          Buildings.Media.Water)
      annotation (Placement(transformation(extent={{-54,-48},{-34,-28}})));
    Buildings.Fluid.Sensors.Temperature senTem3(redeclare package Medium =
          Buildings.Media.Water)
      annotation (Placement(transformation(extent={{78,0},{98,20}})));
  equation
    connect(boundary.ports[1], chi.port_a2) annotation (Line(points={{68,-64},
            {72,-64},{72,-17.2},{46,-17.2}}, color={0,127,255}));
    connect(boundary1.ports[1], chi.port_a1) annotation (Line(points={{-76,56},
            {-18,56},{-18,21.2}}, color={0,127,255}));
    connect(bou.ports[1], chi.port_b2) annotation (Line(points={{-52,-66},{
            -18,-66},{-18,-17.2}}, color={0,127,255}));
    connect(bou1.ports[1], chi.port_b1) annotation (Line(points={{64,56},{68,
            56},{68,21.2},{46,21.2}}, color={0,127,255}));
    connect(booleanExpression.y, chi.on) annotation (Line(points={{-75,14},{
            -36,14},{-36,11.6},{-24.4,11.6}}, color={255,0,255}));
    connect(step.y, chi.TSet) annotation (Line(points={{-75,-12},{-38,-12},{
            -38,-7.6},{-24.4,-7.6}}, color={0,0,127}));
    connect(senTem.port, chi.port_a1) annotation (Line(points={{-34,68},{-34,
            56},{-18,56},{-18,21.2}}, color={0,127,255}));
    connect(senTem1.port, chi.port_b1) annotation (Line(points={{30,70},{30,
            38},{58,38},{58,21.2},{46,21.2}}, color={0,127,255}));
    connect(senTem2.port, chi.port_b2) annotation (Line(points={{-44,-48},{
            -44,-50},{-18,-50},{-18,-17.2}}, color={0,127,255}));
    connect(senTem3.port, chi.port_a2) annotation (Line(points={{88,0},{88,
            -17.2},{46,-17.2}}, color={0,127,255}));
    annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
          coordinateSystem(preserveAspectRatio=false)));
  end Test_Chiller;

  model Test_hex
    Buildings.Fluid.Sources.MassFlowSource_T boundary1(
      redeclare package Medium = Buildings.Media.Water,
      m_flow=277,
      T=290.15,
      nPorts=1)
      annotation (Placement(transformation(extent={{-86,36},{-66,56}})));
    Buildings.Fluid.Sensors.Temperature senTem(redeclare package Medium =
          Buildings.Media.Water)
      annotation (Placement(transformation(extent={{-34,58},{-14,78}})));
    Buildings.Fluid.Sensors.Temperature senTem1(redeclare package Medium =
          Buildings.Media.Water)
      annotation (Placement(transformation(extent={{30,60},{50,80}})));
    Buildings.Fluid.Sources.Boundary_pT bou1(redeclare package Medium =
          Buildings.Media.Water, nPorts=1)
      annotation (Placement(transformation(extent={{54,36},{74,56}})));
    Buildings.Fluid.Sensors.Temperature senTem3(redeclare package Medium =
          Buildings.Media.Water)
      annotation (Placement(transformation(extent={{88,-10},{108,10}})));
    Buildings.Fluid.Sources.MassFlowSource_T boundary(
      redeclare package Medium = Buildings.Media.Water,
      m_flow=277,
      T=297.15,
      nPorts=1)
      annotation (Placement(transformation(extent={{58,-84},{78,-64}})));
    Buildings.Fluid.Sources.Boundary_pT bou(redeclare package Medium =
          Buildings.Media.Water, nPorts=2)
      annotation (Placement(transformation(extent={{-62,-86},{-42,-66}})));
    Buildings.Fluid.Sensors.Temperature senTem2(redeclare package Medium =
          Buildings.Media.Water)
      annotation (Placement(transformation(extent={{-44,-58},{-24,-38}})));
    Buildings.Fluid.HeatExchangers.PlateHeatExchangerEffectivenessNTU hex(
      redeclare package Medium1 = Buildings.Media.Water,
      redeclare package Medium2 = Buildings.Media.Water,
      m1_flow_nominal=300,
      m2_flow_nominal=300,
      dp1_nominal(displayUnit="kPa") = 50000,
      dp2_nominal(displayUnit="kPa") = 50000,
      configuration=Buildings.Fluid.Types.HeatExchangerConfiguration.CounterFlow,
      use_Q_flow_nominal=true,
      Q_flow_nominal(displayUnit="kW") = 6682000,
      T_a1_nominal=290.15,
      T_a2_nominal=297.15,
      eps_nominal=1)
      annotation (Placement(transformation(extent={{16,-17},{-16,17}},
          rotation=90,
          origin={6,1})));

  equation
    connect(boundary1.ports[1], hex.port_a1) annotation (Line(points={{-66,46},
            {-4.2,46},{-4.2,17}}, color={0,127,255}));
    connect(senTem.port, hex.port_a1) annotation (Line(points={{-24,58},{-24,
            46},{-4.2,46},{-4.2,17}}, color={0,127,255}));
    connect(hex.port_b1, bou.ports[1]) annotation (Line(points={{-4.2,-15},{-4.2,-74},{-42,-74}},
                                  color={0,127,255}));
    connect(senTem2.port, bou.ports[2]) annotation (Line(points={{-34,-58},{-34,-78},{-42,-78}},
                                 color={0,127,255}));
    connect(boundary.ports[1], hex.port_a2) annotation (Line(points={{78,-74},
            {82,-74},{82,-20},{16.2,-20},{16.2,-15}}, color={0,127,255}));
    connect(senTem3.port, hex.port_a2) annotation (Line(points={{98,-10},{98,
            -20},{16.2,-20},{16.2,-15}}, color={0,127,255}));
    connect(senTem1.port, hex.port_b2) annotation (Line(points={{40,60},{40,
            24},{16.2,24},{16.2,17}}, color={0,127,255}));
    connect(bou1.ports[1], hex.port_b2) annotation (Line(points={{74,46},{78,
            46},{78,24},{16.2,24},{16.2,17}}, color={0,127,255}));
    annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
          coordinateSystem(preserveAspectRatio=false)));
  end Test_hex;

  model Test_ChillerWithHex_M1 "冷水机组制冷运行"

    CoolingStation.Component.ChillerWithHex chillerWithHex(
      m1_flow_nominal=294.4,
      m2_flow_nominal=266.4,
      hexdp1_nominal=50000,
      hexdp2_nominal=50000,
      Q_flow_nominal=6682000,
      T_a1_nominal=290.15,
      T_a2_nominal=297.15,
      hexm1_flow_nominal=277,
      hexm2_flow_nominal=277)
      annotation (Placement(transformation(extent={{-44,-32},{50,62}})));
    Modelica.Blocks.Sources.BooleanExpression booleanExpression(y=true)
      annotation (Placement(transformation(extent={{-98,2},{-78,22}})));
    Modelica.Blocks.Sources.Constant const(k=273.15 + 18)
      annotation (Placement(transformation(extent={{-134,16},{-114,36}})));
    Modelica.Blocks.Sources.RealExpression realExpression(y=1)
      annotation (Placement(transformation(extent={{-122,84},{-102,104}})));
    Modelica.Blocks.Sources.RealExpression realExpression1(y=0)
      annotation (Placement(transformation(extent={{-122,70},{-102,90}})));
    Modelica.Blocks.Sources.RealExpression realExpression2(y=1)
      annotation (Placement(transformation(extent={{-122,56},{-102,76}})));
    Modelica.Blocks.Sources.RealExpression realExpression3(y=0)
      annotation (Placement(transformation(extent={{-122,42},{-102,62}})));
    Modelica.Blocks.Sources.RealExpression realExpression4(y=0)
      annotation (Placement(transformation(extent={{-136,-18},{-116,2}})));
    Modelica.Blocks.Sources.RealExpression realExpression5(y=1)
      annotation (Placement(transformation(extent={{-136,-32},{-116,-12}})));
    Modelica.Blocks.Sources.RealExpression realExpression6(y=0)
      annotation (Placement(transformation(extent={{-136,-46},{-116,-26}})));
    Modelica.Blocks.Sources.RealExpression realExpression7(y=1)
      annotation (Placement(transformation(extent={{-136,-60},{-116,-40}})));
    Buildings.Fluid.Sources.MassFlowSource_T boundary1(
      redeclare package Medium = Buildings.Media.Water,
      m_flow=294.4,
      T=305.15,
      nPorts=1)
      annotation (Placement(transformation(extent={{-188,34},{-168,54}})));
    Buildings.Fluid.Sources.Boundary_pT bou1(redeclare package Medium =
          Buildings.Media.Water, nPorts=1)
      annotation (Placement(transformation(extent={{64,0},{84,20}})));
    Buildings.Fluid.Sources.MassFlowSource_T boundary(
      redeclare package Medium = Buildings.Media.Water,
      m_flow=266.4,
      T=297.15,
      nPorts=1)
      annotation (Placement(transformation(extent={{34,-96},{54,-76}})));
    Buildings.Fluid.Sources.Boundary_pT bou(redeclare package Medium =
          Buildings.Media.Water, nPorts=1)
      annotation (Placement(transformation(extent={{-118,-100},{-98,-80}})));
    Buildings.Fluid.Sensors.Temperature senTem(redeclare package Medium =
          Buildings.Media.Water)
      annotation (Placement(transformation(extent={{-42,86},{-22,106}})));
    Buildings.Fluid.Sensors.Temperature senTem1(redeclare package Medium =
          Buildings.Media.Water)
      annotation (Placement(transformation(extent={{34,70},{54,90}})));
    Buildings.Fluid.Sensors.Temperature senTem2(redeclare package Medium =
          Buildings.Media.Water)
      annotation (Placement(transformation(extent={{-40,-48},{-20,-28}})));
    Buildings.Fluid.Sensors.Temperature senTem3(redeclare package Medium =
          Buildings.Media.Water)
      annotation (Placement(transformation(extent={{92,0},{112,20}})));
  equation
    connect(booleanExpression.y, chillerWithHex.Chiswitch) annotation (Line(
          points={{-77,12},{-56,12},{-56,20.17},{-48.23,20.17}}, color={255,0,
            255}));
    connect(const.y, chillerWithHex.Tset) annotation (Line(points={{-113,26},
            {-58,26},{-58,29.1},{-47.76,29.1}}, color={0,0,127}));
    connect(realExpression.y, chillerWithHex.uL1) annotation (Line(points={{
            -101,94},{-56,94},{-56,66.23},{-28.49,66.23}}, color={0,0,127}));
    connect(realExpression1.y, chillerWithHex.uL2) annotation (Line(points={{
            -101,80},{-58,80},{-58,66.23},{-17.21,66.23}}, color={0,0,127}));
    connect(realExpression2.y, chillerWithHex.uL3) annotation (Line(points={{
            -101,66},{-62,66},{-62,66.23},{-5.93,66.23}}, color={0,0,127}));
    connect(realExpression3.y, chillerWithHex.uL4) annotation (Line(points={{
            -101,52},{-64,52},{-64,66.23},{4.41,66.23}}, color={0,0,127}));
    connect(realExpression4.y, chillerWithHex.uR1) annotation (Line(points={{
            -115,-8},{-74,-8},{-74,9.36},{-47.76,9.36}}, color={0,0,127}));
    connect(realExpression5.y, chillerWithHex.uR2) annotation (Line(points={{
            -115,-22},{-68,-22},{-68,1.84},{-47.76,1.84}}, color={0,0,127}));
    connect(realExpression6.y, chillerWithHex.uR3) annotation (Line(points={{
            -115,-36},{-60,-36},{-60,-5.68},{-47.76,-5.68}}, color={0,0,127}));
    connect(realExpression7.y, chillerWithHex.uR4) annotation (Line(points={{
            -115,-50},{-58,-50},{-58,-13.2},{-47.76,-13.2}}, color={0,0,127}));
    connect(bou1.ports[1], chillerWithHex.port_b2) annotation (Line(points={{
            84,10},{90,10},{90,-25.42},{51.88,-25.42}}, color={0,127,255}));
    connect(boundary1.ports[1], chillerWithHex.port_a1) annotation (Line(
          points={{-168,44},{-124,44},{-124,38},{-108,38},{-108,43.2},{-44,
            43.2}}, color={0,127,255}));
    connect(boundary.ports[1], chillerWithHex.port_a2) annotation (Line(
          points={{54,-86},{60,-86},{60,43.2},{50.94,43.2}}, color={0,127,255}));
    connect(bou.ports[1],chillerWithHex.port_b1)  annotation (Line(points={{
            -98,-90},{-54,-90},{-54,-25.42},{-44,-25.42}}, color={0,127,255}));
    connect(senTem.port, chillerWithHex.port_a1) annotation (Line(points={{
            -32,86},{-32,66},{-44,66},{-44,43.2}}, color={0,127,255}));
    connect(senTem1.port, chillerWithHex.port_a2) annotation (Line(points={{
            44,70},{44,68},{58,68},{58,43.2},{50.94,43.2}}, color={0,127,255}));
    connect(senTem3.port, chillerWithHex.port_b2) annotation (Line(points={{
            102,0},{102,-25.42},{51.88,-25.42}}, color={0,127,255}));
    connect(senTem2.port,chillerWithHex.port_b1)  annotation (Line(points={{
            -30,-48},{-30,-50},{-54,-50},{-54,-25.42},{-44,-25.42}}, color={0,
            127,255}));
    annotation (experiment(StopTime=7200, __Dymola_Algorithm="Dassl"));
  end Test_ChillerWithHex_M1;

  model Test_ChillerWithHex_M2 "部分自然冷却运行"

    CoolingStation.Component.ChillerWithHex chillerWithHex(
      m1_flow_nominal=294.4,
      m2_flow_nominal=266.4,
      hexdp1_nominal=50000,
      hexdp2_nominal=50000,
      Q_flow_nominal=6682000,
      T_a1_nominal=290.15,
      T_a2_nominal=297.15,
      hexm1_flow_nominal=277,
      hexm2_flow_nominal=277)
      annotation (Placement(transformation(extent={{-44,-32},{50,62}})));
    Modelica.Blocks.Sources.BooleanExpression booleanExpression(y=true)
      annotation (Placement(transformation(extent={{-98,2},{-78,22}})));
    Modelica.Blocks.Sources.Constant const(k=273.15 + 18)
      annotation (Placement(transformation(extent={{-134,16},{-114,36}})));
    Modelica.Blocks.Sources.RealExpression realExpression(y=0)
      annotation (Placement(transformation(extent={{-122,84},{-102,104}})));
    Modelica.Blocks.Sources.RealExpression realExpression1(y=1)
      annotation (Placement(transformation(extent={{-122,70},{-102,90}})));
    Modelica.Blocks.Sources.RealExpression realExpression2(y=0)
      annotation (Placement(transformation(extent={{-122,56},{-102,76}})));
    Modelica.Blocks.Sources.RealExpression realExpression3(y=1)
      annotation (Placement(transformation(extent={{-122,42},{-102,62}})));
    Modelica.Blocks.Sources.RealExpression realExpression4(y=0)
      annotation (Placement(transformation(extent={{-136,-18},{-116,2}})));
    Modelica.Blocks.Sources.RealExpression realExpression5(y=1)
      annotation (Placement(transformation(extent={{-136,-32},{-116,-12}})));
    Modelica.Blocks.Sources.RealExpression realExpression6(y=0)
      annotation (Placement(transformation(extent={{-136,-46},{-116,-26}})));
    Modelica.Blocks.Sources.RealExpression realExpression7(y=1)
      annotation (Placement(transformation(extent={{-136,-60},{-116,-40}})));
    Buildings.Fluid.Sources.MassFlowSource_T boundary1(
      redeclare package Medium = Buildings.Media.Water,
      m_flow=294.4,
      T=296.15,
      nPorts=1)
      annotation (Placement(transformation(extent={{-188,34},{-168,54}})));
    Buildings.Fluid.Sources.Boundary_pT bou1(redeclare package Medium =
          Buildings.Media.Water, nPorts=1)
      annotation (Placement(transformation(extent={{64,0},{84,20}})));
    Buildings.Fluid.Sources.MassFlowSource_T boundary(
      redeclare package Medium = Buildings.Media.Water,
      m_flow=266.4,
      T=297.15,
      nPorts=1)
      annotation (Placement(transformation(extent={{34,-96},{54,-76}})));
    Buildings.Fluid.Sources.Boundary_pT bou(redeclare package Medium =
          Buildings.Media.Water, nPorts=1)
      annotation (Placement(transformation(extent={{-118,-100},{-98,-80}})));
    Buildings.Fluid.Sensors.Temperature senTem(redeclare package Medium =
          Buildings.Media.Water)
      annotation (Placement(transformation(extent={{-42,86},{-22,106}})));
    Buildings.Fluid.Sensors.Temperature senTem1(redeclare package Medium =
          Buildings.Media.Water)
      annotation (Placement(transformation(extent={{34,70},{54,90}})));
    Buildings.Fluid.Sensors.Temperature senTem2(redeclare package Medium =
          Buildings.Media.Water)
      annotation (Placement(transformation(extent={{-40,-48},{-20,-28}})));
    Buildings.Fluid.Sensors.Temperature senTem3(redeclare package Medium =
          Buildings.Media.Water)
      annotation (Placement(transformation(extent={{92,0},{112,20}})));
  equation
    connect(booleanExpression.y, chillerWithHex.Chiswitch) annotation (Line(
          points={{-77,12},{-56,12},{-56,20.17},{-48.23,20.17}}, color={255,0,
            255}));
    connect(const.y, chillerWithHex.Tset) annotation (Line(points={{-113,26},
            {-58,26},{-58,29.1},{-47.76,29.1}}, color={0,0,127}));
    connect(realExpression.y, chillerWithHex.uL1) annotation (Line(points={{
            -101,94},{-56,94},{-56,66.23},{-28.49,66.23}}, color={0,0,127}));
    connect(realExpression1.y, chillerWithHex.uL2) annotation (Line(points={{
            -101,80},{-58,80},{-58,66.23},{-17.21,66.23}}, color={0,0,127}));
    connect(realExpression2.y, chillerWithHex.uL3) annotation (Line(points={{
            -101,66},{-62,66},{-62,66.23},{-5.93,66.23}}, color={0,0,127}));
    connect(realExpression3.y, chillerWithHex.uL4) annotation (Line(points={{
            -101,52},{-64,52},{-64,66.23},{4.41,66.23}}, color={0,0,127}));
    connect(realExpression4.y, chillerWithHex.uR1) annotation (Line(points={{
            -115,-8},{-74,-8},{-74,9.36},{-47.76,9.36}}, color={0,0,127}));
    connect(realExpression5.y, chillerWithHex.uR2) annotation (Line(points={{
            -115,-22},{-68,-22},{-68,1.84},{-47.76,1.84}}, color={0,0,127}));
    connect(realExpression6.y, chillerWithHex.uR3) annotation (Line(points={{
            -115,-36},{-60,-36},{-60,-5.68},{-47.76,-5.68}}, color={0,0,127}));
    connect(realExpression7.y, chillerWithHex.uR4) annotation (Line(points={{
            -115,-50},{-58,-50},{-58,-13.2},{-47.76,-13.2}}, color={0,0,127}));
    connect(bou1.ports[1], chillerWithHex.port_b2) annotation (Line(points={{
            84,10},{90,10},{90,-25.42},{51.88,-25.42}}, color={0,127,255}));
    connect(boundary1.ports[1], chillerWithHex.port_a1) annotation (Line(
          points={{-168,44},{-124,44},{-124,38},{-108,38},{-108,43.2},{-44,
            43.2}}, color={0,127,255}));
    connect(boundary.ports[1], chillerWithHex.port_a2) annotation (Line(
          points={{54,-86},{60,-86},{60,43.2},{50.94,43.2}}, color={0,127,255}));
    connect(bou.ports[1],chillerWithHex.port_b1)  annotation (Line(points={{
            -98,-90},{-54,-90},{-54,-25.42},{-44,-25.42}}, color={0,127,255}));
    connect(senTem.port, chillerWithHex.port_a1) annotation (Line(points={{
            -32,86},{-32,66},{-44,66},{-44,43.2}}, color={0,127,255}));
    connect(senTem1.port, chillerWithHex.port_a2) annotation (Line(points={{
            44,70},{44,68},{58,68},{58,43.2},{50.94,43.2}}, color={0,127,255}));
    connect(senTem3.port, chillerWithHex.port_b2) annotation (Line(points={{
            102,0},{102,-25.42},{51.88,-25.42}}, color={0,127,255}));
    connect(senTem2.port,chillerWithHex.port_b1)  annotation (Line(points={{
            -30,-48},{-30,-50},{-54,-50},{-54,-25.42},{-44,-25.42}}, color={0,
            127,255}));
    annotation (experiment(StopTime=7200, __Dymola_Algorithm="Dassl"));
  end Test_ChillerWithHex_M2;

  model Test_ChillerWithHex_M3 "全部自然冷却运行"

    CoolingStation.Component.ChillerWithHex chillerWithHex(
      m1_flow_nominal=294.4,
      m2_flow_nominal=266.4,
      hexdp1_nominal=50000,
      hexdp2_nominal=50000,
      Q_flow_nominal=6682000,
      T_a1_nominal=290.15,
      T_a2_nominal=297.15,
      hexm1_flow_nominal=277,
      hexm2_flow_nominal=277)
      annotation (Placement(transformation(extent={{-44,-32},{50,62}})));
    Modelica.Blocks.Sources.BooleanExpression booleanExpression(y=true)
      annotation (Placement(transformation(extent={{-98,2},{-78,22}})));
    Modelica.Blocks.Sources.Constant const(k=273.15 + 18)
      annotation (Placement(transformation(extent={{-134,16},{-114,36}})));
    Modelica.Blocks.Sources.RealExpression realExpression(y=0)
      annotation (Placement(transformation(extent={{-122,84},{-102,104}})));
    Modelica.Blocks.Sources.RealExpression realExpression1(y=1)
      annotation (Placement(transformation(extent={{-122,70},{-102,90}})));
    Modelica.Blocks.Sources.RealExpression realExpression2(y=0)
      annotation (Placement(transformation(extent={{-122,56},{-102,76}})));
    Modelica.Blocks.Sources.RealExpression realExpression3(y=1)
      annotation (Placement(transformation(extent={{-122,42},{-102,62}})));
    Modelica.Blocks.Sources.RealExpression realExpression4(y=1)
      annotation (Placement(transformation(extent={{-136,-18},{-116,2}})));
    Modelica.Blocks.Sources.RealExpression realExpression5(y=0)
      annotation (Placement(transformation(extent={{-136,-32},{-116,-12}})));
    Modelica.Blocks.Sources.RealExpression realExpression6(y=1)
      annotation (Placement(transformation(extent={{-136,-46},{-116,-26}})));
    Modelica.Blocks.Sources.RealExpression realExpression7(y=0)
      annotation (Placement(transformation(extent={{-136,-60},{-116,-40}})));
    Buildings.Fluid.Sources.MassFlowSource_T boundary1(
      redeclare package Medium = Buildings.Media.Water,
      m_flow=294.4,
      T=290.15,
      nPorts=1)
      annotation (Placement(transformation(extent={{-188,34},{-168,54}})));
    Buildings.Fluid.Sources.Boundary_pT bou1(redeclare package Medium =
          Buildings.Media.Water, nPorts=1)
      annotation (Placement(transformation(extent={{64,0},{84,20}})));
    Buildings.Fluid.Sources.MassFlowSource_T boundary(
      redeclare package Medium = Buildings.Media.Water,
      m_flow=266.4,
      T=297.15,
      nPorts=1)
      annotation (Placement(transformation(extent={{34,-96},{54,-76}})));
    Buildings.Fluid.Sources.Boundary_pT bou(redeclare package Medium =
          Buildings.Media.Water, nPorts=1)
      annotation (Placement(transformation(extent={{-118,-100},{-98,-80}})));
    Buildings.Fluid.Sensors.Temperature senTem(redeclare package Medium =
          Buildings.Media.Water)
      annotation (Placement(transformation(extent={{-42,86},{-22,106}})));
    Buildings.Fluid.Sensors.Temperature senTem1(redeclare package Medium =
          Buildings.Media.Water)
      annotation (Placement(transformation(extent={{34,70},{54,90}})));
    Buildings.Fluid.Sensors.Temperature senTem2(redeclare package Medium =
          Buildings.Media.Water)
      annotation (Placement(transformation(extent={{-40,-48},{-20,-28}})));
    Buildings.Fluid.Sensors.Temperature senTem3(redeclare package Medium =
          Buildings.Media.Water)
      annotation (Placement(transformation(extent={{92,0},{112,20}})));
  equation
    connect(booleanExpression.y, chillerWithHex.Chiswitch) annotation (Line(
          points={{-77,12},{-56,12},{-56,20.17},{-48.23,20.17}}, color={255,0,
            255}));
    connect(const.y, chillerWithHex.Tset) annotation (Line(points={{-113,26},
            {-58,26},{-58,29.1},{-47.76,29.1}}, color={0,0,127}));
    connect(realExpression.y, chillerWithHex.uL1) annotation (Line(points={{
            -101,94},{-56,94},{-56,66.23},{-28.49,66.23}}, color={0,0,127}));
    connect(realExpression1.y, chillerWithHex.uL2) annotation (Line(points={{
            -101,80},{-58,80},{-58,66.23},{-17.21,66.23}}, color={0,0,127}));
    connect(realExpression2.y, chillerWithHex.uL3) annotation (Line(points={{
            -101,66},{-62,66},{-62,66.23},{-5.93,66.23}}, color={0,0,127}));
    connect(realExpression3.y, chillerWithHex.uL4) annotation (Line(points={{
            -101,52},{-64,52},{-64,66.23},{4.41,66.23}}, color={0,0,127}));
    connect(realExpression4.y, chillerWithHex.uR1) annotation (Line(points={{
            -115,-8},{-74,-8},{-74,9.36},{-47.76,9.36}}, color={0,0,127}));
    connect(realExpression5.y, chillerWithHex.uR2) annotation (Line(points={{
            -115,-22},{-68,-22},{-68,1.84},{-47.76,1.84}}, color={0,0,127}));
    connect(realExpression6.y, chillerWithHex.uR3) annotation (Line(points={{
            -115,-36},{-60,-36},{-60,-5.68},{-47.76,-5.68}}, color={0,0,127}));
    connect(realExpression7.y, chillerWithHex.uR4) annotation (Line(points={{
            -115,-50},{-58,-50},{-58,-13.2},{-47.76,-13.2}}, color={0,0,127}));
    connect(bou1.ports[1], chillerWithHex.port_b2) annotation (Line(points={{
            84,10},{90,10},{90,-25.42},{51.88,-25.42}}, color={0,127,255}));
    connect(boundary1.ports[1], chillerWithHex.port_a1) annotation (Line(
          points={{-168,44},{-124,44},{-124,38},{-108,38},{-108,43.2},{-44,
            43.2}}, color={0,127,255}));
    connect(boundary.ports[1], chillerWithHex.port_a2) annotation (Line(
          points={{54,-86},{60,-86},{60,43.2},{50.94,43.2}}, color={0,127,255}));
    connect(bou.ports[1],chillerWithHex.port_b1)  annotation (Line(points={{
            -98,-90},{-54,-90},{-54,-25.42},{-44,-25.42}}, color={0,127,255}));
    connect(senTem.port, chillerWithHex.port_a1) annotation (Line(points={{
            -32,86},{-32,66},{-44,66},{-44,43.2}}, color={0,127,255}));
    connect(senTem1.port, chillerWithHex.port_a2) annotation (Line(points={{
            44,70},{44,68},{58,68},{58,43.2},{50.94,43.2}}, color={0,127,255}));
    connect(senTem3.port, chillerWithHex.port_b2) annotation (Line(points={{
            102,0},{102,-25.42},{51.88,-25.42}}, color={0,127,255}));
    connect(senTem2.port,chillerWithHex.port_b1)  annotation (Line(points={{
            -30,-48},{-30,-50},{-54,-50},{-54,-25.42},{-44,-25.42}}, color={0,
            127,255}));
    annotation (experiment(StopTime=7200, __Dymola_Algorithm="Dassl"));
  end Test_ChillerWithHex_M3;

  model Test_pump "水泵测试模型"
    Buildings.Fluid.Movers.SpeedControlled_y mov(
      redeclare package Medium = Buildings.Media.Water,
      redeclare CoolingStation.Component.Data.ChillerPumpData per,
      addPowerToMedium=false)
      annotation (Placement(transformation(extent={{-18,-10},{2,10}})));
    Buildings.Fluid.Sensors.Temperature senTem(redeclare package Medium =
          Buildings.Media.Water)
      annotation (Placement(transformation(extent={{-38,24},{-18,44}})));
    Buildings.Fluid.Sources.Boundary_pT bou1(
      redeclare package Medium = Buildings.Media.Water,
      p=100000,
      nPorts=1)
      annotation (Placement(transformation(extent={{66,-4},{86,16}})));
    Buildings.Fluid.Sources.Boundary_pT bou2(
      redeclare package Medium = Buildings.Media.Water,
      p=100000,
      nPorts=1)
      annotation (Placement(transformation(extent={{-86,-8},{-66,12}})));
    Buildings.Fluid.Actuators.Dampers.PressureIndependent damPreInd(
      redeclare package Medium = Buildings.Media.Water,
      m_flow_nominal=250,
      dpDamper_nominal(displayUnit="kPa") = 423000)
      annotation (Placement(transformation(extent={{24,-14},{44,6}})));
    Modelica.Blocks.Sources.Constant const(k=1)
      annotation (Placement(transformation(extent={{2,66},{22,86}})));
    Modelica.Blocks.Sources.RealExpression realExpression(y=50) annotation (Placement(transformation(extent={{-64,50},{-44,70}})));
  equation
    connect(senTem.port, mov.port_a) annotation (Line(points={{-28,24},{-28,
            12},{-24,12},{-24,0},{-18,0}}, color={0,127,255}));
    connect(bou2.ports[1], mov.port_a) annotation (Line(points={{-66,2},{-64,
            2},{-64,0},{-18,0}}, color={0,127,255}));
    connect(mov.port_b, damPreInd.port_a) annotation (Line(points={{2,0},{18,
            0},{18,-4},{24,-4}}, color={0,127,255}));
    connect(damPreInd.port_b, bou1.ports[1]) annotation (Line(points={{44,-4},
            {62,-4},{62,-8},{90,-8},{90,6},{86,6}}, color={0,127,255}));
    connect(const.y, damPreInd.y)
      annotation (Line(points={{23,76},{34,76},{34,8}}, color={0,0,127}));
    connect(realExpression.y, mov.y) annotation (Line(points={{-43,60},{-8,60},{-8,12}}, color={0,0,127}));
    annotation (
      Icon(coordinateSystem(preserveAspectRatio=false)),
      Diagram(coordinateSystem(preserveAspectRatio=false)),
      experiment(StopTime=7300, __Dymola_Algorithm="Dassl"));
  end Test_pump;

  model Test_ChillerWithHex2 "冷水机组制冷运行"

    Modelica.Blocks.Sources.BooleanExpression booleanExpression(y=true)
      annotation (Placement(transformation(extent={{-98,2},{-78,22}})));
    Modelica.Blocks.Sources.Constant const(k=273.15 + 18)
      annotation (Placement(transformation(extent={{-140,16},{-120,36}})));
    Buildings.Fluid.Sources.MassFlowSource_T boundary1(
      redeclare package Medium = Buildings.Media.Water,
      m_flow=294.4,
      use_T_in=true,
      T=305.15,
      nPorts=1)
      annotation (Placement(transformation(extent={{-186,54},{-166,74}})));
    Buildings.Fluid.Sources.Boundary_pT bou1(redeclare package Medium =
          Buildings.Media.Water, nPorts=1)
      annotation (Placement(transformation(extent={{64,0},{84,20}})));
    Buildings.Fluid.Sources.MassFlowSource_T boundary(
      redeclare package Medium = Buildings.Media.Water,
      m_flow=266.4,
      T=297.15,
      nPorts=1)
      annotation (Placement(transformation(extent={{8,42},{28,62}})));
    Buildings.Fluid.Sources.Boundary_pT bou(redeclare package Medium =
          Buildings.Media.Water, nPorts=2)
      annotation (Placement(transformation(extent={{-120,-62},{-100,-42}})));
    Buildings.Fluid.Sensors.Temperature senTem(redeclare package Medium =
          Buildings.Media.Water)
      annotation (Placement(transformation(extent={{-42,88},{-22,108}})));
    Buildings.Fluid.Sensors.Temperature senTem1(redeclare package Medium =
          Buildings.Media.Water)
      annotation (Placement(transformation(extent={{34,70},{54,90}})));
    Buildings.Fluid.Sensors.Temperature senTem2(redeclare package Medium =
          Buildings.Media.Water)
      annotation (Placement(transformation(extent={{-40,-46},{-20,-26}})));
    Buildings.Fluid.Sensors.Temperature senTem3(redeclare package Medium =
          Buildings.Media.Water)
      annotation (Placement(transformation(extent={{92,0},{112,20}})));
    Component.ChillerWithHex2 chillerWithHex2_1
      annotation (Placement(transformation(extent={{-28,-22},{26,32}})));
    Component.ModelSwitch modelSwitch
      annotation (Placement(transformation(extent={{-152,-42},{-102,18}})));
    Modelica.Blocks.Sources.Step step(offset=1, startTime=3600)
      annotation (Placement(transformation(extent={{-184,-22},{-164,-2}})));
    Modelica.Blocks.Sources.Step step1(
      height=-8,
      offset=273.15 + 32,
      startTime=3600)
      annotation (Placement(transformation(extent={{-228,58},{-208,78}})));
  equation
    connect(boundary1.ports[1], chillerWithHex2_1.port_a1) annotation (Line(
          points={{-166,64},{-32,64},{-32,32},{-38,32},{-38,23.9},{-15.2941,23.9}},
          color={0,127,255}));
    connect(senTem.port, chillerWithHex2_1.port_a1) annotation (Line(points={{-32,88},{-32,32},{-38,32},{-38,23.9},{-15.2941,23.9}},
                                                               color={0,127,
            255}));
    connect(chillerWithHex2_1.port_b2, bou.ports[1]) annotation (Line(points={{-15.2941,-18.22},{-90,-18.22},{-90,-50},{-100,-50}},
                                                              color={0,127,
            255}));
    connect(senTem2.port, bou.ports[2]) annotation (Line(points={{-30,-46},{-30,-54},{-100,-54}},
                                  color={0,127,255}));
    connect(boundary.ports[1], chillerWithHex2_1.port_a2) annotation (Line(
          points={{28,52},{36,52},{36,24.44},{16.4706,24.44}},
                                                           color={0,127,255}));
    connect(bou1.ports[1], chillerWithHex2_1.port_b1) annotation (Line(points={{84,10},{88,10},{88,-6},{36,-6},{36,-18.22},{17.1059,-18.22}},
          color={0,127,255}));
    connect(senTem3.port, chillerWithHex2_1.port_b1) annotation (Line(points={{102,0},{102,-6},{36,-6},{36,-18.22},{17.1059,-18.22}},
                                                                   color={0,
            127,255}));
    connect(senTem1.port, chillerWithHex2_1.port_a2) annotation (Line(points={{44,70},{44,24.44},{16.4706,24.44}},
                                              color={0,127,255}));
    connect(booleanExpression.y, chillerWithHex2_1.Chiswitch) annotation (
        Line(points={{-77,12},{-40,12},{-40,5.27},{-17.0412,5.27}},
                                                                  color={255,
            0,255}));
    connect(const.y, chillerWithHex2_1.Tset) annotation (Line(points={{-119,26},{-42,26},{-42,15.53},{-17.0412,15.53}},
                                                      color={0,0,127}));
    connect(modelSwitch.y, chillerWithHex2_1.u) annotation (Line(points={{-107,-12},{-40,-12},{-40,-6.07},{-17.0412,-6.07}},
                                                             color={0,0,127}));
    connect(step.y, modelSwitch.u) annotation (Line(points={{-163,-12},{-147,-12}},
                                        color={0,0,127}));
    connect(step1.y, boundary1.T_in) annotation (Line(points={{-207,68},{-188,68}},
                                      color={0,0,127}));
    annotation (experiment(StopTime=7200, __Dymola_Algorithm="Dassl"));
  end Test_ChillerWithHex2;

  model Test_StorageSystem "蓄冷系统测试"
    Component.StorageTankWithPump storageTankWithPump
      annotation (Placement(transformation(extent={{-28,-28},{38,38}})));
    Modelica.Blocks.Sources.Step step1(
      height=1,
      offset=0,
      startTime=3600)
      annotation (Placement(transformation(extent={{-128,28},{-108,48}})));
    Buildings.Fluid.Sensors.Temperature senTem(redeclare package Medium =
          Buildings.Media.Water)
      annotation (Placement(transformation(extent={{56,68},{76,88}})));
    Buildings.Fluid.Sensors.Temperature senTem2(redeclare package Medium =
          Buildings.Media.Water)
      annotation (Placement(transformation(extent={{58,-66},{78,-46}})));
    Buildings.Fluid.Sources.Boundary_pT bou(
      redeclare package Medium = Buildings.Media.Water,
      p=150000,
      T=291.15,
      nPorts=1)
      annotation (Placement(transformation(extent={{-94,-74},{-74,-54}})));
    Buildings.Fluid.Sources.Boundary_pT bou1(
      redeclare package Medium = Buildings.Media.Water,
      p=100000,
      T=297.15,
      nPorts=1)
      annotation (Placement(transformation(extent={{-92,38},{-72,58}})));
    Modelica.Blocks.Sources.Step step2(
      height=-1,
      offset=1,
      startTime=3600)
      annotation (Placement(transformation(extent={{-130,-8},{-110,12}})));
    Modelica.Blocks.Sources.Step step3(
      height=-1,
      offset=1,
      startTime=3600)
      annotation (Placement(transformation(extent={{-132,-44},{-112,-24}})));
    Buildings.Fluid.Sensors.MassFlowRate senMasFlo(redeclare package Medium =
          Buildings.Media.Water)
      annotation (Placement(transformation(extent={{-56,38},{-36,58}})));
    Buildings.Fluid.Sensors.MassFlowRate senMasFlo1(redeclare package Medium =
          Buildings.Media.Water)
      annotation (Placement(transformation(extent={{-58,-72},{-38,-52}})));
  equation
    connect(senTem.port, storageTankWithPump.port_b) annotation (Line(points=
            {{66,68},{66,40},{-11.5,40},{-11.5,28.76}}, color={0,127,255}));
    connect(senTem2.port, storageTankWithPump.port_a) annotation (Line(points=
           {{68,-66},{68,-70},{-10.84,-70},{-10.84,-18.1}}, color={0,127,255}));
    connect(step1.y, storageTankWithPump.Val9) annotation (Line(points={{-107,38},
            {-96,38},{-96,18.2},{-15.46,18.2}},     color={0,0,127}));
    connect(step2.y, storageTankWithPump.Val10) annotation (Line(points={{-109,2},
            {-34,2},{-34,5},{-15.46,5}},         color={0,0,127}));
    connect(step3.y, storageTankWithPump.StoragePumpSignal) annotation (Line(
          points={{-111,-34},{-32,-34},{-32,-8.2},{-15.46,-8.2}},   color={0,
            0,127}));
    connect(bou1.ports[1], senMasFlo.port_a) annotation (Line(points={{-72,48},
            {-56,48}},          color={0,127,255}));
    connect(senMasFlo.port_b, storageTankWithPump.port_b) annotation (Line(
          points={{-36,48},{-11.5,48},{-11.5,28.76}}, color={0,127,255}));
    connect(bou.ports[1], senMasFlo1.port_a)
      annotation (Line(points={{-74,-64},{-66,-64},{-66,-62},{-58,-62}},
                                                     color={0,127,255}));
    connect(senMasFlo1.port_b, storageTankWithPump.port_a) annotation (Line(
          points={{-38,-62},{-10.84,-62},{-10.84,-18.1}}, color={0,127,255}));
    annotation (
      Icon(coordinateSystem(preserveAspectRatio=false)),
      Diagram(coordinateSystem(preserveAspectRatio=false)),
      experiment(StopTime=7200, __Dymola_Algorithm="Dassl"));
  end Test_StorageSystem;

  model Test_StorageSystem2 "蓄冷系统测试"
    Component.StorageTankWithPump2 storageTankWithPump
      annotation (Placement(transformation(extent={{-28,-28},{38,38}})));
    Modelica.Blocks.Sources.Step step1(
      height=1,
      offset=0,
      startTime=3600)
      annotation (Placement(transformation(extent={{-128,28},{-108,48}})));
    Buildings.Fluid.Sensors.Temperature senTem(redeclare package Medium =
          Buildings.Media.Water)
      annotation (Placement(transformation(extent={{56,68},{76,88}})));
    Buildings.Fluid.Sensors.Temperature senTem2(redeclare package Medium =
          Buildings.Media.Water)
      annotation (Placement(transformation(extent={{58,-66},{78,-46}})));
    Buildings.Fluid.Sources.Boundary_pT bou(
      redeclare package Medium = Buildings.Media.Water,
      p=150000,
      T=291.15,
      nPorts=1)
      annotation (Placement(transformation(extent={{-94,-74},{-74,-54}})));
    Buildings.Fluid.Sources.Boundary_pT bou1(
      redeclare package Medium = Buildings.Media.Water,
      p=100000,
      T=297.15,
      nPorts=1)
      annotation (Placement(transformation(extent={{-92,38},{-72,58}})));
    Modelica.Blocks.Sources.Step step2(
      height=-1,
      offset=1,
      startTime=3600)
      annotation (Placement(transformation(extent={{-130,-8},{-110,12}})));
    Modelica.Blocks.Sources.Step step3(
      height=-1,
      offset=1,
      startTime=3600)
      annotation (Placement(transformation(extent={{-132,-44},{-112,-24}})));
    Buildings.Fluid.Sensors.MassFlowRate senMasFlo(redeclare package Medium =
          Buildings.Media.Water)
      annotation (Placement(transformation(extent={{-56,38},{-36,58}})));
    Buildings.Fluid.Sensors.MassFlowRate senMasFlo1(redeclare package Medium =
          Buildings.Media.Water)
      annotation (Placement(transformation(extent={{-58,-72},{-38,-52}})));
  equation
    connect(senTem.port, storageTankWithPump.port_b) annotation (Line(points=
            {{66,68},{66,40},{-11.5,40},{-11.5,28.76}}, color={0,127,255}));
    connect(senTem2.port, storageTankWithPump.port_a) annotation (Line(points={{68,-66},{68,-70},{-28,-70},{-28,5}},
                                                            color={0,127,255}));
    connect(step1.y, storageTankWithPump.Val9) annotation (Line(points={{-107,38},{-96,38},{-96,36.02},{-31.96,36.02}},
                                                    color={0,0,127}));
    connect(step2.y, storageTankWithPump.Val10) annotation (Line(points={{-109,2},{-34,2},{-34,28.76},{-31.96,28.76}},
                                                 color={0,0,127}));
    connect(bou1.ports[1], senMasFlo.port_a) annotation (Line(points={{-72,48},
            {-56,48}},          color={0,127,255}));
    connect(senMasFlo.port_b, storageTankWithPump.port_b) annotation (Line(
          points={{-36,48},{-11.5,48},{-11.5,28.76}}, color={0,127,255}));
    connect(bou.ports[1], senMasFlo1.port_a)
      annotation (Line(points={{-74,-64},{-66,-64},{-66,-62},{-58,-62}},
                                                     color={0,127,255}));
    connect(senMasFlo1.port_b, storageTankWithPump.port_a) annotation (Line(
          points={{-38,-62},{-28,-62},{-28,5}},           color={0,127,255}));
    connect(step3.y, storageTankWithPump.Val10)
      annotation (Line(points={{-111,-34},{-54,-34},{-54,4},{-48,4},{-48,28.76},{-31.96,28.76}}, color={0,0,127}));
    annotation (
      Icon(coordinateSystem(preserveAspectRatio=false)),
      Diagram(coordinateSystem(preserveAspectRatio=false)),
      experiment(StopTime=7200, __Dymola_Algorithm="Dassl"));
  end Test_StorageSystem2;

  model Test_Load
    Component.Loadpipe.Load load(Qmax(displayUnit="kW")) annotation (Placement(transformation(extent={{-38,-58},{30,10}})));
    Modelica.Blocks.Sources.CombiTimeTable combiTimeTable(
      columns={2,3,4,5,6,7,8},
      fileName="D:/Desktop/XY-12/ChilledWater.txt",
      tableName="csv",
      tableOnFile=true,
      smoothness=Modelica.Blocks.Types.Smoothness.ContinuousDerivative,
      extrapolation=Modelica.Blocks.Types.Extrapolation.Periodic)                                                                                                                annotation (
      Placement(transformation(origin={-56,66},      extent={{-24,-24},{24,24}})));
    Buildings.Fluid.Sources.MassFlowSource_T boundary1(
      redeclare package Medium = Buildings.Media.Water,
      m_flow=294.4,
      use_T_in=true,
      T=305.15,
      nPorts=1)
      annotation (Placement(transformation(extent={{-94,-28},{-74,-8}})));
    Modelica.Blocks.Sources.Step step1(
      height=2,
      offset=273.15 + 24,
      startTime=3600)
      annotation (Placement(transformation(extent={{-136,-16},{-116,4}})));
    Buildings.Fluid.Sensors.Temperature senTem(redeclare package Medium =
          Buildings.Media.Water)
      annotation (Placement(transformation(extent={{50,6},{70,26}})));
    Buildings.Fluid.Sources.Boundary_pT bou(redeclare package Medium =
          Buildings.Media.Water, nPorts=1)
      annotation (Placement(transformation(extent={{26,-82},{46,-62}})));
    Buildings.Fluid.Sensors.Temperature senTem2(redeclare package Medium =
          Buildings.Media.Water)
      annotation (Placement(transformation(extent={{-98,-78},{-78,-58}})));
  equation
    connect(senTem2.port, load.port_a) annotation (Line(points={{-88,-78},{
            -88,-80},{-48,-80},{-48,-24},{-38,-24}}, color={0,127,255}));
    connect(boundary1.ports[1], load.port_a) annotation (Line(points={{-74,
            -18},{-48,-18},{-48,-24},{-38,-24}}, color={0,127,255}));
    connect(step1.y, boundary1.T_in) annotation (Line(points={{-115,-6},{-104,
            -6},{-104,-14},{-96,-14}}, color={0,0,127}));
    connect(senTem.port, load.port_b) annotation (Line(points={{60,6},{60,-24},
            {30,-24}}, color={0,127,255}));
    connect(load.port_b, bou.ports[1]) annotation (Line(points={{30,-24},{52,
            -24},{52,-72},{46,-72}}, color={0,127,255}));
    connect(combiTimeTable.y[7], load.CoolingLoad) annotation (Line(points={{
            -29.6,66},{-4,66},{-4,2.52}}, color={0,0,127}));
    annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
          coordinateSystem(preserveAspectRatio=false)));
  end Test_Load;

  model Test_SingleChiller
    Component.Chiller.SingleChiller singleChiller(val(dpValve_nominal=1550000), chillerWithHex2_1(Q_flow_nominal=5000000, T_a2_nominal=297.15))
      annotation (Placement(transformation(extent={{-78,12},{-4,90}})));

    Buildings.Fluid.Sensors.Temperature senTem2(redeclare package Medium =
          Buildings.Media.Water)
      annotation (Placement(transformation(extent={{-18,-74},{2,-54}})));
    Buildings.Fluid.Sensors.Temperature senTem(redeclare package Medium =
          Buildings.Media.Water)
      annotation (Placement(transformation(extent={{82,-44},{102,-24}})));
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
      m_flow_nominal=265,
      CvData=Buildings.Fluid.Types.CvTypes.OpPoint,
      dpValve_nominal(displayUnit="kPa") = 1500000,
      dpFixed_nominal=1) annotation (Placement(transformation(
          extent={{10,-10},{-10,10}},
          rotation=90,
          origin={10,-18})));
    Modelica.Blocks.Sources.Step step6(
      height=1,
      offset=0,
      startTime=3600)
      annotation (Placement(transformation(extent={{-42,-30},{-22,-10}})));
    Buildings.Fluid.Sources.Boundary_pT bou(
      redeclare package Medium = Buildings.Media.Water,
      p=150000,
      nPorts=1)
      annotation (Placement(transformation(extent={{30,82},{50,102}})));
    Component.Loadpipe.Load2 load annotation (Placement(transformation(extent={{40,-84},{60,-64}})));
    Modelica.Blocks.Sources.RealExpression realExpression(y=1160) annotation (Placement(transformation(extent={{14,-52},{34,-32}})));
  equation
    connect(step.y, singleChiller.u1) annotation (Line(points={{-121,128},{
            -92,128},{-92,82.2},{-81.7,82.2}}, color={0,0,127}));
    connect(step1.y, singleChiller.u2) annotation (Line(points={{-121,98},{
            -94,98},{-94,72.84},{-81.7,72.84}}, color={0,0,127}));
    connect(step2.y, singleChiller.Cpump) annotation (Line(points={{-123,66},
            {-90,66},{-90,63.48},{-81.7,63.48}}, color={0,0,127}));
    connect(step3.y, singleChiller.CTpump) annotation (Line(points={{-155,40},
            {-98,40},{-98,53.34},{-81.7,53.34}}, color={0,0,127}));
    connect(step4.y, singleChiller.Twb) annotation (Line(points={{-121,-42},{
            -92,-42},{-92,22.14},{-81.7,22.14}}, color={0,0,127}));
    connect(step5.y, singleChiller.Tset) annotation (Line(points={{-121,-6},{
            -94,-6},{-94,31.5},{-81.7,31.5}}, color={0,0,127}));
    connect(booleanExpression.y, singleChiller.u) annotation (Line(points={{
            -123,18},{-96,18},{-96,43.2},{-81.7,43.2}}, color={255,0,255}));
    connect(singleChiller.port_b, val.port_a) annotation (Line(points={{-4,27.6},
            {10,27.6},{10,-8}},       color={0,127,255}));
    connect(step6.y, val.y) annotation (Line(points={{-21,-20},{-10,-20},{-10,
            -18},{-2,-18}}, color={0,0,127}));
    connect(bou.ports[1], singleChiller.port_a) annotation (Line(points={{50,
            92},{54,92},{54,74.4},{-4,74.4}}, color={0,127,255}));
    connect(val.port_b, load.port_a) annotation (Line(points={{10,-28},{10,
            -78},{34,-78},{34,-74},{40,-74}},
                                     color={0,127,255}));
    connect(senTem2.port, load.port_a) annotation (Line(points={{-8,-74},{-8,-76},
            {34,-76},{34,-74},{40,-74}}, color={0,127,255}));
    connect(senTem.port, load.port_b)
      annotation (Line(points={{92,-44},{92,-74},{60,-74}}, color={0,127,255}));
    connect(singleChiller.port_a, load.port_b) annotation (Line(points={{-4,74.4},
            {66,74.4},{66,-74},{60,-74}}, color={0,127,255}));
    connect(realExpression.y, load.CoolingLoad) annotation (Line(points={{35,-42},{50,-42},{50,-66.2}}, color={0,0,127}));
    annotation (
      Icon(coordinateSystem(preserveAspectRatio=false)),
      Diagram(coordinateSystem(preserveAspectRatio=false)),
      experiment(StopTime=7200, __Dymola_Algorithm="Dassl"));
  end Test_SingleChiller;

  model Test_SingleChiller2
    Component.Chiller.SingleChiller2 singleChiller annotation (Placement(transformation(extent={{-78,12},{-4,90}})));

    Buildings.Fluid.Sensors.Temperature senTem2(redeclare package Medium =
          Buildings.Media.Water)
      annotation (Placement(transformation(extent={{-18,-74},{2,-54}})));
    Buildings.Fluid.Sensors.Temperature senTem(redeclare package Medium =
          Buildings.Media.Water)
      annotation (Placement(transformation(extent={{82,-44},{102,-24}})));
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
      annotation (Placement(transformation(extent={{-142,56},{-122,76}})));
    Modelica.Blocks.Sources.Step step3(
      height=0,
      offset=1,
      startTime=3600)
      annotation (Placement(transformation(extent={{-144,30},{-124,50}})));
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
      m_flow_nominal=265,
      CvData=Buildings.Fluid.Types.CvTypes.OpPoint,
      dpValve_nominal(displayUnit="kPa") = 1500000,
      dpFixed_nominal=1) annotation (Placement(transformation(
          extent={{10,-10},{-10,10}},
          rotation=90,
          origin={10,-18})));
    Modelica.Blocks.Sources.Step step6(
      height=1,
      offset=0,
      startTime=3600)
      annotation (Placement(transformation(extent={{-42,-30},{-22,-10}})));
    Buildings.Fluid.Sources.Boundary_pT bou(
      redeclare package Medium = Buildings.Media.Water,
      p=150000,
      nPorts=1)
      annotation (Placement(transformation(extent={{30,82},{50,102}})));
    Component.Loadpipe.Load2 load annotation (Placement(transformation(extent={{40,-84},{60,-64}})));
    Modelica.Blocks.Sources.RealExpression realExpression(y=5000e3) annotation (Placement(transformation(extent={{28,-48},{48,-28}})));
  equation
    connect(step4.y, singleChiller.Twb) annotation (Line(points={{-121,-42},{-92,-42},{-92,51},{-78,51}},
                                                 color={0,0,127}));
    connect(step5.y, singleChiller.Tset) annotation (Line(points={{-121,-6},{-94,-6},{-94,65.82},{-78,65.82}},
                                              color={0,0,127}));
    connect(booleanExpression.y, singleChiller.u) annotation (Line(points={{-123,18},{-96,18},{-96,36.96},{-78,36.96}},
                                                        color={255,0,255}));
    connect(singleChiller.port_b, val.port_a) annotation (Line(points={{-3.58889,35.4},{10,35.4},{10,-8}},
                                      color={0,127,255}));
    connect(step6.y, val.y) annotation (Line(points={{-21,-20},{-10,-20},{-10,
            -18},{-2,-18}}, color={0,0,127}));
    connect(bou.ports[1], singleChiller.port_a) annotation (Line(points={{50,92},{54,92},{54,79.86},{-3.58889,79.86}},
                                              color={0,127,255}));
    connect(val.port_b, load.port_a) annotation (Line(points={{10,-28},{10,
            -78},{34,-78},{34,-74},{40,-74}},
                                     color={0,127,255}));
    connect(senTem2.port, load.port_a) annotation (Line(points={{-8,-74},{-8,-76},
            {34,-76},{34,-74},{40,-74}}, color={0,127,255}));
    connect(senTem.port, load.port_b)
      annotation (Line(points={{92,-44},{92,-74},{60,-74}}, color={0,127,255}));
    connect(singleChiller.port_a, load.port_b) annotation (Line(points={{-3.58889,79.86},{66,79.86},{66,-74},{60,-74}},
                                          color={0,127,255}));
    connect(step.y, singleChiller.fan_Spd) annotation (Line(points={{-121,128},{-121,118},{-92,118},{-92,58.8},{-78,58.8}}, color={0,0,127}));
    connect(singleChiller.controlValve_opening, step1.y)
      annotation (Line(points={{-78,43.2},{-116,43.2},{-116,98},{-121,98}}, color={0,0,127}));
    connect(step2.y, singleChiller.coolingWaterPump_Spd)
      annotation (Line(points={{-121,66},{-90,66},{-90,29.94},{-78,29.94}}, color={0,0,127}));
    connect(singleChiller.chilledWaterPump_Spd, step3.y)
      annotation (Line(points={{-78,22.92},{-120,22.92},{-120,40},{-123,40}}, color={0,0,127}));
    connect(realExpression.y, load.CoolingLoad) annotation (Line(points={{49,-38},{54,-38},{54,-60},{50,-60},{50,-66.2}}, color={0,0,127}));
    annotation (
      Icon(coordinateSystem(preserveAspectRatio=false)),
      Diagram(coordinateSystem(preserveAspectRatio=false)),
      experiment(StopTime=7200, __Dymola_Algorithm="Dassl"));
  end Test_SingleChiller2;

  model Test_MultipleChiller
    CoolingStation.Component.MultipleChiller singleChiller
      annotation (Placement(transformation(extent={{-78,12},{-4,90}})));
    Modelica.Blocks.Sources.CombiTimeTable combiTimeTable(
      columns={2,3,4,5,6,7,8},
      fileName="D:/Desktop/XY-12/ChilledWater.txt",
      tableName="csv",
      tableOnFile=true,
      smoothness=Modelica.Blocks.Types.Smoothness.ContinuousDerivative,
      extrapolation=Modelica.Blocks.Types.Extrapolation.Periodic)                                                                                                                annotation (
      Placement(transformation(origin={46,-8},       extent={{-14,-14},{14,14}},
          rotation=-90)));

    Buildings.Fluid.Sensors.Temperature senTem2(redeclare package Medium =
          Buildings.Media.Water)
      annotation (Placement(transformation(extent={{-18,-74},{2,-54}})));
    Buildings.Fluid.Sensors.Temperature senTem(redeclare package Medium =
          Buildings.Media.Water)
      annotation (Placement(transformation(extent={{82,-44},{102,-24}})));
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
          origin={10,-16})));
    Modelica.Blocks.Sources.Step step6(
      height=1,
      offset=0,
      startTime=3600)
      annotation (Placement(transformation(extent={{-42,-30},{-22,-10}})));
    Buildings.Fluid.Sources.Boundary_pT bou(
      redeclare package Medium = Buildings.Media.Water,
      p=150000,
      nPorts=1)
      annotation (Placement(transformation(extent={{30,82},{50,102}})));
    Component.Loadpipe.Load2 load(T_trans=90) annotation (Placement(transformation(extent={{42,-84},{62,-64}})));
    Modelica.Blocks.Sources.IntegerExpression integerExpression(y=4)
      annotation (Placement(transformation(extent={{-104,136},{-84,156}})));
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
            22.14},{10,22.14},{10,-6}},
                                      color={0,127,255}));
    connect(step6.y, val.y) annotation (Line(points={{-21,-20},{-10,-20},{-10,
            -16},{-2,-16}}, color={0,0,127}));
    connect(bou.ports[1], singleChiller.port_a) annotation (Line(points={{50,92},{
            54,92},{54,68.94},{-4,68.94}},    color={0,127,255}));
    connect(val.port_b, load.port_a) annotation (Line(points={{10,-26},{10,
            -78},{34,-78},{34,-74},{42,-74}},
                                     color={0,127,255}));
    connect(senTem2.port, load.port_a) annotation (Line(points={{-8,-74},{-8,
            -76},{34,-76},{34,-74},{42,-74}},
                                         color={0,127,255}));
    connect(senTem.port, load.port_b)
      annotation (Line(points={{92,-44},{92,-74},{62,-74}}, color={0,127,255}));
    connect(singleChiller.port_a, load.port_b) annotation (Line(points={{-4,
            68.94},{66,68.94},{66,-74},{62,-74}},
                                          color={0,127,255}));
    connect(combiTimeTable.y[7], load.CoolingLoad) annotation (Line(points={{46,
            -23.4},{46,-60},{52,-60},{52,-66.2}},
                                           color={0,0,127}));
    connect(integerExpression.y, singleChiller.n) annotation (Line(points={{
            -83,146},{-80,146},{-80,94},{-81.7,94},{-81.7,85.32}}, color={255,
            127,0}));
    annotation (
      Icon(coordinateSystem(preserveAspectRatio=false)),
      Diagram(coordinateSystem(preserveAspectRatio=false)),
      experiment(StopTime=7200, __Dymola_Algorithm="Dassl"));
  end Test_MultipleChiller;

  model Test_User
    Component.User.User_4pipe_Load user(dp_nominal=50000) annotation (Placement(transformation(extent={{-38,-38},{32,28}})));
    Buildings.Fluid.Sources.Boundary_pT bou(
      redeclare package Medium = Buildings.Media.Water,
      p=99999.99999999999*(0.4 + 1),
      T=298.15,
      nPorts=1) annotation (Placement(transformation(extent={{-82,-12},{-62,8}})));
    Buildings.Fluid.Sources.Boundary_pT bou1(
      redeclare package Medium = Buildings.Media.Water,
      p=100000,
      nPorts=1) annotation (Placement(transformation(extent={{88,-14},{68,6}})));
    Modelica.Blocks.Sources.CombiTimeTable combiTimeTable1(table=[0,1000; 1000,1000; 1000,800; 2000,800])
      annotation (Placement(transformation(extent={{-82,28},{-62,48}})));
    Modelica.Blocks.Sources.RealExpression realExpression(y=4) annotation (Placement(transformation(extent={{-82,8},{-62,28}})));
  equation
    connect(bou.ports[1], user.port_a) annotation (Line(points={{-62,-2},{-62,-5},{-38,-5}},       color={0,127,255}));
    connect(bou1.ports[1], user.port_b) annotation (Line(points={{68,-4},{40,-4},{40,-5},{32,-5}}, color={0,127,255}));
    connect(combiTimeTable1.y[1], user.Load) annotation (Line(points={{-61,38},{-48,38},{-48,5.89},{-38.35,5.89}},   color={0,0,127}));
    connect(realExpression.y, user.n) annotation (Line(points={{-61,18},{-46,18},{-46,16.45},{-38.35,16.45}}, color={0,0,127}));
    annotation (
      Icon(coordinateSystem(preserveAspectRatio=false)),
      Diagram(coordinateSystem(preserveAspectRatio=false)),
      experiment(
        StopTime=2000,
        Interval=1,
        __Dymola_Algorithm="Dassl"));
  end Test_User;

  model User_chillers
    //component
    Component.Chiller.SingleChiller2 singleChiller annotation (Placement(transformation(extent={{-186,64},{-130,102}})));

    Buildings.Fluid.Sources.Boundary_pT bou(
      redeclare package Medium = Buildings.Media.Water,
      p=100000,
      nPorts=6)
      annotation (Placement(transformation(extent={{150,72},{130,92}})));
    Buildings.Fluid.MixingVolumes.MixingVolume
                                        vol( redeclare package Medium =
          Buildings.Media.Water,
      m_flow_nominal=296*2,
      V=0.01,                    nPorts=5)
      annotation (Placement(transformation(extent={{-150,-174},{-130,-154}})));
    Component.Chiller.SingleChiller2 singleChiller1 annotation (Placement(transformation(extent={{-186,16},{-130,54}})));
    Component.User.User_4pipe_Load user(m_flow_nominal=296, dp_nominal(displayUnit="kPa") = 380000)
      annotation (Placement(transformation(extent={{16,-128},{74,-94}})));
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
    Modelica.Blocks.Sources.RealExpression realExpression(y=4*800)
      annotation (Placement(transformation(extent={{-30,-30},{-10,-10}})));
    Modelica.Blocks.Sources.RealExpression realExpression1(y=4) annotation (Placement(transformation(extent={{-28,-92},{-8,-72}})));
  equation
    connect(singleChiller.port_a,bou. ports[1]) annotation (Line(points={{-129.689,97.06},{124,97.06},{124,66},{130,66},{130,85.3333}},
          color={0,127,255}));
    connect(singleChiller.port_b, vol.ports[1])
      annotation (Line(points={{-129.689,75.4},{-129.689,16},{-143.2,16},{-143.2,-174}}, color={0,127,255}));
    connect(user.port_a, vol.ports[2])
      annotation (Line(points={{16,-111},{-122,-111},{-122,-180},{-141.6,-180},{-141.6,-174}}, color={0,127,255}));
    connect(user.port_b,bou. ports[3]) annotation (Line(points={{74,-111},{130,-111},{130,82.6667}},            color={0,127,255}));
    connect(singleChiller1.port_a,bou. ports[4])
      annotation (Line(points={{-129.689,49.06},{146,49.06},{146,60},{130,60},{130,81.3333}},
                                                                                         color={0,127,255}));
    connect(singleChiller1.port_b, vol.ports[3])
      annotation (Line(points={{-129.689,27.4},{-129.689,14.7},{-140,14.7},{-140,-174}}, color={0,127,255}));
    connect(singleChiller2.port_a,bou. ports[5])
      annotation (Line(points={{-131.689,-0.94},{-139.711,-0.94},{-139.711,80},{130,80}},         color={0,127,255}));
    connect(singleChiller2.port_b, vol.ports[4])
      annotation (Line(points={{-131.689,-22.6},{-124,-22.6},{-124,-78},{-138.4,-78},{-138.4,-174}}, color={0,127,255}));
    connect(singleChiller3.port_b, vol.ports[5])
      annotation (Line(points={{-131.689,-72.6},{-124,-72.6},{-124,-78},{-136.8,-78},{-136.8,-174}}, color={0,127,255}));
    connect(singleChiller3.port_a,bou. ports[6])
      annotation (Line(points={{-131.689,-50.94},{-139.711,-50.94},{-139.711,78.6667},{130,78.6667}},
                                                                                                    color={0,127,255}));

    //connector
    connect(step.y, singleChiller.Tset) annotation (Line(points={{-219,120},{-219,118},{-192,118},{-192,90.22},{-186,90.22}}, color={0,0,127}));
    connect(step1.y, singleChiller.fan_Spd) annotation (Line(points={{-219,90},{-196,90},{-196,86.8},{-186,86.8}}, color={0,0,127}));
    connect(singleChiller.Twb, step2.y) annotation (Line(points={{-186,83},{-214,83},{-214,58},{-221,58}}, color={0,0,127}));
    connect(singleChiller.controlValve_opening, step3.y)
      annotation (Line(points={{-186,79.2},{-212,79.2},{-212,28},{-221,28}}, color={0,0,127}));
    connect(booleanExpression.y, singleChiller.u) annotation (Line(points={{-221,10},{-192,10},{-192,76.16},{-186,76.16}}, color={255,0,255}));
    connect(singleChiller.coolingWaterPump_Spd, step5.y)
      annotation (Line(points={{-186,72.74},{-194,72.74},{-194,-12},{-221,-12}}, color={0,0,127}));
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

    connect(realExpression.y,user.Load)
      annotation (Line(points={{-9,-20},{2,-20},{2,-26},{0,-26},{0,-105.39},{15.71,-105.39}},
                                                                                            color={0,0,127}));
    connect(realExpression1.y, user.n) annotation (Line(points={{-7,-82},{0,-82},{0,-99.95},{15.71,-99.95}}, color={0,0,127}));
    annotation (
      Icon(coordinateSystem(preserveAspectRatio=false, extent={{-200,-200},{200,100}})),
      Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-200,-200},{200,100}})),
      experiment(StopTime=7200, __Dymola_Algorithm="Dassl"),
      Icon(coordinateSystem(preserveAspectRatio=false, extent={{-200,-100},{200,100}})),
      Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-200,-100},{200,100}})),
      experiment(StopTime=7200, __Dymola_Algorithm="Dassl"));
  end User_chillers;

  package CoolingTowerTest
    model VaryFanSpeed "冷却塔模型"
      Buildings.Fluid.HeatExchangers.CoolingTowers.Merkel merkel(
        redeclare package Medium = Buildings.Media.Water,
        allowFlowReversal=false,
        m_flow_nominal=296.4,
        dp_nominal(displayUnit="kPa") = 60000,
        TWatIn_nominal=311.15,
        TWatOut_nominal=305.15,
        fraPFan_nominal=75/0.2667,
        PFan_nominal=75e3,
        fanRelPow(r_V={0,0.401,0.604,0.769,0.793,0.909,1}, r_P={0,0.401^3,0.604^3,0.769^3,0.793^3,0.909^3,1}),
        redeclare Buildings.Fluid.HeatExchangers.CoolingTowers.Data.UAMerkel
          UACor)
        annotation (Placement(transformation(extent={{-34,-54},{46,24}})));
      Buildings.Fluid.Sources.MassFlowSource_T boundary1(
        redeclare package Medium = Buildings.Media.Water,
        m_flow=294.4,
        T=311.15,
        nPorts=2)
        annotation (Placement(transformation(extent={{-94,-28},{-74,-8}})));
      Buildings.Fluid.Sensors.Temperature senTem(redeclare package Medium =
            Buildings.Media.Water)
        annotation (Placement(transformation(extent={{-62,-58},{-42,-38}})));
      Buildings.Fluid.Sensors.Temperature senTem1(redeclare package Medium =
            Buildings.Media.Water)
        annotation (Placement(transformation(extent={{16,68},{36,88}})));
      Buildings.Fluid.Sources.Boundary_pT bou1(redeclare package Medium =
            Buildings.Media.Water, nPorts=1)
        annotation (Placement(transformation(extent={{40,44},{60,64}})));
      Modelica.Blocks.Sources.RealExpression realExpression(y=28 + 273.15)
        annotation (Placement(transformation(extent={{-154,-10},{-134,10}})));
      Modelica.Blocks.Sources.CombiTimeTable combiTimeTable(table=[0.0,10; 1000,10; 1000,20; 2000,20; 2000,30; 3000,30; 3000,40; 4000,40;
            4000,50; 5000,50]) annotation (Placement(transformation(extent={{-154,30},{-134,50}})));
      Modelica.Blocks.Math.Gain gain(k=1/50) annotation (Placement(transformation(extent={{-106,30},{-86,50}})));
    equation
      connect(boundary1.ports[1], merkel.port_a) annotation (Line(points={{-74,-16},{-70,-16},{-70,-15},{-34,-15}},
                                                   color={0,127,255}));
      connect(senTem.port, boundary1.ports[2]) annotation (Line(points={{-52,-58},{-52,-60},{-68,-60},{-68,-20},{-74,-20}},
                                                             color={0,127,255}));
      connect(bou1.ports[1], merkel.port_b) annotation (Line(points={{60,54},{64,54},{64,-15},{46,-15}},
                                         color={0,127,255}));
      connect(senTem1.port, merkel.port_b) annotation (Line(points={{26,68},{26,30},{64,30},{64,-15},{46,-15}},
                                              color={0,127,255}));
      connect(realExpression.y, merkel.TAir) annotation (Line(points={{-133,0},{-54,0},{-54,-10},{-42,-10},{-42,0.6}}, color={0,0,127}));
      connect(combiTimeTable.y[1], gain.u) annotation (Line(points={{-133,40},{-108,40}}, color={0,0,127}));
      connect(gain.y, merkel.y) annotation (Line(points={{-85,40},{-56,40},{-56,16.2},{-42,16.2}}, color={0,0,127}));
      annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
            coordinateSystem(preserveAspectRatio=false)),
        experiment(
          StopTime=5000,
          Interval=1,
          Tolerance=1e-05,
          __Dymola_Algorithm="Cvode"));
    end VaryFanSpeed;

    model VaryTin "改变进水温度"
      Buildings.Fluid.HeatExchangers.CoolingTowers.Merkel merkel(
        redeclare package Medium = Buildings.Media.Water,
        allowFlowReversal=false,
        m_flow_nominal=296.4,
        dp_nominal(displayUnit="kPa") = 60000,
        TWatIn_nominal=311.15,
        TWatOut_nominal=305.15,
        redeclare Buildings.Fluid.HeatExchangers.CoolingTowers.Data.UAMerkel
          UACor)
        annotation (Placement(transformation(extent={{-34,-54},{46,24}})));
      Buildings.Fluid.Sources.MassFlowSource_T boundary1(
        redeclare package Medium = Buildings.Media.Water,
        m_flow=294.4,
        T=311.15,
        nPorts=2)
        annotation (Placement(transformation(extent={{-94,-28},{-74,-8}})));
      Buildings.Fluid.Sensors.Temperature senTem(redeclare package Medium =
            Buildings.Media.Water)
        annotation (Placement(transformation(extent={{-62,-58},{-42,-38}})));
      Buildings.Fluid.Sensors.Temperature senTem1(redeclare package Medium =
            Buildings.Media.Water)
        annotation (Placement(transformation(extent={{16,68},{36,88}})));
      Buildings.Fluid.Sources.Boundary_pT bou1(redeclare package Medium =
            Buildings.Media.Water, nPorts=1)
        annotation (Placement(transformation(extent={{40,44},{60,64}})));
      Modelica.Blocks.Sources.RealExpression realExpression(y=50) annotation (Placement(transformation(extent={{-154,-10},{-134,10}})));
      Modelica.Blocks.Sources.CombiTimeTable combiTimeTable(table=[0.0,28; 1000,28; 1000,27; 2000,27; 2000,26; 3000,26; 3000,25; 4000,25;
            4000,24; 5000,24]) annotation (Placement(transformation(extent={{-140,-34},{-120,-14}})));
      Modelica.Blocks.Math.Gain gain(k=1/50) annotation (Placement(transformation(extent={{-106,30},{-86,50}})));
      Modelica.Blocks.Math.Add add annotation (Placement(transformation(extent={{-110,-38},{-94,-22}})));
      Modelica.Blocks.Sources.RealExpression realExpression1(y=273.15)
                                                                  annotation (Placement(transformation(extent={{-142,-60},{-122,-40}})));
    equation
      connect(boundary1.ports[1], merkel.port_a) annotation (Line(points={{-74,-16},{-70,-16},{-70,-15},{-34,-15}},
                                                   color={0,127,255}));
      connect(senTem.port, boundary1.ports[2]) annotation (Line(points={{-52,-58},{-52,-60},{-68,-60},{-68,-20},{-74,-20}},
                                                             color={0,127,255}));
      connect(bou1.ports[1], merkel.port_b) annotation (Line(points={{60,54},{64,54},{64,-15},{46,-15}},
                                         color={0,127,255}));
      connect(senTem1.port, merkel.port_b) annotation (Line(points={{26,68},{26,30},{64,30},{64,-15},{46,-15}},
                                              color={0,127,255}));
      connect(gain.y, merkel.y) annotation (Line(points={{-85,40},{-56,40},{-56,16.2},{-42,16.2}}, color={0,0,127}));
      connect(realExpression.y, gain.u) annotation (Line(points={{-133,0},{-120,0},{-120,40},{-108,40}}, color={0,0,127}));
      connect(combiTimeTable.y[1], add.u1) annotation (Line(points={{-119,-24},{-119,-25.2},{-111.6,-25.2}}, color={0,0,127}));
      connect(add.y, merkel.TAir)
        annotation (Line(points={{-93.2,-30},{-92,-30},{-92,-34},{-60,-34},{-60,-12},{-42,-12},{-42,0.6}}, color={0,0,127}));
      connect(realExpression1.y, add.u2) annotation (Line(points={{-121,-50},{-116,-50},{-116,-34.8},{-111.6,-34.8}}, color={0,0,127}));
      annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
            coordinateSystem(preserveAspectRatio=false)),
        experiment(
          StopTime=5000,
          Interval=1,
          __Dymola_Algorithm="Dassl"));
    end VaryTin;

    model Varym_flow "改变进水温度"
      Buildings.Fluid.HeatExchangers.CoolingTowers.Merkel merkel(
        redeclare package Medium = Buildings.Media.Water,
        allowFlowReversal=false,
        m_flow_nominal=296.4,
        dp_nominal(displayUnit="kPa") = 60000,
        p_start=100000,
        TWatIn_nominal=311.15,
        TWatOut_nominal=305.15,
        redeclare Buildings.Fluid.HeatExchangers.CoolingTowers.Data.UAMerkel
          UACor)
        annotation (Placement(transformation(extent={{-34,-54},{46,24}})));
      Buildings.Fluid.Sources.MassFlowSource_T boundary1(
        redeclare package Medium = Buildings.Media.Water,
        use_m_flow_in=true,
        m_flow=294.4,
        T=311.15,
        nPorts=1)
        annotation (Placement(transformation(extent={{-94,-28},{-74,-8}})));
      Buildings.Fluid.Sources.Boundary_pT bou1(redeclare package Medium =
            Buildings.Media.Water, nPorts=1)
        annotation (Placement(transformation(extent={{40,44},{60,64}})));
      Modelica.Blocks.Sources.RealExpression realExpression(y=50) annotation (Placement(transformation(extent={{-140,20},{-120,40}})));
      Modelica.Blocks.Sources.CombiTimeTable combiTimeTable(table=[0.0,330; 1000,330; 1000,320; 2000,320; 2000,310; 3000,310; 3000,300; 4000,
            300; 4000,290; 5000,290]) annotation (Placement(transformation(extent={{-140,-20},{-120,0}})));
      Modelica.Blocks.Math.Gain gain(k=1/50) annotation (Placement(transformation(extent={{-106,20},{-86,40}})));
      Modelica.Blocks.Sources.RealExpression realExpression1(y=28 + 273.15)
                                                                   annotation (Placement(transformation(extent={{-108,-4},{-88,16}})));
    equation
      connect(boundary1.ports[1], merkel.port_a) annotation (Line(points={{-74,-18},{-70,-18},{-70,-15},{-34,-15}},
                                                   color={0,127,255}));
      connect(bou1.ports[1], merkel.port_b) annotation (Line(points={{60,54},{64,54},{64,-15},{46,-15}},
                                         color={0,127,255}));
      connect(gain.y, merkel.y) annotation (Line(points={{-85,30},{-42,30},{-42,16.2}},            color={0,0,127}));
      connect(realExpression.y, gain.u) annotation (Line(points={{-119,30},{-108,30}}, color={0,0,127}));
      connect(combiTimeTable.y[1], boundary1.m_flow_in) annotation (Line(points={{-119,-10},{-96,-10}}, color={0,0,127}));
      connect(merkel.TAir, realExpression1.y) annotation (Line(points={{-42,0.6},{-42,2},{-68,2},{-68,6},{-87,6}},     color={0,0,127}));
      annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
            coordinateSystem(preserveAspectRatio=false)),
        experiment(
          StopTime=5000,
          Interval=1,
          __Dymola_Algorithm="Dassl"));
    end Varym_flow;
  end CoolingTowerTest;

  package ChillerTest

    model ElectricEIR "Test model for chiller electric EIR"
      extends Modelica.Icons.Example;
      extends Buildings.Fluid.Chillers.Examples.BaseClasses.PartialElectric(
          P_nominal=-per.QEva_flow_nominal/per.COP_nominal,
          mEva_flow_nominal=per.mEva_flow_nominal,
          mCon_flow_nominal=per.mCon_flow_nominal,
        sou1(nPorts=1),
        sou2(nPorts=1));

      Buildings.Fluid.Chillers.ElectricEIR chi(
           redeclare package Medium1 = Medium1,
           redeclare package Medium2 = Medium2,
           per=per,
           energyDynamics=Modelica.Fluid.Types.Dynamics.FixedInitial,
           dp1_nominal=6000,
           dp2_nominal=6000) "Chiller model"
        annotation (Placement(transformation(extent={{0,0},{20,20}})));

    equation
      connect(sou1.ports[1], chi.port_a1) annotation (Line(
          points={{-40,16},{0,16}},
          color={0,127,255},
          smooth=Smooth.None));
      connect(chi.port_b1, res1.port_a) annotation (Line(
          points={{20,16},{26,16},{26,40},{32,40}},
          color={0,127,255},
          smooth=Smooth.None));
      connect(sou2.ports[1], chi.port_a2) annotation (Line(
          points={{40,4},{20,4}},
          color={0,127,255},
          smooth=Smooth.None));
      connect(chi.port_b2, res2.port_a) annotation (Line(
          points={{0,4},{-10,4},{-10,-20},{-20,-20}},
          color={0,127,255},
          smooth=Smooth.None));
      connect(chi.on, greaterThreshold.y) annotation (Line(
          points={{-2,13},{-10,13},{-10,90},{-19,90}},
          color={255,0,255},
          smooth=Smooth.None));
      connect(chi.TSet, TSet.y) annotation (Line(
          points={{-2,7},{-30,7},{-30,60},{-59,60}},
          color={0,0,127},
          smooth=Smooth.None));
      annotation (
    experiment(Tolerance=1e-6, StopTime=14400),
    __Dymola_Commands(file="modelica://Buildings/Resources/Scripts/Dymola/Fluid/Chillers/Examples/ElectricEIR.mos"
            "Simulate and plot"),
        Documentation(info="<html>
<p>
Example that simulates a chiller whose efficiency is computed based on the
condenser entering and evaporator leaving fluid temperature.
A bicubic polynomial is used to compute the chiller part load performance.
</p>
</html>",     revisions="<html>
<ul>
<li>
October 13, 2008, by Brandon Hencey:<br/>
First implementation.
</li>
</ul>
</html>"));
    end ElectricEIR;
  end ChillerTest;
end Component_Test;
