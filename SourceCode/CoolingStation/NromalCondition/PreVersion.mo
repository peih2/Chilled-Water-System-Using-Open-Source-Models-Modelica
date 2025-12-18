within CoolingStation.NromalCondition;
package PreVersion
  model NormalCondition
    System.Coolingstation_FMU coolingStation annotation (Placement(transformation(extent={{-22,-36},{60,52}})));
    Modelica.Blocks.Sources.RealExpression Twb(y=18 + 273.15) "K" annotation (Placement(transformation(extent={{-50,34},{-30,54}})));
    Modelica.Blocks.Sources.RealExpression n(y=4) annotation (Placement(transformation(extent={{-50,22},{-30,42}})));
    Modelica.Blocks.Sources.RealExpression Act(y=4) "delT" annotation (Placement(transformation(extent={{-52,-46},{-32,-26}})));
    Modelica.Blocks.Sources.CombiTimeTable combiTimeTable(table=[0,36.8,0.57,0,731,63,5,1160; 3600,36.8,0.57,0,731,63,5,1160; 7200,36.8,0.57,
          0,731,63,5,1160; 10800,36.8,0.57,0,731,63,5,1160; 14400,36.8,0.57,0,731,63,5,1160; 18000,36.8,0.57,0,731,63,5,1160; 21600,36.8,0.57,
          0,731,63,5,1160; 25200,36.8,0.57,0,731,63,5,1160; 28800,36.8,0.57,0,731,63,5,1160; 32400,36.8,0.57,0,731,63,5,1160; 36000,36.8,0.57,
          0,731,63,5,1160; 39600,36.8,0.57,0,731,63,5,1160; 43200,36.8,0.57,0,731,63,5,1160; 46800,36.8,0.57,0,731,63,5,1160; 50400,36.8,0.57,
          0,731,63,5,1160; 54000,36.8,0.57,0,731,63,5,1160; 57600,36.8,0.57,0,731,63,5,1160; 61200,36.8,0.57,0,731,63,5,1160; 64800,36.8,0.57,
          0,731,63,5,1160; 68400,36.8,0.57,0,731,63,5,1160; 72000,36.8,0.57,0,731,63,5,1160; 75600,36.8,0.57,0,731,63,5,1160; 79200,36.8,0.57,
          0,731,63,5,1160; 82800,36.8,0.57,0,731,63,5,1160; 86400,36.8,0.57,0,731,63,5,1160; 90000,36.8,0.57,0,731,63,5,1160; 93600,36.8,0.57,
          0,731,63,5,1160; 97200,36.8,0.57,0,731,63,5,1160; 100800,36.8,0.57,0,731,63,5,1160; 104400,36.8,0.57,0,731,63,5,1160; 108000,36.8,
          0.57,0,731,63,5,1160; 111600,36.8,0.57,0,731,63,5,1160; 115200,36.8,0.57,0,731,63,5,1160; 118800,36.8,0.57,0,731,63,5,1160; 122400,
          36.8,0.57,0,731,63,5,1160; 126000,36.8,0.57,0,731,63,5,1160; 129600,36.8,0.57,0,731,63,5,1160; 133200,36.8,0.57,0,731,63,5,1160;
          136800,36.8,0.57,0,731,63,5,1160; 140400,36.8,0.57,0,731,63,5,1160; 144000,36.8,0.57,0,731,63,5,1160; 147600,36.8,0.57,0,731,63,5,
          1160; 151200,36.8,0.57,0,731,63,5,1160; 154800,36.8,0.57,0,731,63,5,1160; 158400,36.8,0.57,0,731,63,5,1160; 162000,36.8,0.57,0,731,
          63,5,1160; 165600,36.8,0.57,0,731,63,5,1160; 169200,36.8,0.57,0,731,63,5,1160])
      "Time\t1OAT\t2RH\t3SkyCover\t4SolDirNorm\t5SolDifHori\t6nPeople\t7EquipGain/Load"
      annotation (Placement(transformation(extent={{-96,60},{-76,80}})));
    Modelica.Blocks.Sources.RealExpression pump2_spd(y=40) "rpm" annotation (Placement(transformation(extent={{-50,-12},{-30,8}})));
    Modelica.Blocks.Sources.RealExpression Ap(y=4) "delT" annotation (Placement(transformation(extent={{-52,-60},{-32,-40}})));
    Modelica.Blocks.Sources.RealExpression pump_spd(y=40) "rpm" annotation (Placement(transformation(extent={{-50,0},{-30,20}})));
    Modelica.Blocks.Sources.RealExpression x(y=1) annotation (Placement(transformation(extent={{-50,10},{-30,30}})));
    Component.PIDcontroller.SimplePI simplePI(
      k=-0.02,
      Ti=20,
      stopTime=100000,
      setPoint=290,
      startOutput=0.5,
      measurement=coolingStation.T_ct) annotation (Placement(transformation(extent={{-138,-4},{-108,30}})));
    Modelica.Blocks.Math.Gain gain(k=50) annotation (Placement(transformation(extent={{-96,4},{-76,24}})));
    Modelica.Blocks.Sources.RealExpression Twb1(y=7 + 273.15) "K" annotation (Placement(transformation(extent={{-50,58},{-30,78}})));
    Modelica.Blocks.Sources.Step step1(
      height=0,
      offset=1,
      startTime=3600)
      annotation (Placement(transformation(extent={{-92,-28},{-72,-8}})));
  equation
    connect(Twb.y, coolingStation.Twb) annotation (Line(points={{-29,44},{-26,44},{-26,42.1},{-19.3548,42.1}}, color={0,0,127}));
    connect(coolingStation.n, n.y) annotation (Line(points={{-19.3548,31.1},{-19.3548,32},{-29,32}}, color={0,0,127}));
    connect(coolingStation.Act, Act.y) annotation (Line(points={{-19.3548,-35.45},{-31,-36}}, color={0,0,127}));
    connect(combiTimeTable.y[7], coolingStation.Load) annotation (Line(points={{-75,70},{-68,70},{-68,-58},{-19.3548,-58}}, color={0,0,127}));
    connect(coolingStation.pump2_Spd, pump2_spd.y) annotation (Line(points={{-19.3548,-1.35},{-29,-2}}, color={0,0,127}));
    connect(Ap.y, coolingStation.Ap)
      annotation (Line(points={{-31,-50},{-26,-50},{-26,-66},{-12,-66},{-12,-47},{-19.3548,-47}}, color={0,0,127}));
    connect(pump_spd.y, coolingStation.pump_Spd) annotation (Line(points={{-29,10},{-19.3548,9.1}}, color={0,0,127}));
    connect(x.y, coolingStation.x) annotation (Line(points={{-29,20},{-29,20.1},{-19.3548,20.1}}, color={0,0,127}));
    connect(simplePI.y, gain.u) annotation (Line(points={{-109.5,13},{-103.75,13},{-103.75,14},{-98,14}}, color={0,0,127}));
    connect(gain.y, coolingStation.fan_rpm)
      annotation (Line(points={{-75,14},{-56,14},{-56,-12},{-24,-12},{-24,-12.9},{-19.3548,-12.9}}, color={0,0,127}));
    connect(coolingStation.Tchws_set, Twb1.y) annotation (Line(points={{-19.0903,65.75},{-24,65.75},{-24,68},{-29,68}}, color={0,0,127}));
    connect(step1.y, coolingStation.controlValveOpening)
      annotation (Line(points={{-71,-18},{-28,-18},{-28,-23.9},{-19.3548,-23.9}}, color={0,0,127}));
    annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(coordinateSystem(preserveAspectRatio=false)));
  end NormalCondition;
end PreVersion;
