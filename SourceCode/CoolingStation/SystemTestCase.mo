within CoolingStation;
package SystemTestCase

  package Control

    package CoolingConditioon "x=0,制冷模式"
      model Case1_fanspd_Tct "风扇转速出水温度控制"
          extends Modelica.Icons.Example;
          parameter Real Tct_set=32;
          parameter Real Twb_set=24;
        System.Base.Coolingstation_1Circuit_sum coolingStation annotation (Placement(transformation(extent={{10,-36},{92,52}})));
        Modelica.Blocks.Sources.RealExpression Twb(y=Twb_set + 273.15)
                                                                  "K，室外湿球温度"
                                                                      annotation (Placement(transformation(extent={{-50,44},{-30,64}})));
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
        Modelica.Blocks.Sources.RealExpression pump_spd(y=50) "rpm" annotation (Placement(transformation(extent={{-50,0},{-30,20}})));
        Modelica.Blocks.Sources.RealExpression x(y=0) annotation (Placement(transformation(extent={{-50,10},{-30,30}})));
        Component.PIDcontroller.SimplePI simplePI(
          k=0.02,
          Ti=10,
          stopTime=100000,
          setPoint=Tct_set + 273.15,
          startOutput=0.5,
          measurement=coolingStation.T_ct) annotation (Placement(transformation(extent={{-138,-4},{-108,30}})));
        Modelica.Blocks.Math.Gain gain(k=50) annotation (Placement(transformation(extent={{-96,4},{-76,24}})));
        Modelica.Blocks.Sources.RealExpression T(y=7 + 273.15)
          "冷冻水出水温度设定值"
          annotation (Placement(transformation(extent={{-50,58},{-30,78}})));
        Modelica.Blocks.Sources.Step step1(
          height=0,
          offset=1,
          startTime=3600)
          annotation (Placement(transformation(extent={{-92,-28},{-72,-8}})));
      equation
        connect(Twb.y, coolingStation.Twb) annotation (Line(points={{-29,54},{
                -8.22222,53.3538}},                                                                                color={0,0,127}));
        connect(coolingStation.Act, Act.y) annotation (Line(points={{-8.22222,-42.0923},{-26,-42.0923},{-26,-36},{-31,-36}},
                                                                                                  color={0,0,127}));
        connect(coolingStation.pump2_Spd, pump2_spd.y) annotation (Line(points={{-8.22222,-0.123077},{-8.22222,-2},{-29,-2}},
                                                                                                            color={0,0,127}));
        connect(Ap.y, coolingStation.Ap)
          annotation (Line(points={{-31,-50},{-16,-50},{-16,-56.3077},{-8.22222,-56.3077}},           color={0,0,127}));
        connect(pump_spd.y, coolingStation.pump_Spd) annotation (Line(points={{-29,10},
                {-14,10},{-14,12.7385},{-8.22222,12.7385}},                                             color={0,0,127}));
        connect(x.y, coolingStation.x) annotation (Line(points={{-29,20},{-16,
                20},{-16,26.2769},{-8.22222,26.2769}},                                                color={0,0,127}));
        connect(simplePI.y, gain.u) annotation (Line(points={{-109.5,13},{-103.75,13},{-103.75,14},{-98,14}}, color={0,0,127}));
        connect(gain.y, coolingStation.fan_rpm)
          annotation (Line(points={{-75,14},{-56,14},{-56,-16},{-14,-16},{-14,
                -14.3385},{-8.22222,-14.3385}},                                                         color={0,0,127}));
        connect(coolingStation.Tchws_set, T.y) annotation (Line(points={{
                -7.76667,82.4615},{-8,82.4615},{-8,82},{-22,82},{-22,68},{-29,
                68}}, color={0,0,127}));
        connect(step1.y, coolingStation.controlValveOpening)
          annotation (Line(points={{-71,-18},{-16,-18},{-16,-27.8769},{-8.22222,
                -27.8769}},                                                           color={0,0,127}));
        annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(coordinateSystem(preserveAspectRatio=false)),
          experiment(StopTime=1000, __Dymola_Algorithm="Dassl"));
      end Case1_fanspd_Tct;

      model Case2_pumpspd_deltaT "冷却水泵温差控制"
          extends Modelica.Icons.Example;
        System.Base.Coolingstation_1Circuit_sum coolingStation annotation (Placement(transformation(extent={{10,-36},{92,52}})));
        Modelica.Blocks.Sources.RealExpression Act(y=4) "delT" annotation (Placement(transformation(extent={{-48,-50},{-28,-30}})));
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
        Modelica.Blocks.Sources.RealExpression pump2_spd(y=50) "rpm" annotation (Placement(transformation(extent={{-50,-10},{-30,10}})));
        Modelica.Blocks.Sources.RealExpression Ap(y=4) "delT" annotation (Placement(transformation(extent={{-48,-66},{-28,-46}})));
        Modelica.Blocks.Sources.RealExpression x(y=0) annotation (Placement(transformation(extent={{-50,10},{-30,30}})));
        Component.PIDcontroller.SimplePI simplePI(
          k=0.01,
          Ti=20,
          stopTime=100000,
          setPoint=6,
          startOutput=0.5,
          measurement=coolingStation.singleChiller.senRelTem.T_rel)
                                           annotation (Placement(transformation(extent={{-132,-2},{-102,32}})));
        Modelica.Blocks.Math.Gain gain(k=50) annotation (Placement(transformation(extent={{-96,4},{-76,24}})));
        Modelica.Blocks.Sources.Step step1(
          height=0,
          offset=1,
          startTime=3600)
          annotation (Placement(transformation(extent={{-90,-38},{-70,-18}})));
        Modelica.Blocks.Sources.RealExpression fan_spd(y=47) "Hz" annotation (Placement(transformation(extent={{-50,-26},{-30,-6}})));
        Modelica.Blocks.Sources.RealExpression Twb2(y=24 + 273.15) "K，室外湿球温度，一般在19~26C之间"
                                                                      annotation (Placement(transformation(extent={{-60,40},{-24,60}})));
        Modelica.Blocks.Sources.RealExpression Twb3(y=8 + 273.15) "K" annotation (Placement(transformation(extent={{-62,70},{-26,90}})));
      equation
        connect(coolingStation.Act, Act.y) annotation (Line(points={{-8.22222,-42.0923},{-26,-42.0923},{-26,-40},{-27,-40}},
                                                                                                  color={0,0,127}));
        connect(Ap.y, coolingStation.Ap)
          annotation (Line(points={{-27,-56},{-16,-56},{-16,-56.3077},{-8.22222,-56.3077}},           color={0,0,127}));
        connect(x.y, coolingStation.x) annotation (Line(points={{-29,20},{-16,
                20},{-16,26.2769},{-8.22222,26.2769}},                                                color={0,0,127}));
        connect(simplePI.y, gain.u) annotation (Line(points={{-103.5,15},{-103.75,15},{-103.75,14},{-98,14}}, color={0,0,127}));
        connect(step1.y, coolingStation.controlValveOpening)
          annotation (Line(points={{-69,-28},{-14,-28},{-14,-27.8769},{-8.22222,
                -27.8769}},                                                           color={0,0,127}));
        connect(coolingStation.fan_rpm, fan_spd.y) annotation (Line(points={{
                -8.22222,-14.3385},{-29,-14.3385},{-29,-16}},                                                          color={0,0,127}));
        connect(pump2_spd.y, coolingStation.pump2_Spd) annotation (Line(points={{-29,0},{-8.22222,-0.123077}},
                                                                                                           color={0,0,127}));
        connect(Twb2.y, coolingStation.Twb) annotation (Line(points={{-22.2,50},
                {-14,50},{-14,53.3538},{-8.22222,53.3538}},                                                             color={0,0,127}));
        connect(Twb3.y, coolingStation.Tchws_set) annotation (Line(points={{-24.2,
                80},{-6,80},{-6,82.4615},{-7.76667,82.4615}},                                                                color={0,0,127}));
        connect(coolingStation.pump_Spd, gain.y) annotation (Line(points={{
                -8.22222,12.7385},{-20,12.7385},{-20,14},{-75,14}},                                                            color={0,0,127}));
        annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(coordinateSystem(preserveAspectRatio=false)));
      end Case2_pumpspd_deltaT;

      model Case1and2_JointControl "冷却水泵和风扇联合控制"
          extends Modelica.Icons.Example;
        System.Base.Coolingstation_1Circuit_sum coolingStation annotation (Placement(transformation(extent={{10,-36},{92,52}})));
        Modelica.Blocks.Sources.RealExpression Twb(y=25 + 273.15) "K" annotation (Placement(transformation(extent={{-50,44},{-30,64}})));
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
        Modelica.Blocks.Sources.RealExpression x(y=0) annotation (Placement(transformation(extent={{-50,16},{-30,36}})));
        Component.PIDcontroller.SimplePI simplePI(
          k=0.02,
          Ti=100,
          stopTime=100000,
          setPoint=273.15 + 29,
          startOutput=0.5,
          measurement=coolingStation.T_ct) annotation (Placement(transformation(extent={{-154,-4},
                  {-124,30}})));
        Modelica.Blocks.Math.Gain gain(k=50) annotation (Placement(transformation(extent={{-100,4},{-80,24}})));
        Modelica.Blocks.Sources.RealExpression Twb1(y=7 + 273.15) "K" annotation (Placement(transformation(extent={{-50,58},{-30,78}})));
        Modelica.Blocks.Sources.Step step1(
          height=0,
          offset=1,
          startTime=3600)
          annotation (Placement(transformation(extent={{-74,-40},{-54,-20}})));
        Modelica.Blocks.Math.Gain gain1(k=50)
                                             annotation (Placement(transformation(extent={{-100,-44},{-80,-24}})));
        Modelica.Blocks.Sources.RealExpression pump2_spd1(y=45) "rpm"
                                                                     annotation (Placement(transformation(extent={{-50,2},{-30,22}})));
        Component.PIDcontroller.SimplePI simplePI1(
          k=0.01,
          Ti=30,
          stopTime=100000,
          setPoint=7,
          startOutput=0.5,
          measurement=coolingStation.singleChiller.senRelTem.T_rel)
                                           annotation (Placement(transformation(extent={{-154,-52},{-124,-18}})));
      equation
        connect(Twb.y, coolingStation.Twb) annotation (Line(points={{-29,54},{
                -16,54},{-16,53.3538},{-8.22222,53.3538}},                                                         color={0,0,127}));
        connect(coolingStation.Act, Act.y) annotation (Line(points={{-8.22222,-42.0923},{-26,-42.0923},{-26,-36},{-31,-36}},
                                                                                                  color={0,0,127}));
        connect(coolingStation.pump2_Spd, pump2_spd.y) annotation (Line(points={{-8.22222,-0.123077},{-8.22222,-2},{-29,-2}},
                                                                                                            color={0,0,127}));
        connect(Ap.y, coolingStation.Ap)
          annotation (Line(points={{-31,-50},{-16,-50},{-16,-56.3077},{-8.22222,-56.3077}},           color={0,0,127}));
        connect(x.y, coolingStation.x) annotation (Line(points={{-29,26},{-16,
                26},{-16,26.2769},{-8.22222,26.2769}},                                                color={0,0,127}));
        connect(simplePI.y, gain.u) annotation (Line(points={{-125.5,13},{-104,
                13},{-104,14},{-102,14}},                                                                     color={0,0,127}));
        connect(gain.y, coolingStation.fan_rpm)
          annotation (Line(points={{-79,14},{-56,14},{-56,-16},{-14,-16},{-14,
                -14.3385},{-8.22222,-14.3385}},                                                         color={0,0,127}));
        connect(coolingStation.Tchws_set, Twb1.y) annotation (Line(points={{
                -7.76667,82.4615},{-4,82.4615},{-4,82},{-22,82},{-22,68},{-29,
                68}},                                                                                                       color={0,0,127}));
        connect(step1.y, coolingStation.controlValveOpening)
          annotation (Line(points={{-53,-30},{-16,-30},{-16,-27.8769},{-8.22222,
                -27.8769}},                                                           color={0,0,127}));
        connect(gain1.y, coolingStation.pump_Spd)
          annotation (Line(points={{-79,-34},{-76,-34},{-76,-16},{-54,-16},{-54,
                40},{2,40},{2,12.7385},{-8.22222,12.7385}},                                                             color={0,0,127}));
        connect(simplePI1.y, gain1.u) annotation (Line(points={{-125.5,-35},{-108,-35},{-108,-34},{-102,-34}}, color={0,0,127}));
        annotation (Icon(coordinateSystem(preserveAspectRatio=false, extent={{
                  -160,-100},{140,120}})),                             Diagram(coordinateSystem(preserveAspectRatio=false, extent={
                  {-160,-100},{140,120}})));
      end Case1and2_JointControl;

      model Case3_pumpSPD_dp "冷冻水泵根据压差调节"
          extends Modelica.Icons.Example;
        System.Base.Coolingstation_1Circuit_sum coolingStation annotation (Placement(transformation(extent={{10,-36},{92,52}})));
        Modelica.Blocks.Sources.RealExpression Twb(y=25 + 273.15) "K，室外湿球温度"
                                                                      annotation (Placement(transformation(extent={{-50,44},{-30,64}})));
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
        Modelica.Blocks.Sources.RealExpression pump2_spd(y=50) "rpm" annotation (Placement(transformation(extent={{-50,-22},{-30,-2}})));
        Modelica.Blocks.Sources.RealExpression Ap(y=4) "delT" annotation (Placement(transformation(extent={{-52,-60},{-32,-40}})));
        Modelica.Blocks.Sources.RealExpression pump_spd(y=50) "rpm" annotation (Placement(transformation(extent={{-50,0},{-30,20}})));
        Modelica.Blocks.Sources.RealExpression x(y=0) annotation (Placement(transformation(extent={{-50,10},{-30,30}})));
        Component.PIDcontroller.SimplePI simplePI(
          k=-0.005,
          Ti=10,
          stopTime=100000,
          setPoint=220000,
          startOutput=0.5,
          measurement=coolingStation.DP_user)
                                           annotation (Placement(transformation(extent={{-138,-4},{-108,30}})));
        Modelica.Blocks.Math.Gain gain(k=50) annotation (Placement(transformation(extent={{-96,4},{-76,24}})));
        Modelica.Blocks.Sources.RealExpression Twb1(y=7 + 273.15) "冷冻水出水温度设定值"
                                                                      annotation (Placement(transformation(extent={{-50,58},{-30,78}})));
        Modelica.Blocks.Sources.Step step1(
          height=0,
          offset=1,
          startTime=3600)
          annotation (Placement(transformation(extent={{-94,-36},{-74,-16}})));
      equation
        connect(Twb.y, coolingStation.Twb) annotation (Line(points={{-29,54},{
                -8.22222,53.3538}},                                                                                color={0,0,127}));
        connect(coolingStation.Act, Act.y) annotation (Line(points={{-8.22222,-42.0923},{-26,-42.0923},{-26,-36},{-31,-36}},
                                                                                                  color={0,0,127}));
        connect(Ap.y, coolingStation.Ap)
          annotation (Line(points={{-31,-50},{-16,-50},{-16,-56.3077},{-8.22222,-56.3077}},           color={0,0,127}));
        connect(pump_spd.y, coolingStation.pump_Spd) annotation (Line(points={{-29,10},
                {-14,10},{-14,12.7385},{-8.22222,12.7385}},                                             color={0,0,127}));
        connect(x.y, coolingStation.x) annotation (Line(points={{-29,20},{-16,
                20},{-16,26.2769},{-8.22222,26.2769}},                                                color={0,0,127}));
        connect(simplePI.y, gain.u) annotation (Line(points={{-109.5,13},{-103.75,13},{-103.75,14},{-98,14}}, color={0,0,127}));
        connect(coolingStation.Tchws_set, Twb1.y) annotation (Line(points={{
                -7.76667,82.4615},{4,82.4615},{4,92},{-22,92},{-22,68},{-29,68}},                                           color={0,0,127}));
        connect(step1.y, coolingStation.controlValveOpening)
          annotation (Line(points={{-73,-26},{-16,-26},{-16,-27.8769},{-8.22222,
                -27.8769}},                                                           color={0,0,127}));
        connect(pump2_spd.y, coolingStation.fan_rpm)
          annotation (Line(points={{-29,-12},{-14,-12},{-14,-14.3385},{-8.22222,
                -14.3385}},                                                             color={0,0,127}));
        connect(gain.y, coolingStation.pump2_Spd)
          annotation (Line(points={{-75,14},{-54,14},{-54,38},{2,38},{2,-0.123077},{-8.22222,-0.123077}},
                                                                                                      color={0,0,127}));
        annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(coordinateSystem(preserveAspectRatio=false)));
      end Case3_pumpSPD_dp;

      model Case123_JointControl "冷却水泵和风扇联合控制&user侧的DP control"
          extends Modelica.Icons.Example;
        System.Base.Coolingstation_1Circuit_sum coolingStation annotation (Placement(transformation(extent={{10,-36},{92,52}})));
        Modelica.Blocks.Sources.RealExpression Twb(y=25 + 273.15) "K" annotation (Placement(transformation(extent={{-50,44},{-30,64}})));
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
        Modelica.Blocks.Sources.RealExpression Ap(y=4) "delT" annotation (Placement(transformation(extent={{-52,-60},{-32,-40}})));
        Modelica.Blocks.Sources.RealExpression x(y=0) annotation (Placement(transformation(extent={{-50,16},{-30,36}})));
        Component.PIDcontroller.SimplePI simplePI(
          k=0.02,
          Ti=100,
          stopTime=100000,
          setPoint=273.15 + 29,
          startOutput=0.5,
          measurement=coolingStation.T_ct) annotation (Placement(transformation(extent={{-154,-6},{-124,28}})));
        Modelica.Blocks.Math.Gain gain(k=50) annotation (Placement(transformation(extent={{-100,4},{-80,24}})));
        Modelica.Blocks.Sources.RealExpression Twb1(y=7 + 273.15) "K" annotation (Placement(transformation(extent={{-50,58},{-30,78}})));
        Modelica.Blocks.Sources.Step step1(
          height=0,
          offset=1,
          startTime=3600)
          annotation (Placement(transformation(extent={{-74,-40},{-54,-20}})));
        Modelica.Blocks.Math.Gain gain1(k=50)
                                             annotation (Placement(transformation(extent={{-100,-44},{-80,-24}})));
        Component.PIDcontroller.SimplePI simplePI1(
          k=0.01,
          Ti=30,
          stopTime=100000,
          setPoint=7,
          startOutput=0.5,
          measurement=coolingStation.singleChiller.senRelTem.T_rel)
                                           annotation (Placement(transformation(extent={{-154,-52},{-124,-18}})));
        Component.PIDcontroller.SimplePI simplePI2(
          k=-0.5,
          Ti=10,
          stopTime=100000,
          setPoint=250000,
          startOutput=0.5,
          measurement=coolingStation.DP_user)
                                           annotation (Placement(transformation(extent={{-156,24},{-126,58}})));
        Modelica.Blocks.Math.Gain gain2(k=50)
                                             annotation (Placement(transformation(extent={{-114,32},{-94,52}})));
      equation
        connect(Twb.y, coolingStation.Twb) annotation (Line(points={{-29,54},{
                -16,54},{-16,53.3538},{-8.22222,53.3538}},                                                         color={0,0,127}));
        connect(coolingStation.Act, Act.y) annotation (Line(points={{-8.22222,-42.0923},{-26,-42.0923},{-26,-36},{-31,-36}},
                                                                                                  color={0,0,127}));
        connect(Ap.y, coolingStation.Ap)
          annotation (Line(points={{-31,-50},{-16,-50},{-16,-56.3077},{-8.22222,-56.3077}},           color={0,0,127}));
        connect(x.y, coolingStation.x) annotation (Line(points={{-29,26},{-16,
                26},{-16,26.2769},{-8.22222,26.2769}},                                                color={0,0,127}));
        connect(simplePI.y, gain.u) annotation (Line(points={{-125.5,11},{-104,11},{-104,14},{-102,14}},      color={0,0,127}));
        connect(gain.y, coolingStation.fan_rpm)
          annotation (Line(points={{-79,14},{-56,14},{-56,-16},{-14,-16},{-14,
                -14.3385},{-8.22222,-14.3385}},                                                         color={0,0,127}));
        connect(coolingStation.Tchws_set, Twb1.y) annotation (Line(points={{
                -7.76667,82.4615},{-4,82.4615},{-4,82},{-22,82},{-22,68},{-29,
                68}},                                                                                                       color={0,0,127}));
        connect(step1.y, coolingStation.controlValveOpening)
          annotation (Line(points={{-53,-30},{-16,-30},{-16,-27.8769},{-8.22222,
                -27.8769}},                                                           color={0,0,127}));
        connect(gain1.y, coolingStation.pump_Spd)
          annotation (Line(points={{-79,-34},{-76,-34},{-76,-16},{-54,-16},{-54,
                40},{2,40},{2,12.7385},{-8.22222,12.7385}},                                                             color={0,0,127}));
        connect(simplePI1.y, gain1.u) annotation (Line(points={{-125.5,-35},{-108,-35},{-108,-34},{-102,-34}}, color={0,0,127}));
        connect(simplePI2.y, gain2.u) annotation (Line(points={{-127.5,41},{-121.75,41},{-121.75,42},{-116,42}}, color={0,0,127}));
        connect(gain2.y, coolingStation.pump2_Spd)
          annotation (Line(points={{-93,42},{-16,42},{-16,-0.123077},{-8.22222,-0.123077}}, color={0,0,127}));
        annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(coordinateSystem(preserveAspectRatio=false)),
          experiment(StopTime=1000, __Dymola_Algorithm="Dassl"));
      end Case123_JointControl;

      model Case1_fanspd_Tct_linear "风扇转速出水温度控制"
          extends Modelica.Icons.Example;
          parameter Real Tct_set=32;
          parameter Real Twb_set=24;
        System.Base.Coolingstation_1Circuit_sum coolingStation annotation (Placement(transformation(extent={{10,-36},{92,52}})));
        Modelica.Blocks.Sources.RealExpression Twb(y=Twb_set + 273.15)
                                                                  "K，室外湿球温度"
                                                                      annotation (Placement(transformation(extent={{-50,44},{-30,64}})));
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
        Modelica.Blocks.Sources.RealExpression pump_spd(y=50) "rpm" annotation (Placement(transformation(extent={{-50,0},{-30,20}})));
        Modelica.Blocks.Sources.RealExpression x(y=0) annotation (Placement(transformation(extent={{-50,10},{-30,30}})));
        Modelica.Blocks.Sources.RealExpression T(y=7 + 273.15)
          "冷冻水出水温度设定值"
          annotation (Placement(transformation(extent={{-50,58},{-30,78}})));
        Modelica.Blocks.Sources.Step step1(
          height=0,
          offset=1,
          startTime=3600)
          annotation (Placement(transformation(extent={{-92,-28},{-72,-8}})));
        Modelica.Blocks.Sources.Constant const(k=50)
          annotation (Placement(transformation(extent={{-98,2},{-78,22}})));
      equation
        connect(Twb.y, coolingStation.Twb) annotation (Line(points={{-29,54},{
                -8.22222,53.3538}},                                                                                color={0,0,127}));
        connect(coolingStation.Act, Act.y) annotation (Line(points={{-8.22222,-42.0923},{-26,-42.0923},{-26,-36},{-31,-36}},
                                                                                                  color={0,0,127}));
        connect(coolingStation.pump2_Spd, pump2_spd.y) annotation (Line(points={{-8.22222,-0.123077},{-8.22222,-2},{-29,-2}},
                                                                                                            color={0,0,127}));
        connect(Ap.y, coolingStation.Ap)
          annotation (Line(points={{-31,-50},{-16,-50},{-16,-56.3077},{-8.22222,-56.3077}},           color={0,0,127}));
        connect(pump_spd.y, coolingStation.pump_Spd) annotation (Line(points={{-29,10},
                {-14,10},{-14,12.7385},{-8.22222,12.7385}},                                             color={0,0,127}));
        connect(x.y, coolingStation.x) annotation (Line(points={{-29,20},{-16,
                20},{-16,26.2769},{-8.22222,26.2769}},                                                color={0,0,127}));
        connect(coolingStation.Tchws_set, T.y) annotation (Line(points={{
                -7.76667,82.4615},{-8,82.4615},{-8,82},{-22,82},{-22,68},{-29,
                68}}, color={0,0,127}));
        connect(step1.y, coolingStation.controlValveOpening)
          annotation (Line(points={{-71,-18},{-16,-18},{-16,-27.8769},{-8.22222,
                -27.8769}},                                                           color={0,0,127}));
        connect(const.y, coolingStation.fan_rpm) annotation (Line(points={{-77,
                12},{-62,12},{-62,-14.3385},{-8.22222,-14.3385}}, color={0,0,
                127}));
        annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(coordinateSystem(preserveAspectRatio=false)),
          experiment(StopTime=100000, __Dymola_Algorithm="Dassl"));
      end Case1_fanspd_Tct_linear;
    end CoolingConditioon;

    package JointCoolingCondition "0<x<1,预冷模式"

      model Case1_fanspd_Tct "风扇转速出水温度控制"
          extends Modelica.Icons.Example;
        System.Base.Coolingstation_1Circuit_sum coolingStation annotation (Placement(transformation(extent={{10,-36},{92,52}})));
        Modelica.Blocks.Sources.RealExpression Twb(y=15 + 273.15) "K，室外湿球温度"
                                                                      annotation (Placement(transformation(extent={{-50,44},{-30,64}})));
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
        Modelica.Blocks.Sources.RealExpression pump_spd(y=50) "rpm" annotation (Placement(transformation(extent={{-50,0},{-30,20}})));
        Modelica.Blocks.Sources.RealExpression x(y=0.5)
                                                      annotation (Placement(transformation(extent={{-50,10},{-30,30}})));
        Component.PIDcontroller.SimplePI simplePI(
          k=0.1,
          Ti=10,
          stopTime=100000,
          setPoint=24.5 + 273.15,
          startOutput=0.5,
          measurement=coolingStation.T_ct) annotation (Placement(transformation(extent={{-138,-4},{-108,30}})));
        Modelica.Blocks.Math.Gain gain(k=50) annotation (Placement(transformation(extent={{-96,4},{-76,24}})));
        Modelica.Blocks.Sources.RealExpression Twb1(y=7 + 273.15) "冷冻水出水温度设定值"
                                                                      annotation (Placement(transformation(extent={{-50,58},{-30,78}})));
        Modelica.Blocks.Sources.RealExpression valve_control(y=2) "2, 预冷模式"
          annotation (Placement(transformation(extent={{-52,-36},{-32,-16}})));
      equation
        connect(Twb.y, coolingStation.Twb) annotation (Line(points={{-29,54},{-8.22222,53.3538}},                  color={0,0,127}));
        connect(coolingStation.Act, Act.y) annotation (Line(points={{-8.22222,-42.0923},{-26,-42.0923},{-26,-36},{-31,-36}},
                                                                                                  color={0,0,127}));
        connect(coolingStation.pump2_Spd, pump2_spd.y) annotation (Line(points={{-8.22222,-0.123077},{-8.22222,-2},{-29,-2}},
                                                                                                            color={0,0,127}));
        connect(Ap.y, coolingStation.Ap)
          annotation (Line(points={{-31,-50},{-16,-50},{-16,-56.3077},{-8.22222,-56.3077}},           color={0,0,127}));
        connect(pump_spd.y, coolingStation.pump_Spd) annotation (Line(points={{-29,10},{-14,10},{-14,12.7385},{-8.22222,12.7385}},
                                                                                                        color={0,0,127}));
        connect(x.y, coolingStation.x) annotation (Line(points={{-29,20},{-16,20},{-16,26.2769},{-8.22222,26.2769}},
                                                                                                      color={0,0,127}));
        connect(simplePI.y, gain.u) annotation (Line(points={{-109.5,13},{-103.75,13},{-103.75,14},{-98,14}}, color={0,0,127}));
        connect(gain.y, coolingStation.fan_rpm)
          annotation (Line(points={{-75,14},{-56,14},{-56,-16},{-14,-16},{-14,-14.3385},{-8.22222,-14.3385}},
                                                                                                        color={0,0,127}));
        connect(coolingStation.Tchws_set, Twb1.y) annotation (Line(points={{-7.76667,82.4615},{4,82.4615},{4,92},{-22,92},{-22,68},{-29,68}},
                                                                                                                            color={0,0,127}));
        connect(valve_control.y, coolingStation.controlValveOpening)
          annotation (Line(points={{-31,-26},{-31,-27.8769},{-8.22222,-27.8769}}, color={0,0,127}));
        annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(coordinateSystem(preserveAspectRatio=false)));
      end Case1_fanspd_Tct;

      model Case2_pumpspd_Tchwp "冷却水泵控 板换出水温度"
          extends Modelica.Icons.Example;
        System.Base.Coolingstation_1Circuit_sum coolingStation annotation (Placement(transformation(extent={{10,-36},{92,52}})));
        Modelica.Blocks.Sources.RealExpression Twb(y=15 + 273.15) "K，室外湿球温度"
                                                                      annotation (Placement(transformation(extent={{-50,44},{-30,64}})));
        Modelica.Blocks.Sources.RealExpression Act(y=4) "delT" annotation (Placement(transformation(extent={{-52,-52},{-32,-32}})));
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
          annotation (Placement(transformation(extent={{-96,74},{-76,94}})));
        Modelica.Blocks.Sources.RealExpression pump2_spd(y=50) "rpm" annotation (Placement(transformation(extent={{-50,-12},{-30,8}})));
        Modelica.Blocks.Sources.RealExpression Ap(y=4) "delT" annotation (Placement(transformation(extent={{-52,-64},{-32,-44}})));
        Modelica.Blocks.Sources.RealExpression fan_spd(y=50) "rpm" annotation (Placement(transformation(extent={{-52,-24},{-32,-4}})));
        Modelica.Blocks.Sources.RealExpression x(y=0.5)
                                                      annotation (Placement(transformation(extent={{-50,10},{-30,30}})));
        Component.PIDcontroller.SimplePI simplePI(
          k=0.02,
          Ti=10,
          stopTime=100000,
          setPoint=20 + 273.15,
          startOutput=0.5,
          measurement=coolingStation.Tchwp)
                                           annotation (Placement(transformation(extent={{-136,-2},{-106,32}})));
        Modelica.Blocks.Math.Gain gain(k=50) annotation (Placement(transformation(extent={{-96,4},{-76,24}})));
        Modelica.Blocks.Sources.RealExpression Twb1(y=7 + 273.15) "冷冻水出水温度设定值"
                                                                      annotation (Placement(transformation(extent={{-50,58},{-30,78}})));
        Modelica.Blocks.Sources.RealExpression valve_control(y=2) "2, 预冷模式"
          annotation (Placement(transformation(extent={{-52,-38},{-32,-18}})));
      equation
        connect(Twb.y, coolingStation.Twb) annotation (Line(points={{-29,54},{-8.22222,53.3538}},                  color={0,0,127}));
        connect(coolingStation.Act, Act.y) annotation (Line(points={{-8.22222,-42.0923},{-26,-42.0923},{-26,-42},{-31,-42}},
                                                                                                  color={0,0,127}));
        connect(coolingStation.pump2_Spd, pump2_spd.y) annotation (Line(points={{-8.22222,-0.123077},{-8.22222,-2},{-29,-2}},
                                                                                                            color={0,0,127}));
        connect(Ap.y, coolingStation.Ap)
          annotation (Line(points={{-31,-54},{-16,-54},{-16,-56.3077},{-8.22222,-56.3077}},           color={0,0,127}));
        connect(x.y, coolingStation.x) annotation (Line(points={{-29,20},{-16,20},{-16,26.2769},{-8.22222,26.2769}},
                                                                                                      color={0,0,127}));
        connect(simplePI.y, gain.u) annotation (Line(points={{-107.5,15},{-103.75,15},{-103.75,14},{-98,14}}, color={0,0,127}));
        connect(coolingStation.Tchws_set, Twb1.y) annotation (Line(points={{-7.76667,82.4615},{-8,82.4615},{-8,82},{-22,82},{-22,68},{-29,68}},
                                                                                                                            color={0,0,127}));
        connect(fan_spd.y, coolingStation.fan_rpm) annotation (Line(points={{-31,-14},{-8.22222,-14.3385}}, color={0,0,127}));
        connect(gain.y, coolingStation.pump_Spd)
          annotation (Line(points={{-75,14},{-54,14},{-54,34},{-18,34},{-18,12.7385},{-8.22222,12.7385}}, color={0,0,127}));
        connect(valve_control.y, coolingStation.controlValveOpening)
          annotation (Line(points={{-31,-28},{-8.22222,-27.8769}}, color={0,0,127}));
        annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(coordinateSystem(preserveAspectRatio=false)));
      end Case2_pumpspd_Tchwp;

      model Case12_JointCondition "风扇转速出水温度控制&冷却水泵控Tchws"
          extends Modelica.Icons.Example;
        System.Base.Coolingstation_1Circuit_sum coolingStation annotation (Placement(transformation(extent={{10,-36},{92,52}})));
        Modelica.Blocks.Sources.RealExpression Twb(y=15 + 273.15) "K，室外湿球温度"
                                                                      annotation (Placement(transformation(extent={{-50,44},{-30,64}})));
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
        Modelica.Blocks.Sources.RealExpression x(y=0.5)
                                                      annotation (Placement(transformation(extent={{-50,10},{-30,30}})));
        Component.PIDcontroller.SimplePI simplePI(
          k=0.02,
          Ti=10,
          stopTime=100000,
          setPoint=32 + 273.15,
          startOutput=0.5,
          measurement=coolingStation.T_ct) annotation (Placement(transformation(extent={{-138,-4},{-108,30}})));
        Modelica.Blocks.Math.Gain gain(k=50) annotation (Placement(transformation(extent={{-96,4},{-76,24}})));
        Modelica.Blocks.Sources.RealExpression Twb1(y=7 + 273.15) "冷冻水出水温度设定值"
                                                                      annotation (Placement(transformation(extent={{-50,58},{-30,78}})));
        Modelica.Blocks.Sources.Step step1(
          height=0,
          offset=1,
          startTime=3600)
          annotation (Placement(transformation(extent={{-92,-28},{-72,-8}})));
        Component.PIDcontroller.SimplePI simplePI1(
          k=0.02,
          Ti=10,
          stopTime=100000,
          setPoint=18.5 + 273.15,
          startOutput=0.5,
          measurement=coolingStation.Tchws)
                                           annotation (Placement(transformation(extent={{-138,-68},{-108,-34}})));
        Modelica.Blocks.Math.Gain gain1(k=50)
                                             annotation (Placement(transformation(extent={{-96,-60},{-76,-40}})));
      equation
        connect(Twb.y, coolingStation.Twb) annotation (Line(points={{-29,54},{-8.22222,53.3538}},                  color={0,0,127}));
        connect(coolingStation.Act, Act.y) annotation (Line(points={{-8.22222,-42.0923},{-26,-42.0923},{-26,-36},{-31,-36}},
                                                                                                  color={0,0,127}));
        connect(coolingStation.pump2_Spd, pump2_spd.y) annotation (Line(points={{-8.22222,-0.123077},{-8.22222,-2},{-29,-2}},
                                                                                                            color={0,0,127}));
        connect(Ap.y, coolingStation.Ap)
          annotation (Line(points={{-31,-50},{-16,-50},{-16,-56.3077},{-8.22222,-56.3077}},           color={0,0,127}));
        connect(x.y, coolingStation.x) annotation (Line(points={{-29,20},{-16,20},{-16,26.2769},{-8.22222,26.2769}},
                                                                                                      color={0,0,127}));
        connect(simplePI.y, gain.u) annotation (Line(points={{-109.5,13},{-103.75,13},{-103.75,14},{-98,14}}, color={0,0,127}));
        connect(gain.y, coolingStation.fan_rpm)
          annotation (Line(points={{-75,14},{-56,14},{-56,-16},{-14,-16},{-14,-14.3385},{-8.22222,-14.3385}},
                                                                                                        color={0,0,127}));
        connect(coolingStation.Tchws_set, Twb1.y) annotation (Line(points={{-7.76667,82.4615},{-12,82.4615},{-12,84},{-22,84},{-22,68},{-29,
                68}},                                                                                                       color={0,0,127}));
        connect(step1.y, coolingStation.controlValveOpening)
          annotation (Line(points={{-71,-18},{-16,-18},{-16,-27.8769},{-8.22222,-27.8769}},
                                                                                      color={0,0,127}));
        connect(simplePI1.y, gain1.u) annotation (Line(points={{-109.5,-51},{-103.75,-51},{-103.75,-50},{-98,-50}}, color={0,0,127}));
        connect(gain1.y, coolingStation.pump_Spd)
          annotation (Line(points={{-75,-50},{-58,-50},{-58,-14},{-20,-14},{-20,12.7385},{-8.22222,12.7385}}, color={0,0,127}));
        annotation (Icon(coordinateSystem(preserveAspectRatio=false, extent={{
                  -140,-100},{140,100}})),                             Diagram(coordinateSystem(preserveAspectRatio=false, extent={
                  {-140,-100},{140,100}})));
      end Case12_JointCondition;

      model Case3_pumpspd_dp "冷冻水泵控user侧dp"
          extends Modelica.Icons.Example;
        System.Base.Coolingstation_1Circuit_sum coolingStation annotation (Placement(transformation(extent={{10,-36},{92,52}})));
        Modelica.Blocks.Sources.RealExpression Twb(y=25 + 273.15) "K，室外湿球温度"
                                                                      annotation (Placement(transformation(extent={{-50,44},{-30,64}})));
        Modelica.Blocks.Sources.RealExpression Act(y=4) "delT" annotation (Placement(transformation(extent={{-52,-52},{-32,-32}})));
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
          annotation (Placement(transformation(extent={{-96,74},{-76,94}})));
        Modelica.Blocks.Sources.RealExpression pump_spd(y=50) "rpm" annotation (Placement(transformation(extent={{-50,0},{-30,20}})));
        Modelica.Blocks.Sources.RealExpression Ap(y=4) "delT" annotation (Placement(transformation(extent={{-52,-64},{-32,-44}})));
        Modelica.Blocks.Sources.RealExpression fan_spd(y=50) "rpm" annotation (Placement(transformation(extent={{-52,-24},{-32,-4}})));
        Modelica.Blocks.Sources.RealExpression x(y=0.5)
                                                      annotation (Placement(transformation(extent={{-50,10},{-30,30}})));
        Modelica.Blocks.Sources.RealExpression Twb1(y=7 + 273.15) "冷冻水出水温度设定值"
                                                                      annotation (Placement(transformation(extent={{-50,58},{-30,78}})));
        Modelica.Blocks.Sources.RealExpression valve_control(y=2) "2, 预冷模式"
          annotation (Placement(transformation(extent={{-52,-38},{-32,-18}})));
        Component.PIDcontroller.SimplePI simplePI(
          k=-0.005,
          Ti=10,
          stopTime=100000,
          setPoint=280000,
          startOutput=0.5,
          measurement=coolingStation.DP_user)
                                           annotation (Placement(transformation(extent={{-130,-16},{-100,18}})));
        Modelica.Blocks.Math.Gain gain(k=50) annotation (Placement(transformation(extent={{-88,-8},{-68,12}})));
      equation
        connect(Twb.y, coolingStation.Twb) annotation (Line(points={{-29,54},{-8.22222,53.3538}},                  color={0,0,127}));
        connect(coolingStation.Act, Act.y) annotation (Line(points={{-8.22222,-42.0923},{-26,-42.0923},{-26,-42},{-31,-42}},
                                                                                                  color={0,0,127}));
        connect(Ap.y, coolingStation.Ap)
          annotation (Line(points={{-31,-54},{-16,-54},{-16,-56.3077},{-8.22222,-56.3077}},           color={0,0,127}));
        connect(x.y, coolingStation.x) annotation (Line(points={{-29,20},{-16,20},{-16,26.2769},{-8.22222,26.2769}},
                                                                                                      color={0,0,127}));
        connect(coolingStation.Tchws_set, Twb1.y) annotation (Line(points={{-7.76667,82.4615},{-8,82.4615},{-8,82},{-22,82},{-22,68},{-29,68}},
                                                                                                                            color={0,0,127}));
        connect(fan_spd.y, coolingStation.fan_rpm) annotation (Line(points={{-31,-14},{-8.22222,-14.3385}}, color={0,0,127}));
        connect(valve_control.y, coolingStation.controlValveOpening)
          annotation (Line(points={{-31,-28},{-8.22222,-27.8769}}, color={0,0,127}));
        connect(coolingStation.pump_Spd, pump_spd.y) annotation (Line(points={{-8.22222,12.7385},{-8.22222,10},{-29,10}}, color={0,0,127}));
        connect(simplePI.y,gain. u) annotation (Line(points={{-101.5,1},{-95.75,1},{-95.75,2},{-90,2}},       color={0,0,127}));
        connect(gain.y, coolingStation.pump2_Spd)
          annotation (Line(points={{-67,2},{-10,2},{-10,-0.123077},{-8.22222,-0.123077}},             color={0,0,127}));
        annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(coordinateSystem(preserveAspectRatio=false)));
      end Case3_pumpspd_dp;
    end JointCoolingCondition;

    package FreeCoolingCondition "x=1,freecooling模式"

      model Case1_fanspd_Tct "风扇转速出水温度控制"
          extends Modelica.Icons.Example;
        System.Base.Coolingstation_1Circuit_sum coolingStation annotation (Placement(transformation(extent={{10,-36},{92,52}})));
        Modelica.Blocks.Sources.RealExpression Twb(y=10 + 273.15) "K，室外湿球温度"
                                                                      annotation (Placement(transformation(extent={{-50,44},{-30,64}})));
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
        Modelica.Blocks.Sources.RealExpression pump_spd(y=50) "rpm" annotation (Placement(transformation(extent={{-50,0},{-30,20}})));
        Modelica.Blocks.Sources.RealExpression x(y=1) annotation (Placement(transformation(extent={{-50,10},{-30,30}})));
        Component.PIDcontroller.SimplePI simplePI(
          k=0.02,
          Ti=10,
          stopTime=100000,
          setPoint=16 + 273.15,
          startOutput=0.5,
          measurement=coolingStation.T_ct) annotation (Placement(transformation(extent={{-138,-4},{-108,30}})));
        Modelica.Blocks.Math.Gain gain(k=50) annotation (Placement(transformation(extent={{-96,4},{-76,24}})));
        Modelica.Blocks.Sources.RealExpression Twb1(y=7 + 273.15) "冷冻水出水温度设定值"
                                                                      annotation (Placement(transformation(extent={{-50,58},{-30,78}})));
        Modelica.Blocks.Sources.RealExpression valve_control(y=3) annotation (Placement(transformation(extent={{-52,-34},{-32,-14}})));
      equation
        connect(Twb.y, coolingStation.Twb) annotation (Line(points={{-29,54},{-8.22222,53.3538}},                  color={0,0,127}));
        connect(coolingStation.Act, Act.y) annotation (Line(points={{-8.22222,-42.0923},{-26,-42.0923},{-26,-36},{-31,-36}},
                                                                                                  color={0,0,127}));
        connect(coolingStation.pump2_Spd, pump2_spd.y) annotation (Line(points={{-8.22222,-0.123077},{-8.22222,-2},{-29,-2}},
                                                                                                            color={0,0,127}));
        connect(Ap.y, coolingStation.Ap)
          annotation (Line(points={{-31,-50},{-16,-50},{-16,-56.3077},{-8.22222,-56.3077}},           color={0,0,127}));
        connect(pump_spd.y, coolingStation.pump_Spd) annotation (Line(points={{-29,10},{-14,10},{-14,12.7385},{-8.22222,12.7385}},
                                                                                                        color={0,0,127}));
        connect(x.y, coolingStation.x) annotation (Line(points={{-29,20},{-16,20},{-16,26.2769},{-8.22222,26.2769}},
                                                                                                      color={0,0,127}));
        connect(simplePI.y, gain.u) annotation (Line(points={{-109.5,13},{-103.75,13},{-103.75,14},{-98,14}}, color={0,0,127}));
        connect(gain.y, coolingStation.fan_rpm)
          annotation (Line(points={{-75,14},{-56,14},{-56,-16},{-14,-16},{-14,-14.3385},{-8.22222,-14.3385}},
                                                                                                        color={0,0,127}));
        connect(coolingStation.Tchws_set, Twb1.y) annotation (Line(points={{-7.76667,82.4615},{4,82.4615},{4,92},{-22,92},{-22,68},{-29,68}},
                                                                                                                            color={0,0,127}));
        connect(valve_control.y, coolingStation.controlValveOpening)
          annotation (Line(points={{-31,-24},{-16,-24},{-16,-27.8769},{-8.22222,-27.8769}}, color={0,0,127}));
        annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(coordinateSystem(preserveAspectRatio=false)));
      end Case1_fanspd_Tct;

      model Case2_pumpSPD_Tchwr "冷却水泵控 冷冻水出水水温"
          extends Modelica.Icons.Example;
        System.Base.Coolingstation_1Circuit_sum coolingStation annotation (Placement(transformation(extent={{10,-36},{92,52}})));
        Modelica.Blocks.Sources.RealExpression Twb(y=9 + 273.15)  "K，室外湿球温度"
                                                                      annotation (Placement(transformation(extent={{-50,44},{-30,64}})));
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
        Modelica.Blocks.Sources.RealExpression pump2_spd(y=50) "rpm" annotation (Placement(transformation(extent={{-50,-22},{-30,-2}})));
        Modelica.Blocks.Sources.RealExpression Ap(y=4) "delT" annotation (Placement(transformation(extent={{-52,-60},{-32,-40}})));
        Modelica.Blocks.Sources.RealExpression pump_spd(y=50) "rpm" annotation (Placement(transformation(extent={{-50,-8},{-30,12}})));
        Modelica.Blocks.Sources.RealExpression x(y=0) annotation (Placement(transformation(extent={{-50,10},{-30,30}})));
        Component.PIDcontroller.SimplePI simplePI(
          k=0.05,
          Ti=10,
          stopTime=100000,
          setPoint=273.15 + 21.5,
          startOutput=0.6,
          measurement=coolingStation.Tchwr)
                                           annotation (Placement(transformation(extent={{-138,-4},{-108,30}})));
        Modelica.Blocks.Math.Gain gain(k=50) annotation (Placement(transformation(extent={{-96,4},{-76,24}})));
        Modelica.Blocks.Sources.RealExpression Twb1(y=7 + 273.15) "冷冻水出水温度设定值"
                                                                      annotation (Placement(transformation(extent={{-50,58},{-30,78}})));
        Modelica.Blocks.Sources.RealExpression valve_control(y=3) "3" annotation (Placement(transformation(extent={{-52,-34},{-32,-14}})));
      equation
        connect(Twb.y, coolingStation.Twb) annotation (Line(points={{-29,54},{-8.22222,53.3538}},                  color={0,0,127}));
        connect(coolingStation.Act, Act.y) annotation (Line(points={{-8.22222,-42.0923},{-26,-42.0923},{-26,-36},{-31,-36}},
                                                                                                  color={0,0,127}));
        connect(Ap.y, coolingStation.Ap)
          annotation (Line(points={{-31,-50},{-16,-50},{-16,-56.3077},{-8.22222,-56.3077}},           color={0,0,127}));
        connect(x.y, coolingStation.x) annotation (Line(points={{-29,20},{-16,20},{-16,26.2769},{-8.22222,26.2769}},
                                                                                                      color={0,0,127}));
        connect(simplePI.y, gain.u) annotation (Line(points={{-109.5,13},{-103.75,13},{-103.75,14},{-98,14}}, color={0,0,127}));
        connect(coolingStation.Tchws_set, Twb1.y) annotation (Line(points={{-7.76667,82.4615},{4,82.4615},{4,92},{-22,92},{-22,68},{-29,68}},
                                                                                                                            color={0,0,127}));
        connect(pump2_spd.y, coolingStation.fan_rpm)
          annotation (Line(points={{-29,-12},{-14,-12},{-14,-14.3385},{-8.22222,-14.3385}},
                                                                                        color={0,0,127}));
        connect(valve_control.y, coolingStation.controlValveOpening)
          annotation (Line(points={{-31,-24},{-16,-24},{-16,-27.8769},{-8.22222,-27.8769}}, color={0,0,127}));
        connect(pump_spd.y, coolingStation.pump2_Spd)
          annotation (Line(points={{-29,2},{-16,2},{-16,-0.123077},{-8.22222,-0.123077}}, color={0,0,127}));
        connect(coolingStation.pump_Spd, gain.y)
          annotation (Line(points={{-8.22222,12.7385},{-20,12.7385},{-20,34},{-68,34},{-68,14},{-75,14}}, color={0,0,127}));
        annotation (Icon(coordinateSystem(preserveAspectRatio=false, extent={{
                  -160,-100},{180,100}})),                             Diagram(coordinateSystem(preserveAspectRatio=false, extent={
                  {-160,-100},{180,100}})));
      end Case2_pumpSPD_Tchwr;

      model Case12_JointControl "联合控制"
          extends Modelica.Icons.Example;
        System.Base.Coolingstation_4Circuit_win coolingStation annotation (Placement(transformation(extent={{10,-36},{92,52}})));
        Modelica.Blocks.Sources.RealExpression Twb(y=5 + 273.15)  "K，室外湿球温度"
                                                                      annotation (Placement(transformation(extent={{-50,44},{-30,64}})));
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
        Modelica.Blocks.Sources.RealExpression Ap(y=4) "delT" annotation (Placement(transformation(extent={{-52,-60},{-32,-40}})));
        Modelica.Blocks.Sources.RealExpression pump_spd(y=50) "rpm" annotation (Placement(transformation(extent={{-50,0},{-30,20}})));
        Modelica.Blocks.Sources.RealExpression x(y=1) annotation (Placement(transformation(extent={{-50,10},{-30,30}})));
        Component.PIDcontroller.SimplePI simplePI(
          k=-0.009,
          Ti=10,
          stopTime=100000,
          setPoint=273.15 + 18,
          startOutput=0.5,
          measurement=coolingStation.singleChiller.senTem3.T)
                                           annotation (Placement(transformation(extent={{-138,-4},{-108,30}})));
        Modelica.Blocks.Math.Gain gain(k=50) annotation (Placement(transformation(extent={{-96,4},{-76,24}})));
        Modelica.Blocks.Sources.RealExpression Twb1(y=7 + 273.15) "冷冻水出水温度设定值"
                                                                      annotation (Placement(transformation(extent={{-50,58},{-30,78}})));
        Modelica.Blocks.Sources.RealExpression valve_control(y=3) "3" annotation (Placement(transformation(extent={{-52,-34},{-32,-14}})));
        Component.PIDcontroller.SimplePI simplePI1(
          k=0.01,
          Ti=10,
          stopTime=100000,
          setPoint=15 + 273.15,
          startOutput=0.5,
          measurement=coolingStation.T_ct) annotation (Placement(transformation(extent={{-140,-38},{-110,-4}})));
        Modelica.Blocks.Math.Gain gain1(k=50)
                                             annotation (Placement(transformation(extent={{-98,-30},{-78,-10}})));
      equation
        connect(Twb.y, coolingStation.Twb) annotation (Line(points={{-29,54},{-8.22222,53.3538}},                  color={0,0,127}));
        connect(coolingStation.Act, Act.y) annotation (Line(points={{-8.22222,-42.0923},{-26,-42.0923},{-26,-36},{-31,-36}},
                                                                                                  color={0,0,127}));
        connect(Ap.y, coolingStation.Ap)
          annotation (Line(points={{-31,-50},{-16,-50},{-16,-56.3077},{-8.22222,-56.3077}},           color={0,0,127}));
        connect(pump_spd.y, coolingStation.pump_Spd) annotation (Line(points={{-29,10},{-14,10},{-14,12.7385},{-8.22222,12.7385}},
                                                                                                        color={0,0,127}));
        connect(x.y, coolingStation.x) annotation (Line(points={{-29,20},{-16,20},{-16,26.2769},{-8.22222,26.2769}},
                                                                                                      color={0,0,127}));
        connect(simplePI.y, gain.u) annotation (Line(points={{-109.5,13},{-103.75,13},{-103.75,14},{-98,14}}, color={0,0,127}));
        connect(coolingStation.Tchws_set, Twb1.y) annotation (Line(points={{-7.76667,82.4615},{4,82.4615},{4,92},{-22,92},{-22,68},{-29,68}},
                                                                                                                            color={0,0,127}));
        connect(valve_control.y, coolingStation.controlValveOpening)
          annotation (Line(points={{-31,-24},{-16,-24},{-16,-27.8769},{-8.22222,-27.8769}}, color={0,0,127}));
        connect(simplePI1.y, gain1.u) annotation (Line(points={{-111.5,-21},{-105.75,-21},{-105.75,-20},{-100,-20}}, color={0,0,127}));
        connect(gain1.y, coolingStation.fan_rpm)
          annotation (Line(points={{-77,-20},{-58,-20},{-58,-12},{-34,-12},{-34,-14.3385},{-8.22222,-14.3385}}, color={0,0,127}));
        connect(gain.y, coolingStation.pump2_Spd)
          annotation (Line(points={{-75,14},{-56,14},{-56,-4},{-18,-4},{-18,-0.123077},{-8.22222,-0.123077}}, color={0,0,127}));
        annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(coordinateSystem(preserveAspectRatio=false)));
      end Case12_JointControl;

      model Case3_pumpspd_dp "冷冻水泵控user侧dp"
          extends Modelica.Icons.Example;
        System.Base.Coolingstation_1Circuit_sum coolingStation annotation (Placement(transformation(extent={{10,-36},{92,52}})));
        Modelica.Blocks.Sources.RealExpression Twb(y=5 + 273.15)  "K，室外湿球温度"
                                                                      annotation (Placement(transformation(extent={{-50,44},{-30,64}})));
        Modelica.Blocks.Sources.RealExpression Act(y=4) "delT" annotation (Placement(transformation(extent={{-52,-52},{-32,-32}})));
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
          annotation (Placement(transformation(extent={{-96,74},{-76,94}})));
        Modelica.Blocks.Sources.RealExpression pump_spd(y=50) "rpm" annotation (Placement(transformation(extent={{-50,0},{-30,20}})));
        Modelica.Blocks.Sources.RealExpression Ap(y=4) "delT" annotation (Placement(transformation(extent={{-52,-64},{-32,-44}})));
        Modelica.Blocks.Sources.RealExpression fan_spd(y=50) "rpm" annotation (Placement(transformation(extent={{-52,-24},{-32,-4}})));
        Modelica.Blocks.Sources.RealExpression x(y=0.5)
                                                      annotation (Placement(transformation(extent={{-50,10},{-30,30}})));
        Modelica.Blocks.Sources.RealExpression Twb1(y=7 + 273.15) "冷冻水出水温度设定值"
                                                                      annotation (Placement(transformation(extent={{-50,58},{-30,78}})));
        Modelica.Blocks.Sources.RealExpression valve_control(y=3) "2, 预冷模式"
          annotation (Placement(transformation(extent={{-52,-38},{-32,-18}})));
        Component.PIDcontroller.SimplePI simplePI(
          k=-0.005,
          Ti=10,
          stopTime=100000,
          setPoint=280000,
          startOutput=0.5,
          measurement=coolingStation.DP_user)
                                           annotation (Placement(transformation(extent={{-130,-16},{-100,18}})));
        Modelica.Blocks.Math.Gain gain(k=50) annotation (Placement(transformation(extent={{-88,-8},{-68,12}})));
      equation
        connect(Twb.y, coolingStation.Twb) annotation (Line(points={{-29,54},{-8.22222,53.3538}},                  color={0,0,127}));
        connect(coolingStation.Act, Act.y) annotation (Line(points={{-8.22222,-42.0923},{-26,-42.0923},{-26,-42},{-31,-42}},
                                                                                                  color={0,0,127}));
        connect(Ap.y, coolingStation.Ap)
          annotation (Line(points={{-31,-54},{-16,-54},{-16,-56.3077},{-8.22222,-56.3077}},           color={0,0,127}));
        connect(x.y, coolingStation.x) annotation (Line(points={{-29,20},{-16,20},{-16,26.2769},{-8.22222,26.2769}},
                                                                                                      color={0,0,127}));
        connect(coolingStation.Tchws_set, Twb1.y) annotation (Line(points={{-7.76667,82.4615},{-8,82.4615},{-8,82},{-22,82},{-22,68},{-29,68}},
                                                                                                                            color={0,0,127}));
        connect(fan_spd.y, coolingStation.fan_rpm) annotation (Line(points={{-31,-14},{-8.22222,-14.3385}}, color={0,0,127}));
        connect(valve_control.y, coolingStation.controlValveOpening)
          annotation (Line(points={{-31,-28},{-8.22222,-27.8769}}, color={0,0,127}));
        connect(coolingStation.pump_Spd, pump_spd.y) annotation (Line(points={{-8.22222,12.7385},{-8.22222,10},{-29,10}}, color={0,0,127}));
        connect(simplePI.y,gain. u) annotation (Line(points={{-101.5,1},{-95.75,1},{-95.75,2},{-90,2}},       color={0,0,127}));
        connect(gain.y, coolingStation.pump2_Spd)
          annotation (Line(points={{-67,2},{-10,2},{-10,-0.123077},{-8.22222,-0.123077}},             color={0,0,127}));
        annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(coordinateSystem(preserveAspectRatio=false)));
      end Case3_pumpspd_dp;
    end FreeCoolingCondition;
  end Control;

  package NormalCondition

    model NormalCondition1 "制冷模式的常规工况"
      extends Modelica.Icons.Example;
      System.Base.Coolingstation_1Circuit_sum coolingStation annotation (Placement(transformation(extent={{10,-36},{92,52}})));
      Modelica.Blocks.Sources.RealExpression Twb(y=24 + 273.15) "K，室外湿球温度，一般在19~26C之间"
                                                                    annotation (Placement(transformation(extent={{-66,34},{-30,54}})));
      Modelica.Blocks.Sources.RealExpression Act(y=4) "delT" annotation (Placement(transformation(extent={{-48,-50},{-28,-30}})));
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
      Modelica.Blocks.Sources.RealExpression pump2_spd(y=50) "rpm" annotation (Placement(transformation(extent={{-50,-10},{-30,10}})));
      Modelica.Blocks.Sources.RealExpression Ap(y=4) "delT" annotation (Placement(transformation(extent={{-48,-66},{-28,-46}})));
      Modelica.Blocks.Sources.RealExpression x(y=0) annotation (Placement(transformation(extent={{-50,16},{-30,36}})));
      Modelica.Blocks.Sources.RealExpression Twb1(y=8 + 273.15) "K" annotation (Placement(transformation(extent={{-66,58},{-30,78}})));
      Modelica.Blocks.Sources.Step step1(
        height=0,
        offset=1,
        startTime=3600)
        annotation (Placement(transformation(extent={{-90,-38},{-70,-18}})));
      Modelica.Blocks.Sources.RealExpression fan_spd(y=50) "Hz" annotation (Placement(transformation(extent={{-50,-26},{-30,-6}})));
      Modelica.Blocks.Sources.RealExpression pump_spd1(y=40) "rpm" annotation (Placement(transformation(extent={{-50,2},{-30,22}})));
    equation
      connect(Twb.y, coolingStation.Twb) annotation (Line(points={{-28.2,44},{
              -16,44},{-16,53.3538},{-8.22222,53.3538}},                                                         color={0,0,127}));
      connect(coolingStation.Act, Act.y) annotation (Line(points={{-8.22222,-42.0923},{-26,-42.0923},{-26,-40},{-27,-40}},
                                                                                                color={0,0,127}));
      connect(Ap.y, coolingStation.Ap)
        annotation (Line(points={{-27,-56},{-16,-56},{-16,-56.3077},{-8.22222,-56.3077}},           color={0,0,127}));
      connect(x.y, coolingStation.x) annotation (Line(points={{-29,26},{-16,26},
              {-16,26.2769},{-8.22222,26.2769}},                                                    color={0,0,127}));
      connect(coolingStation.Tchws_set, Twb1.y) annotation (Line(points={{
              -7.76667,82.4615},{4,82.4615},{4,92},{-22,92},{-22,68},{-28.2,68}},                                         color={0,0,127}));
      connect(step1.y, coolingStation.controlValveOpening)
        annotation (Line(points={{-69,-28},{-14,-28},{-14,-27.8769},{-8.22222,
              -27.8769}},                                                           color={0,0,127}));
      connect(coolingStation.fan_rpm, fan_spd.y) annotation (Line(points={{
              -8.22222,-14.3385},{-29,-14.3385},{-29,-16}},                                                          color={0,0,127}));
      connect(pump2_spd.y, coolingStation.pump2_Spd) annotation (Line(points={{-29,0},{-8.22222,-0.123077}},
                                                                                                         color={0,0,127}));
      connect(pump_spd1.y, coolingStation.pump_Spd) annotation (Line(points={{-29,12},
              {-8.22222,12.7385}},                                                                     color={0,0,127}));
      annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(coordinateSystem(preserveAspectRatio=false)),
        experiment(StopTime=100000, __Dymola_Algorithm="Dassl"));
    end NormalCondition1;

    model NormalCondition2 "预冷模式的常规工况"
          extends Modelica.Icons.Example;
      System.Base.Coolingstation_1Circuit_sum coolingStation annotation (Placement(transformation(extent={{8,-36},{90,52}})));
      Modelica.Blocks.Sources.RealExpression Twb(y=15 + 273.15) "K，室外湿球温度，一般在19~26C之间"
                                                                    annotation (Placement(transformation(extent={{-66,34},{-30,54}})));
      Modelica.Blocks.Sources.RealExpression Act(y=4) "delT" annotation (Placement(transformation(extent={{-52,-50},{-32,-30}})));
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
      Modelica.Blocks.Sources.RealExpression pump2_spd(y=50) "rpm" annotation (Placement(transformation(extent={{-50,-10},{-30,10}})));
      Modelica.Blocks.Sources.RealExpression Ap(y=4) "delT" annotation (Placement(transformation(extent={{-52,-66},{-32,-46}})));
      Modelica.Blocks.Sources.RealExpression x(y=0.5)
                                                    annotation (Placement(transformation(extent={{-50,16},{-30,36}})));
      Modelica.Blocks.Sources.RealExpression Twb1(y=8 + 273.15) "K" annotation (Placement(transformation(extent={{-66,58},{-30,78}})));
      Modelica.Blocks.Sources.RealExpression fan_spd(y=50) "Hz" annotation (Placement(transformation(extent={{-50,-26},{-30,-6}})));
      Modelica.Blocks.Sources.RealExpression pump_spd1(y=50) "rpm" annotation (Placement(transformation(extent={{-50,2},{-30,22}})));
      Modelica.Blocks.Sources.RealExpression valve_control(y=2) "1/2/3-" annotation (Placement(transformation(extent={{-50,-36},{-30,-16}})));
    equation
      connect(Twb.y, coolingStation.Twb) annotation (Line(points={{-28.2,44},{-16,44},{-16,53.3538},{-10.2222,53.3538}},
                                                                                                                 color={0,0,127}));
      connect(coolingStation.Act, Act.y) annotation (Line(points={{-10.2222,-42.0923},{-26,-42.0923},{-26,-40},{-31,-40}},
                                                                                                color={0,0,127}));
      connect(Ap.y, coolingStation.Ap)
        annotation (Line(points={{-31,-56},{-16,-56},{-16,-56.3077},{-10.2222,-56.3077}},           color={0,0,127}));
      connect(x.y, coolingStation.x) annotation (Line(points={{-29,26},{-16,26},{-16,26.2769},{-10.2222,26.2769}},
                                                                                                    color={0,0,127}));
      connect(coolingStation.Tchws_set, Twb1.y) annotation (Line(points={{-9.76667,82.4615},{-6,82.4615},{-6,82},{-22,82},{-22,68},{-28.2,68}},
                                                                                                                          color={0,0,127}));
      connect(coolingStation.fan_rpm, fan_spd.y) annotation (Line(points={{-10.2222,-14.3385},{-29,-14.3385},{-29,-16}},
                                                                                                                     color={0,0,127}));
      connect(pump2_spd.y, coolingStation.pump2_Spd) annotation (Line(points={{-29,0},{-10.2222,-0.123077}},
                                                                                                         color={0,0,127}));
      connect(pump_spd1.y, coolingStation.pump_Spd) annotation (Line(points={{-29,12},{-10.2222,12.7385}},
                                                                                                       color={0,0,127}));
      connect(valve_control.y, coolingStation.controlValveOpening) annotation (Line(points={{-29,-26},{-10.2222,-27.8769}},
                                                                                                       color={0,0,127}));
      annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(coordinateSystem(preserveAspectRatio=false)),
        experiment(StopTime=100000, __Dymola_Algorithm="Dassl"));
    end NormalCondition2;

    model NormalCondition3 "free cooling模式的常规工况"
      extends Modelica.Icons.Example;
      System.Base.Coolingstation_1Circuit_sum coolingStation annotation (Placement(transformation(extent={{8,-36},{90,52}})));
      Modelica.Blocks.Sources.RealExpression Twb(y=8 + 273.15)  "K，室外湿球温度，一般在19~26C之间"
                                                                    annotation (Placement(transformation(extent={{-66,34},{-30,54}})));
      Modelica.Blocks.Sources.RealExpression Act(y=4) "delT" annotation (Placement(transformation(extent={{-52,-50},{-32,-30}})));
      Modelica.Blocks.Sources.RealExpression pump2_spd(y=50) "rpm" annotation (Placement(transformation(extent={{-50,-10},{-30,10}})));
      Modelica.Blocks.Sources.RealExpression Ap(y=4) "delT" annotation (Placement(transformation(extent={{-52,-66},{-32,-46}})));
      Modelica.Blocks.Sources.RealExpression x(y=0.5)
                                                    annotation (Placement(transformation(extent={{-50,16},{-30,36}})));
      Modelica.Blocks.Sources.RealExpression Twb1(y=8 + 273.15) "K" annotation (Placement(transformation(extent={{-66,58},{-30,78}})));
      Modelica.Blocks.Sources.RealExpression fan_spd(y=50) "Hz" annotation (Placement(transformation(extent={{-50,-26},{-30,-6}})));
      Modelica.Blocks.Sources.RealExpression pump_spd1(y=50) "rpm" annotation (Placement(transformation(extent={{-50,2},{-30,22}})));
      Modelica.Blocks.Sources.RealExpression valve_control(y=3) "1/2/3-freecooling"
                                                                         annotation (Placement(transformation(extent={{-50,-36},{-30,-16}})));
    equation
      connect(Twb.y, coolingStation.Twb) annotation (Line(points={{-28.2,44},{-16,44},{-16,53.3538},{-10.2222,53.3538}},
                                                                                                                 color={0,0,127}));
      connect(coolingStation.Act, Act.y) annotation (Line(points={{-10.2222,-42.0923},{-26,-42.0923},{-26,-40},{-31,-40}},
                                                                                                color={0,0,127}));
      connect(Ap.y, coolingStation.Ap)
        annotation (Line(points={{-31,-56},{-16,-56},{-16,-56.3077},{-10.2222,-56.3077}},           color={0,0,127}));
      connect(x.y, coolingStation.x) annotation (Line(points={{-29,26},{-16,26},{-16,26.2769},{-10.2222,26.2769}},
                                                                                                    color={0,0,127}));
      connect(coolingStation.Tchws_set, Twb1.y) annotation (Line(points={{-9.76667,82.4615},{-6,82.4615},{-6,82},{-22,82},{-22,68},{-28.2,68}},
                                                                                                                          color={0,0,127}));
      connect(coolingStation.fan_rpm, fan_spd.y) annotation (Line(points={{-10.2222,-14.3385},{-29,-14.3385},{-29,-16}},
                                                                                                                     color={0,0,127}));
      connect(pump2_spd.y, coolingStation.pump2_Spd) annotation (Line(points={{-29,0},{-10.2222,-0.123077}},
                                                                                                         color={0,0,127}));
      connect(pump_spd1.y, coolingStation.pump_Spd) annotation (Line(points={{-29,12},{-10.2222,12.7385}},
                                                                                                       color={0,0,127}));
      connect(valve_control.y, coolingStation.controlValveOpening) annotation (Line(points={{-29,-26},{-10.2222,-27.8769}},
                                                                                                       color={0,0,127}));
      annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(coordinateSystem(preserveAspectRatio=false)),
        experiment(StopTime=100000, __Dymola_Algorithm="Dassl"));
    end NormalCondition3;
  end NormalCondition;
end SystemTestCase;
