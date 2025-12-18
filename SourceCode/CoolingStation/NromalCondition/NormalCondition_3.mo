within CoolingStation.NromalCondition;
model NormalCondition_3 "冷却水泵和风扇联合控制"
  System.Base.Coolingstation_oneCircuit_Tref
                            coolingStation annotation (Placement(transformation(extent={{10,-36},{92,52}})));
  Modelica.Blocks.Sources.RealExpression Twb(y=25 + 273.15) "K" annotation (Placement(transformation(extent={{-50,34},{-30,54}})));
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
  Modelica.Blocks.Sources.RealExpression pump2_spd(y=50) "rpm" annotation (Placement(transformation(extent={{-50,-12},{-30,8}})));
  Modelica.Blocks.Sources.RealExpression Ap(y=4) "delT" annotation (Placement(transformation(extent={{-52,-60},{-32,-40}})));
  Modelica.Blocks.Sources.RealExpression x(y=0) annotation (Placement(transformation(extent={{-50,10},{-30,30}})));
  Component.PIDcontroller.SimplePI simplePI(
    k=0.02,
    Ti=10,
    stopTime=100000,
    setPoint=273.15 + 32,
    startOutput=0.5,
    measurement=coolingStation.T_ct) annotation (Placement(transformation(extent={{-154,-6},{-124,28}})));
  Modelica.Blocks.Math.Gain gain(k=50) annotation (Placement(transformation(extent={{-96,4},{-76,24}})));
  Modelica.Blocks.Sources.RealExpression Twb1(y=7 + 273.15) "K" annotation (Placement(transformation(extent={{-50,58},{-30,78}})));
  Modelica.Blocks.Sources.Step step1(
    height=0,
    offset=1,
    startTime=3600)
    annotation (Placement(transformation(extent={{-74,-40},{-54,-20}})));
  Component.PIDcontroller.SimplePI simplePI1(
    k=0.5,
    Ti=20,
    stopTime=100000,
    setPoint=6.7,
    startOutput=0.5,
    measurement=coolingStation.delta_Tcws)
                                     annotation (Placement(transformation(extent={{-154,-52},{-124,-18}})));
  Modelica.Blocks.Math.Gain gain1(k=50)
                                       annotation (Placement(transformation(extent={{-112,-44},{-92,-24}})));
equation
  connect(Twb.y, coolingStation.Twb) annotation (Line(points={{-29,44},{-16,44},{-16,53.3538},{-6.4,53.3538}},
                                                                                                             color={0,0,127}));
  connect(coolingStation.Act, Act.y) annotation (Line(points={{-6.4,-42.0923},{-26,-42.0923},{-26,-36},{-31,-36}},
                                                                                            color={0,0,127}));
  connect(coolingStation.pump2_Spd, pump2_spd.y) annotation (Line(points={{-6.4,-0.123077},{-6.4,-2},{-29,-2}},
                                                                                                      color={0,0,127}));
  connect(Ap.y, coolingStation.Ap)
    annotation (Line(points={{-31,-50},{-16,-50},{-16,-56.3077},{-6.4,-56.3077}},               color={0,0,127}));
  connect(x.y, coolingStation.x) annotation (Line(points={{-29,20},{-16,20},{-16,26.2769},{-6.4,26.2769}},
                                                                                                color={0,0,127}));
  connect(simplePI.y, gain.u) annotation (Line(points={{-125.5,11},{-104,11},{-104,14},{-98,14}},       color={0,0,127}));
  connect(gain.y, coolingStation.fan_rpm)
    annotation (Line(points={{-75,14},{-56,14},{-56,-16},{-14,-16},{-14,-14.3385},{-6.4,-14.3385}},
                                                                                                  color={0,0,127}));
  connect(coolingStation.Tchws_set, Twb1.y) annotation (Line(points={{-5.99,82.4615},{4,82.4615},{4,92},{-22,92},{-22,68},{-29,68}},
                                                                                                                      color={0,0,127}));
  connect(step1.y, coolingStation.controlValveOpening)
    annotation (Line(points={{-53,-30},{-16,-30},{-16,-27.8769},{-6.4,-27.8769}},
                                                                                color={0,0,127}));
  connect(simplePI1.y, gain1.u) annotation (Line(points={{-125.5,-35},{-119.75,-35},{-119.75,-34},{-114,-34}}, color={0,0,127}));
  connect(coolingStation.pump_Spd, gain1.y)
    annotation (Line(points={{-6.4,12.7385},{-40,12.7385},{-40,12},{-74,12},{-74,-34},{-91,-34}}, color={0,0,127}));
  annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(coordinateSystem(preserveAspectRatio=false)));
end NormalCondition_3;
