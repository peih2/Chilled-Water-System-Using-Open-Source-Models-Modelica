within CoolingStation;
package Component "组件模型"
  package Data "性能曲线"
    record Chiller =
      Buildings.Fluid.Chillers.Data.ElectricEIR.Generic (
        QEva_flow_nominal =  -6682000,
        COP_nominal =         9.529,
        PLRMin =              0.10,
        PLRMinUnl =           0.10,
        PLRMax =              1.15,
        mEva_flow_nominal =   266.4,
        mCon_flow_nominal =   294.4,
        TEvaLvg_nominal =     273.15 + 18.00,
        TConEnt_nominal =     273.15 + 32.00,
        TEvaLvgMin =          273.15 + 16,
        TEvaLvgMax =          273.15 + 20,
        TConEntMin =          273.15 + 12.78,
        TConEntMax =          273.15 + 38.67,
        capFunT =             {1.000000000000, -1.2934e-15, 4.3485e-17, -8.4317e-16, 2.5907e-17, 6.7860e-19},
        EIRFunT =             {1.1159446945, -0.1154632164, 7.844710387e-04, 0.06157880362, -3.501369360e-04, 6.180556672e-04},
        EIRFunPLR =           {0.07943264269, 0.43023511436, 0.47053119806},
        etaMotor =            1.0) "冷水机组"         annotation (
      defaultComponentName="datChi",
      defaultComponentPrefixes="parameter",
      Documentation(info=
                     "<html>
Performance data for chiller model.
This data corresponds to the following EnergyPlus model:
<pre>
Chiller:Electric:EIR,
    ElectricEIRChiller McQuay WSC 471kW/5.89COP/Vanes,  !- Name
    471200,                  !- Reference Capacity {W}
    5.89,                    !- Reference COP {W/W}
    8.89,                    !- Reference Leaving Chilled Water Temperature {C}
    26.67,                   !- Reference Entering Condenser Fluid Temperature {C}
    0.01035,                 !- Reference Chilled Water Flow Rate {m3/s}
    0.01924,                 !- Reference Condenser Water Flow Rate {m3/s}
    ElectricEIRChiller McQuay WSC 471kW/5.89COP/Vanes CAPFT,  !- Cooling Capacity Function of Temperature Curve Name
    ElectricEIRChiller McQuay WSC 471kW/5.89COP/Vanes EIRFT,  !- Electric Input to Cooling Output Ratio Function of Temperature Curve Name
    ElectricEIRChiller McQuay WSC 471kW/5.89COP/Vanes EIRFPLR,  !- Electric Input to Cooling Output Ratio Function of Part Load Ratio Curve Name
    0.10,                    !- Minimum Part Load Ratio
    1.15,                    !- Maximum Part Load Ratio
    1.0,                     !- Optimum Part Load Ratio
    0.10,                    !- Minimum Unloading Ratio
    Chilled Water Side Inlet Node,  !- Chilled Water Inlet Node Name
    Chilled Water Side Outlet Node,  !- Chilled Water Outlet Node Name
    Condenser Side Inlet Node,  !- Condenser Inlet Node Name
    Condenser Side Outlet Node,  !- Condenser Outlet Node Name
    WaterCooled,             !- Condenser Type
    ,                        !- Condenser Fan Power Ratio {W/W}
    1.0,                     !- Compressor Motor Efficiency
    2.0,                     !- Leaving Chilled Water Lower Temperature Limit {C}
    ConstantFlow,            !- Chiller Flow Mode
    0.0;                     !- Design Heat Recovery Water Flow Rate {m3/s}
</pre>
</html>"));
    record ChillerPumpData "冷冻水水泵曲线"
      extends Buildings.Fluid.Movers.Data.Generic(
        final powerOrEfficiencyIsHydraulic=false,
        etaHydMet=Buildings.Fluid.Movers.BaseClasses.Types.HydraulicEfficiencyMethod.Power_VolumeFlowRate,
        power(V_flow={0.05555555556,0.1111111111,0.1666666667,0.1944444444,0.2222222222,0.250,0.2777777778,0.2936111111,0.3055555556,
              0.3333333333}, P={76250,89200,102200,
              108600,114500,119500,124400,126700,128600,131900}),
        pressure(V_flow={0.05555555556,0.1111111111,0.1666666667,0.1944444444,0.2222222222,0.250,0.2777777778,0.2936111111,0.3055555556,
              0.3333333333}, dp={1214700,710480,542680,494290,456000,423030,396340,381770,372470,350190}));

      annotation (
        defaultComponentPrefixes="parameter",
        defaultComponentName="per",
        Documentation(info="<html>
<p>Data from: <a href=\"http://productfinder.wilo.com/com/en/c000000220003ab4800010023/_000000100002c2550002003a/product.html\">http://productfinder.wilo.com/com/en/c000000220003ab4800010023/_000000100002c2550002003a/product.html</a></p>
<p>See <a href=\"modelica://Buildings.Fluid.Movers.Data.Pumps.Wilo.Stratos25slash1to6\">Buildings.Fluid.Movers.Data.Pumps.Wilo.Stratos25slash1to6 </a>for more information about how the data is derived. </p>
</html>",     revisions="<html>
<ul>
<li>
March 29, 2023, by Hongxiang Fu:<br/>
Deleted angular speed parameters with the unit rpm.
This is for
<a href=\"https://github.com/ibpsa/modelica-ibpsa/issues/1704\">IBPSA, #1704</a>.
</li>
<li>
October 14, 2021, by Hongxiang Fu:<br/>
Rewrote the statements using <code>use_powerCharacteristic</code>
to support the implementation of
<a href=\"Modelica://Buildings.Fluid.Movers.BaseClasses.Euler\">
<code>Buildings.Fluid.Movers.BaseClasses.Euler</code></a>.
This is for
<a href=\"https://github.com/lbl-srg/modelica-buildings/issues/2668\">#2668</a>.
</li>
<li>
June 01, 2017, by Iago Cupeiro:
<br/>
Changed data link to English version
</li>
<li>
February 17, 2016, by Michael Wetter:<br/>
Updated parameter names for
<a href=\"https://github.com/ibpsa/modelica-ibpsa/issues/396\">#396</a>.
</li>
<li>
December 12, 2014, by Michael Wetter:<br/>
Added <code>defaultComponentPrefixes</code> and
<code>defaultComponentName</code> annotations.
</li>
<li>April 22, 2014
    by Filip Jorissen:<br/>
       Initial version
</li>
</ul>
</html>"));
    end ChillerPumpData;

    record StoragePumpData "蓄冷水泵性能数据"
      extends Buildings.Fluid.Movers.Data.Generic(
        final powerOrEfficiencyIsHydraulic=false,
        etaHydMet=Buildings.Fluid.Movers.BaseClasses.Types.HydraulicEfficiencyMethod.Power_VolumeFlowRate,
        power(V_flow={55.55555556,111.1111111,166.6666667,194.4444444,222.2222222,250,
              277.7777778,293.6111111,305.5555556,333.3333333}, P={76250,89200,102200,
              108600,114500,119500,124400,126700,128600,131900}),
        pressure(V_flow={55.55555556,111.1111111,166.6666667,194.4444444,222.2222222,
              250,277.7777778,293.6111111,305.5555556,333.3333333}, dp={1214700,710480,
              542680,494290,456000,423030,396340,381770,372470,350190}));

      annotation (
        defaultComponentPrefixes="parameter",
        defaultComponentName="per",
        Documentation(info="<html>
<p>Data from: <a href=\"http://productfinder.wilo.com/com/en/c000000220003ab4800010023/_000000100002c2550002003a/product.html\">http://productfinder.wilo.com/com/en/c000000220003ab4800010023/_000000100002c2550002003a/product.html</a></p>
<p>See <a href=\"modelica://Buildings.Fluid.Movers.Data.Pumps.Wilo.Stratos25slash1to6\">Buildings.Fluid.Movers.Data.Pumps.Wilo.Stratos25slash1to6 </a>for more information about how the data is derived. </p>
</html>",     revisions="<html>
<ul>
<li>
March 29, 2023, by Hongxiang Fu:<br/>
Deleted angular speed parameters with the unit rpm.
This is for
<a href=\"https://github.com/ibpsa/modelica-ibpsa/issues/1704\">IBPSA, #1704</a>.
</li>
<li>
October 14, 2021, by Hongxiang Fu:<br/>
Rewrote the statements using <code>use_powerCharacteristic</code>
to support the implementation of
<a href=\"Modelica://Buildings.Fluid.Movers.BaseClasses.Euler\">
<code>Buildings.Fluid.Movers.BaseClasses.Euler</code></a>.
This is for
<a href=\"https://github.com/lbl-srg/modelica-buildings/issues/2668\">#2668</a>.
</li>
<li>
June 01, 2017, by Iago Cupeiro:
<br/>
Changed data link to English version
</li>
<li>
February 17, 2016, by Michael Wetter:<br/>
Updated parameter names for
<a href=\"https://github.com/ibpsa/modelica-ibpsa/issues/396\">#396</a>.
</li>
<li>
December 12, 2014, by Michael Wetter:<br/>
Added <code>defaultComponentPrefixes</code> and
<code>defaultComponentName</code> annotations.
</li>
<li>April 22, 2014
    by Filip Jorissen:<br/>
       Initial version
</li>
</ul>
</html>"));
    end StoragePumpData;

    record CoolingTowerPumpData "冷却水水泵曲线"
      extends Buildings.Fluid.Movers.Data.Generic(
        final powerOrEfficiencyIsHydraulic=false,
        etaHydMet=Buildings.Fluid.Movers.BaseClasses.Types.HydraulicEfficiencyMethod.Power_VolumeFlowRate,
        power(
        V_flow={0.056,
      0.111,
      0.167,
      0.194,
      0.222,
      0.250,
      0.278,
      0.306,
      0.330,
      0.333,
      0.361,
      0.389},
    P={76837.2,
      86858.0,
      96822.1,
      101804.2,
      106417.2,
      110845.7,
      114536.1,
      117673.0,
      119638.2,
      120071.8,
      121178.9,
      121491.3}),
        pressure(V_flow={
      0.056,
      0.111,
      0.167,
      0.194,
      0.222,
      0.250,
      0.278,
      0.306,
      0.330,
      0.333,
      0.361,
      0.389},
      dp={
      447463.0935,
      442916.4415,
      427814.7415,
      416488.4664,
      402225.7497,
      385446.083,
      366149.4663,
      344335.8995,
      323948.2059,
      320424.8744,
      295255.3744,
      268827.3993}));

      annotation (
        defaultComponentPrefixes="parameter",
        defaultComponentName="per",
        Documentation(info="<html>
<p>Data from: <a href=\"http://productfinder.wilo.com/com/en/c000000220003ab4800010023/_000000100002c2550002003a/product.html\">http://productfinder.wilo.com/com/en/c000000220003ab4800010023/_000000100002c2550002003a/product.html</a></p>
<p>See <a href=\"modelica://Buildings.Fluid.Movers.Data.Pumps.Wilo.Stratos25slash1to6\">Buildings.Fluid.Movers.Data.Pumps.Wilo.Stratos25slash1to6 </a>for more information about how the data is derived. </p>
</html>",     revisions="<html>
<ul>
<li>
March 29, 2023, by Hongxiang Fu:<br/>
Deleted angular speed parameters with the unit rpm.
This is for
<a href=\"https://github.com/ibpsa/modelica-ibpsa/issues/1704\">IBPSA, #1704</a>.
</li>
<li>
October 14, 2021, by Hongxiang Fu:<br/>
Rewrote the statements using <code>use_powerCharacteristic</code>
to support the implementation of
<a href=\"Modelica://Buildings.Fluid.Movers.BaseClasses.Euler\">
<code>Buildings.Fluid.Movers.BaseClasses.Euler</code></a>.
This is for
<a href=\"https://github.com/lbl-srg/modelica-buildings/issues/2668\">#2668</a>.
</li>
<li>
June 01, 2017, by Iago Cupeiro:
<br/>
Changed data link to English version
</li>
<li>
February 17, 2016, by Michael Wetter:<br/>
Updated parameter names for
<a href=\"https://github.com/ibpsa/modelica-ibpsa/issues/396\">#396</a>.
</li>
<li>
December 12, 2014, by Michael Wetter:<br/>
Added <code>defaultComponentPrefixes</code> and
<code>defaultComponentName</code> annotations.
</li>
<li>April 22, 2014
    by Filip Jorissen:<br/>
       Initial version
</li>
</ul>
</html>"));
    end CoolingTowerPumpData;

    record storagePumpData_small "550volume"
      extends Buildings.Fluid.Movers.Data.Generic(
        final powerOrEfficiencyIsHydraulic = false,
        etaHydMet = Buildings.Fluid.Movers.BaseClasses.Types.HydraulicEfficiencyMethod.Power_VolumeFlowRate,
        power(
          V_flow = {55.55555556, 111.1111111, 166.6666667, 194.4444444, 222.2222222, 250,
                    277.7777778, 293.6111111, 305.5555556, 333.3333333},
          P =      {76250, 89200, 102200, 108600, 114500, 119500, 124400, 126700, 128600, 131900}),
        pressure(
          V_flow = {55.55555556, 111.1111111, 166.6666667, 194.4444444, 222.2222222, 250,
                    277.7777778, 293.6111111, 305.5555556, 333.3333333},
          dp =     {1214700, 710480, 542680, 494290, 456000, 423030, 396340, 381770, 372470, 350190}));

      annotation (
        defaultComponentPrefixes="parameter",
        defaultComponentName="per",
        Documentation(info="..."));
    end storagePumpData_small;

    record fan_sum "Record for fan power consumption"
      extends Modelica.Icons.Record;
      parameter Real r_V[:](
        each min=0,
        each unit="1")={0,0.401,0.604,0.770,0.793,0.908,1}
        "Volumetric flow rate divided by nominal flow rate at user-selected operating points";
      parameter Real r_P[size(r_V,1)](each max=1,
      each unit="1")={0,0.401^3,0.604^3,0.770^3,0.793^3,0.908^3,1}
        "Fan relative power consumption at these flow rates such that r_P = 1 for r_V=1";
      annotation (Documentation(info="<html>
<p>
Data record for performance data that describe normalized volume flow rate versus
normalized fan power consumption.
The normalized volume flow rate <code>r_V</code> must be increasing, i.e.,
<code>r_V[i] &lt; r_V[i+1]</code>.
Both vectors, <code>r_V</code> and <code>r_P</code>
must have the same size.
</p>
</html>",
    revisions="<html>
<ul>
<li>
June 4, 2016, by Michael Wetter:<br/>
Changed <code>eta</code> to <code>r_P</code> for
<a href=\"https://github.com/lbl-srg/modelica-buildings/issues/522\">
issue 522</a>.
</li>
<li>
September 28, 2011, by Michael Wetter:<br/>
First implementation.
</li>
</ul>
</html>"));
    end fan_sum;

    record fan_winter "fan curve for winter"
      extends Modelica.Icons.Record;
      parameter Real r_V[:](
        each min=0,
        each unit="1")={0,0.758,0.906,0.951,0.969,0.997,1}
        "Volumetric flow rate divided by nominal flow rate at user-selected operating points";
      parameter Real r_P[size(r_V,1)](each max=1,
      each unit="1")={0,0.758^3,0.906^3,0.951^3,0.969^3,0.997^3,1}
        "Fan relative power consumption at these flow rates such that r_P = 1 for r_V=1";
      annotation (Documentation(info="<html>
<p>
Data record for performance data that describe normalized volume flow rate versus
normalized fan power consumption.
The normalized volume flow rate <code>r_V</code> must be increasing, i.e.,
<code>r_V[i] &lt; r_V[i+1]</code>.
Both vectors, <code>r_V</code> and <code>r_P</code>
must have the same size.
</p>
</html>",
    revisions="<html>
<ul>
<li>
June 4, 2016, by Michael Wetter:<br/>
Changed <code>eta</code> to <code>r_P</code> for
<a href=\"https://github.com/lbl-srg/modelica-buildings/issues/522\">
issue 522</a>.
</li>
<li>
September 28, 2011, by Michael Wetter:<br/>
First implementation.
</li>
</ul>
</html>"));
    end fan_winter;
  end Data;

  model ChillerWithHex "主机加板换组合模块"
    parameter Modelica.Units.SI.MassFlowRate m1_flow_nominal=200;
    parameter Modelica.Units.SI.MassFlowRate m2_flow_nominal=200;
    parameter Modelica.Units.SI.PressureDifference chidp1_nominal(displayUnit="kPa") =  60000;
    parameter Modelica.Units.SI.PressureDifference chidp2_nominal(displayUnit="kPa") =  60000;
    parameter Modelica.Units.SI.PressureDifference valdp1_nominal(displayUnit="kPa") =  1000;
    parameter Modelica.Units.SI.PressureDifference valdp2_nominal(displayUnit="kPa") =  1000;
    parameter Modelica.Units.SI.PressureDifference hexdp1_nominal(displayUnit="kPa") =  60000;
    parameter Modelica.Units.SI.PressureDifference hexdp2_nominal(displayUnit="kPa") =  60000;
    parameter Modelica.Units.SI.EnergyFlowRate Q_flow_nominal(displayUnit="kW") = 1111000;
    parameter Modelica.Units.SI.Temperature T_a1_nominal=293.15;
    parameter Modelica.Units.SI.Temperature T_a2_nominal=303.15;
    parameter Modelica.Units.SI.MassFlowRate hexm1_flow_nominal=200;
    parameter Modelica.Units.SI.MassFlowRate hexm2_flow_nominal=200;

    Buildings.Fluid.Chillers.ElectricEIR chi(
      redeclare package Medium1 = Buildings.Media.Water,
      redeclare package Medium2 = Buildings.Media.Water,
      m1_flow_nominal=m1_flow_nominal,
      m2_flow_nominal=m2_flow_nominal,
      dp1_nominal(displayUnit="kPa") = chidp1_nominal,
      dp2_nominal(displayUnit="kPa") = chidp2_nominal,
      have_switchover=false,
      per=CoolingStation.Component.Data.Chiller()) annotation (Placement(
          transformation(
          extent={{-16,16},{16,-16}},
          rotation=-90,
          origin={0,-32})));
    Modelica.Fluid.Interfaces.FluidPort_a port_a1
      annotation (Placement(transformation(extent={{-110,50},{-90,70}}),
          iconTransformation(extent={{-110,50},{-90,70}})));
    Modelica.Fluid.Interfaces.FluidPort_b port_b2 annotation (Placement(
          transformation(extent={{94,-96},{114,-76}}), iconTransformation(
            extent={{94,-96},{114,-76}})));
    Modelica.Fluid.Interfaces.FluidPort_a port_a2
      annotation (Placement(transformation(extent={{92,50},{112,70}}),
          iconTransformation(extent={{92,50},{112,70}})));
    Modelica.Fluid.Interfaces.FluidPort_b port_b1
      annotation (Placement(transformation(extent={{-110,-96},{-90,-76}}),
          iconTransformation(extent={{-110,-96},{-90,-76}})));
    Buildings.Fluid.HeatExchangers.PlateHeatExchangerEffectivenessNTU hex(
      redeclare package Medium1 = Buildings.Media.Water,
      redeclare package Medium2 = Buildings.Media.Water,
      m1_flow_nominal=hexm1_flow_nominal,
      m2_flow_nominal=hexm2_flow_nominal,
      dp1_nominal=hexdp1_nominal,
      dp2_nominal=hexdp2_nominal,
      configuration=Buildings.Fluid.Types.HeatExchangerConfiguration.CounterFlow,
      use_Q_flow_nominal=true,
      Q_flow_nominal(displayUnit="kW") = Q_flow_nominal,
      T_a1_nominal=T_a1_nominal,
      T_a2_nominal=T_a2_nominal,
      eps_nominal=1)
      annotation (Placement(transformation(extent={{16,-17},{-16,17}},
          rotation=90,
          origin={0,41})));

    Buildings.Fluid.Actuators.Valves.TwoWayLinear val1(
      redeclare package Medium = Buildings.Media.Water,
      m_flow_nominal=m1_flow_nominal,
      dpValve_nominal(displayUnit="kPa") = valdp1_nominal)
      annotation (Placement(transformation(extent={{-6,-6},{6,6}},
          rotation=-90,
          origin={-60,34})));
    Buildings.Fluid.Actuators.Valves.TwoWayLinear val2(
      redeclare package Medium = Buildings.Media.Water,
      m_flow_nominal=m1_flow_nominal,
      dpValve_nominal(displayUnit="kPa") = valdp1_nominal)
      annotation (Placement(transformation(extent={{-6,-6},{6,6}},
          rotation=0,
          origin={-40,60})));
    Buildings.Fluid.Actuators.Valves.TwoWayLinear val3(
      redeclare package Medium = Buildings.Media.Water,
      m_flow_nominal=m1_flow_nominal,
      dpValve_nominal(displayUnit="kPa") = valdp1_nominal) annotation (Placement(
          transformation(
          extent={{6,-6},{-6,6}},
          rotation=90,
          origin={70,-6})));
    Buildings.Fluid.Actuators.Valves.TwoWayLinear val4(
      redeclare package Medium = Buildings.Media.Water,
      m_flow_nominal=m1_flow_nominal,
      dpValve_nominal(displayUnit="kPa") = valdp1_nominal)
      annotation (Placement(transformation(extent={{50,10},{38,22}})));
    Modelica.Blocks.Interfaces.RealInput uL1 annotation (Placement(transformation(
            extent={{-9,-9},{9,9}},
          rotation=270,
          origin={-67,109}),                 iconTransformation(extent={{-9,-9},
              {9,9}},
          rotation=270,
          origin={-67,109})));
    Modelica.Blocks.Interfaces.RealInput uL2 annotation (Placement(transformation(
            extent={{-9,-9},{9,9}},
          rotation=-90,
          origin={-43,109}),                iconTransformation(extent={{-9,-9},
              {9,9}},
          rotation=-90,
          origin={-43,109})));
    Modelica.Blocks.Interfaces.RealInput uL3 annotation (Placement(transformation(
            extent={{-9,-9},{9,9}},
          rotation=-90,
          origin={-19,109}),               iconTransformation(extent={{-9,-9},
              {9,9}},
          rotation=-90,
          origin={-19,109})));
    Modelica.Blocks.Interfaces.RealInput uL4 annotation (Placement(transformation(
            extent={{-4,-4},{4,4}},
          rotation=-90,
          origin={44,30}),                 iconTransformation(extent={{-9,-9},
              {9,9}},
          rotation=-90,
          origin={3,109})));
    Modelica.Blocks.Interfaces.RealInput uR1 annotation (Placement(transformation(
            extent={{54,-58},{60,-52}}),     iconTransformation(extent={{-116,
              -20},{-100,-4}})));
    Modelica.Blocks.Interfaces.RealInput uR2 annotation (Placement(transformation(
            extent={{-5,-5},{5,5}},
          rotation=-90,
          origin={31,-41}),                  iconTransformation(extent={{-116,
              -36},{-100,-20}})));
    Modelica.Blocks.Interfaces.RealInput uR3 annotation (Placement(transformation(
            extent={{-4,-4},{4,4}},
          rotation=0,
          origin={-86,-26}),                 iconTransformation(extent={{-116,
              -52},{-100,-36}})));
    Modelica.Blocks.Interfaces.RealInput uR4 annotation (Placement(transformation(
            extent={{-8,-8},{8,8}},
          rotation=0,
          origin={-108,-60}),                 iconTransformation(extent={{-8,-8},
              {8,8}},
          rotation=0,
          origin={-108,-60})));
    Buildings.Fluid.Actuators.Valves.TwoWayLinear vaR1(
      redeclare package Medium = Buildings.Media.Water,
      m_flow_nominal=m1_flow_nominal,
      dpValve_nominal(displayUnit="kPa") = valdp1_nominal)
      annotation (Placement(transformation(extent={{5,-5},{-5,5}},
          rotation=90,
          origin={71,-55})));
    Buildings.Fluid.Actuators.Valves.TwoWayLinear vaR2(
      redeclare package Medium = Buildings.Media.Water,
      m_flow_nominal=m1_flow_nominal,
      dpValve_nominal(displayUnit="kPa") = valdp1_nominal)
      annotation (Placement(transformation(extent={{7,-7},{-7,7}},
          rotation=0,
          origin={31,-59})));
    Buildings.Fluid.Actuators.Valves.TwoWayLinear vaR3(
      redeclare package Medium = Buildings.Media.Water,
      m_flow_nominal=m1_flow_nominal,
      dpValve_nominal(displayUnit="kPa") = valdp1_nominal)
      annotation (Placement(transformation(extent={{-6,6},{6,-6}},
          rotation=270,
          origin={-72,-26})));
    Buildings.Fluid.Actuators.Valves.TwoWayLinear vaR4(
      redeclare package Medium = Buildings.Media.Water,
      m_flow_nominal=m2_flow_nominal,
      dpValve_nominal(displayUnit="kPa") = valdp1_nominal)
      annotation (Placement(transformation(extent={{-5,-5},{5,5}},
          rotation=0,
          origin={-43,5})));
    Modelica.Blocks.Interfaces.RealOutput y annotation (Placement(transformation(
            extent={{102,-6},{122,14}}),   iconTransformation(extent={{102,-6},
              {122,14}})));
    Modelica.Blocks.Interfaces.RealInput Tset annotation (Placement(
          transformation(
          extent={{-7,-7},{7,7}},
          rotation=-90,
          origin={5,3}), iconTransformation(extent={{-116,22},{-100,38}})));
    Modelica.Blocks.Interfaces.BooleanInput Chiswitch annotation (Placement(
          transformation(
          extent={{-7,-7},{7,7}},
          rotation=0,
          origin={-109,11}),
                          iconTransformation(
          extent={{-7,-7},{7,7}},
          rotation=0,
          origin={-109,11})));
  equation
    connect(uL1, val1.y)
      annotation (Line(points={{-67,109},{-72,109},{-72,34},{-52.8,34}},
                                                               color={0,0,127}));
    connect(uL4, val4.y) annotation (Line(points={{44,30},{44,23.2}},
                  color={0,0,127}));
    connect(uL3, val3.y)
      annotation (Line(points={{-19,109},{26,109},{26,-6},{62.8,-6}},
                                                              color={0,0,127}));
    connect(vaR1.y, uR1)
      annotation (Line(points={{65,-55},{57,-55}}, color={0,0,127}));
    connect(vaR4.y, uR4)
      annotation (Line(points={{-43,11},{-43,-22},{-43,-60},{-108,-60}},
                                                   color={0,0,127}));
    connect(vaR3.y, uR3)
      annotation (Line(points={{-79.2,-26},{-86,-26}}, color={0,0,127}));
    connect(vaR2.y, uR2)
      annotation (Line(points={{31,-50.6},{31,-41}}, color={0,0,127}));
    connect(val2.y, uL2)
      annotation (Line(points={{-40,67.2},{-40,90},{-40,109},{-43,109}},
                                                     color={0,0,127}));
    connect(chi.P, y) annotation (Line(points={{-14.4,-49.6},{-14.4,4},{112,4}},
          color={0,0,127}));
    connect(Tset, chi.TSet)
      annotation (Line(points={{5,3},{4.8,3},{4.8,-12.8}}, color={0,0,127}));
    connect(Chiswitch, chi.on) annotation (Line(points={{-109,11},{-109,-12.8},
            {-4.8,-12.8}},
          color={255,0,255}));
    connect(port_b1,port_b1)
      annotation (Line(points={{-100,-86},{-100,-86}}, color={0,127,255}));
    connect(port_a1, val2.port_a)
      annotation (Line(points={{-100,60},{-46,60}}, color={0,127,255}));
    connect(val2.port_b, hex.port_a1) annotation (Line(points={{-34,60},{-34,57},{
            -10.2,57}}, color={0,127,255}));
    connect(port_a1, val1.port_a) annotation (Line(points={{-100,60},{-76,60},{-76,
            46},{-60,46},{-60,40}}, color={0,127,255}));
    connect(val1.port_b, vaR4.port_a)
      annotation (Line(points={{-60,28},{-60,5},{-48,5}}, color={0,127,255}));
    connect(hex.port_b1, vaR4.port_a) annotation (Line(points={{-10.2,25},{-10.2,18},
            {-36,18},{-36,26},{-50,26},{-50,14},{-52,14},{-52,5},{-48,5}}, color={
            0,127,255}));
    connect(vaR4.port_b, chi.port_a1) annotation (Line(points={{-38,5},{-38,-16},{
            -9.6,-16}}, color={0,127,255}));
    connect(val1.port_b, vaR3.port_a) annotation (Line(points={{-60,28},{-60,-20},
            {-72,-20}}, color={0,127,255}));
    connect(chi.port_b1,port_b1)  annotation (Line(points={{-9.6,-48},{-9.6,-86},{
            -100,-86}}, color={0,127,255}));
    connect(vaR3.port_b,port_b1)  annotation (Line(points={{-72,-32},{-72,-86},{-100,
            -86}}, color={0,127,255}));
    connect(port_a2, val4.port_a)
      annotation (Line(points={{102,60},{102,16},{50,16}}, color={0,127,255}));
    connect(val4.port_b, hex.port_a2)
      annotation (Line(points={{38,16},{10.2,16},{10.2,25}}, color={0,127,255}));
    connect(port_a2, val3.port_a) annotation (Line(points={{102,60},{102,16},{70,16},
            {70,-4.44089e-16}}, color={0,127,255}));
    connect(hex.port_b2, val3.port_b) annotation (Line(points={{10.2,57},{10.2,58},
            {62,58},{62,4},{48,4},{48,-18},{70,-18},{70,-12}}, color={0,127,255}));
    connect(val3.port_b, vaR2.port_a) annotation (Line(points={{70,-12},{70,-18},{
            42,-18},{42,-59},{38,-59}}, color={0,127,255}));
    connect(vaR2.port_b, chi.port_a2) annotation (Line(points={{24,-59},{24,-60},{
            9.6,-60},{9.6,-48}}, color={0,127,255}));
    connect(val3.port_b, vaR1.port_a)
      annotation (Line(points={{70,-12},{70,-50},{71,-50}}, color={0,127,255}));
    connect(chi.port_b2, vaR1.port_b) annotation (Line(points={{9.6,-16},{86,-16},
            {86,-60},{71,-60}}, color={0,127,255}));
    connect(vaR1.port_b, port_b2) annotation (Line(points={{71,-60},{71,-86},
            {104,-86}}, color={0,127,255}));
    annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
            Rectangle(
            extent={{-100,100},{102,-100}},
            lineColor={28,108,200},
            fillColor={135,135,135},
            fillPattern=FillPattern.Solid), Text(
            extent={{-48,40},{58,-36}},
            textColor={0,0,0},
            textString="%name",
            textStyle={TextStyle.Bold})}),                         Diagram(
          coordinateSystem(preserveAspectRatio=false)));
  end ChillerWithHex;

  model ChillerWithHex2 "主机加板换组合模块"
    //KPIs
    Modelica.Units.SI.Power Power_chiller=chi.P;
    Modelica.Units.SI.Power Q_flow_BPHE=BPHE.Q1_flow;

    parameter Modelica.Units.SI.MassFlowRate m1_flow_nominal=200;
    parameter Modelica.Units.SI.MassFlowRate m2_flow_nominal=200;
    parameter Modelica.Units.SI.PressureDifference chidp1_nominal=60000;
    parameter Modelica.Units.SI.PressureDifference chidp2_nominal=60000;
    parameter Modelica.Units.SI.PressureDifference valdp1_nominal=1000;
    parameter Modelica.Units.SI.PressureDifference valdp2_nominal=1000;
    parameter Modelica.Units.SI.PressureDifference hexdp1_nominal=60000;
    parameter Modelica.Units.SI.PressureDifference hexdp2_nominal=60000;
    parameter Modelica.Units.SI.EnergyFlowRate Q_flow_nominal=6600000;
    parameter Modelica.Units.SI.Temperature T_a1_nominal=293.15;
    parameter Modelica.Units.SI.Temperature T_a2_nominal=303.15;
    parameter Modelica.Units.SI.MassFlowRate hexm1_flow_nominal=200;
    parameter Modelica.Units.SI.MassFlowRate hexm2_flow_nominal=200;

    Buildings.Fluid.Chillers.ElectricEIR chi(
      redeclare package Medium1 = Buildings.Media.Water,
      redeclare package Medium2 = Buildings.Media.Water,
      m1_flow_nominal=m1_flow_nominal,
      m2_flow_nominal=m2_flow_nominal,
      dp1_nominal(displayUnit="kPa") = chidp1_nominal,
      dp2_nominal(displayUnit="kPa") = chidp2_nominal,
      have_switchover=false,
      per=CoolingStation.Component.Data.Chiller()) annotation (Placement(
          transformation(
          extent={{-16,16},{16,-16}},
          rotation=-90,
          origin={0,-42})));
    Modelica.Fluid.Interfaces.FluidPort_a port_a1
      annotation (Placement(transformation(extent={{-110,60},{-90,80}}),
          iconTransformation(extent={{-110,60},{-90,80}})));
    Modelica.Fluid.Interfaces.FluidPort_b port_b1
      annotation (Placement(transformation(extent={{94,-96},{114,-76}}),
          iconTransformation(extent={{94,-96},{114,-76}})));
    Modelica.Fluid.Interfaces.FluidPort_a port_a2
      annotation (Placement(transformation(extent={{90,62},{110,82}}),
          iconTransformation(extent={{90,62},{110,82}})));
    Modelica.Fluid.Interfaces.FluidPort_b port_b2
      annotation (Placement(transformation(extent={{-110,-96},{-90,-76}}),
          iconTransformation(extent={{-110,-96},{-90,-76}})));
    Buildings.Fluid.HeatExchangers.PlateHeatExchangerEffectivenessNTU BPHE(
      redeclare package Medium1 = Buildings.Media.Water,
      redeclare package Medium2 = Buildings.Media.Water,
      m1_flow_nominal=hexm1_flow_nominal,
      m2_flow_nominal=hexm2_flow_nominal,
      dp1_nominal=hexdp1_nominal,
      dp2_nominal=hexdp2_nominal,
      configuration=Buildings.Fluid.Types.HeatExchangerConfiguration.CounterFlow,
      Q_flow_nominal=Q_flow_nominal,
      T_a1_nominal=T_a1_nominal,
      T_a2_nominal=T_a2_nominal)
                     annotation (Placement(transformation(
          extent={{16,-17},{-16,17}},
          rotation=90,
          origin={0,41})));

    Buildings.Fluid.Actuators.Valves.TwoWayLinear val1(
      redeclare package Medium = Buildings.Media.Water,
      m_flow_nominal=m1_flow_nominal,
      dpValve_nominal(displayUnit="kPa") = valdp1_nominal)
      annotation (Placement(transformation(extent={{-6,6},{6,-6}},
          rotation=-90,
          origin={-60,34})));
    Buildings.Fluid.Actuators.Valves.TwoWayLinear val2(
      redeclare package Medium = Buildings.Media.Water,
      m_flow_nominal=m1_flow_nominal,
      dpValve_nominal(displayUnit="kPa") = valdp1_nominal)
      annotation (Placement(transformation(extent={{-6,-6},{6,6}},
          rotation=0,
          origin={-48,70})));
    Buildings.Fluid.Actuators.Valves.TwoWayLinear val3(
      redeclare package Medium = Buildings.Media.Water,
      m_flow_nominal=m1_flow_nominal,
      dpValve_nominal(displayUnit="kPa") = valdp1_nominal) annotation (Placement(
          transformation(
          extent={{7,-7},{-7,7}},
          rotation=90,
          origin={71,-5})));
    Buildings.Fluid.Actuators.Valves.TwoWayLinear val4(
      redeclare package Medium = Buildings.Media.Water,
      m_flow_nominal=m1_flow_nominal,
      dpValve_nominal(displayUnit="kPa") = valdp1_nominal)
      annotation (Placement(transformation(extent={{50,10},{38,22}})));
    Buildings.Fluid.Actuators.Valves.TwoWayLinear vaR1(
      redeclare package Medium = Buildings.Media.Water,
      m_flow_nominal=m1_flow_nominal,
      dpValve_nominal(displayUnit="kPa") = valdp1_nominal)
      annotation (Placement(transformation(extent={{7,-7},{-7,7}},
          rotation=90,
          origin={71,-49})));
    Buildings.Fluid.Actuators.Valves.TwoWayLinear vaR2(
      redeclare package Medium = Buildings.Media.Water,
      m_flow_nominal=m1_flow_nominal,
      dpValve_nominal(displayUnit="kPa") = valdp1_nominal)
      annotation (Placement(transformation(extent={{7,-7},{-7,7}},
          rotation=0,
          origin={31,-61})));
    Buildings.Fluid.Actuators.Valves.TwoWayLinear vaR3(
      redeclare package Medium = Buildings.Media.Water,
      m_flow_nominal=m1_flow_nominal,
      dpValve_nominal(displayUnit="kPa") = valdp1_nominal)
      annotation (Placement(transformation(extent={{-6,6},{6,-6}},
          rotation=270,
          origin={-72,-26})));
    Buildings.Fluid.Actuators.Valves.TwoWayLinear vaR4(
      redeclare package Medium = Buildings.Media.Water,
      m_flow_nominal=m2_flow_nominal,
      dpValve_nominal(displayUnit="kPa") = valdp1_nominal)
      annotation (Placement(transformation(extent={{-5,5},{5,-5}},
          rotation=0,
          origin={-47,-27})));
    Modelica.Blocks.Interfaces.RealInput Tset annotation (Placement(
          transformation(
          extent={{-7,-7},{7,7}},
          rotation=-90,
          origin={5,3}), iconTransformation(extent={{-122,28},{-100,50}})));
    Modelica.Blocks.Interfaces.BooleanInput Chiswitch annotation (Placement(
          transformation(
          extent={{-11,-11},{11,11}},
          rotation=0,
          origin={-111,1}),
                          iconTransformation(
          extent={{-11,-11},{11,11}},
          rotation=0,
          origin={-111,1})));
    Modelica.Blocks.Interfaces.RealInput u[8]
      "模式切换阀门控制信号接口" annotation (Placement(
          transformation(extent={{-122,-52},{-100,-30}}), iconTransformation(
            extent={{-122,-52},{-100,-30}})));
    Buildings.Fluid.Sensors.Temperature senTem1(redeclare package Medium =
          Buildings.Media.Water)
      annotation (Placement(transformation(extent={{-4,74},{16,94}})));
    Buildings.Fluid.Sensors.MassFlowRate senMasFlo annotation (Placement(transformation(extent={{-36,60},{-16,80}})));
    Buildings.Fluid.Sensors.MassFlowRate senMasFlo1 annotation (Placement(transformation(extent={{32,62},{52,82}})));
    Buildings.Fluid.Sensors.MassFlowRate senMasFlo2 annotation (Placement(transformation(extent={{20,-24},{40,-4}})));
  equation
    connect(Tset, chi.TSet)
      annotation (Line(points={{5,3},{4.8,4},{4.8,-22.8}}, color={0,0,127}));
    connect(Chiswitch, chi.on) annotation (Line(points={{-111,1},{-58,1},{-58,2},{-4.8,2},{-4.8,-22.8}},
          color={255,0,255}));
    connect(port_b2, port_b2)
      annotation (Line(points={{-100,-86},{-100,-86}}, color={0,127,255}));
    connect(port_a1, val2.port_a)
      annotation (Line(points={{-100,70},{-54,70}}, color={0,127,255}));
    connect(port_a1, val1.port_a) annotation (Line(points={{-100,70},{-60,70},{-60,40}},
                                    color={0,127,255}));
    connect(val1.port_b, vaR4.port_a)
      annotation (Line(points={{-60,28},{-60,-16},{-52,-16},{-52,-27}},
                                                          color={0,127,255}));
    connect(BPHE.port_b1, vaR4.port_a) annotation (Line(points={{-10.2,25},{-10.2,-16},{-52,-16},{-52,-27}}, color={0,127,255}));
    connect(vaR4.port_b, chi.port_a1) annotation (Line(points={{-42,-27},{-9.6,-26}},
                        color={0,127,255}));
    connect(val1.port_b, vaR3.port_a) annotation (Line(points={{-60,28},{-60,-16},{-72,-16},{-72,-20}},
                        color={0,127,255}));
    connect(chi.port_b1, port_b2) annotation (Line(points={{-9.6,-58},{-8,-58},{-8,-86},{-100,-86}},
                        color={0,127,255}));
    connect(vaR3.port_b, port_b2) annotation (Line(points={{-72,-32},{-72,-86},{-100,
            -86}}, color={0,127,255}));
    connect(port_a2, val4.port_a)
      annotation (Line(points={{100,72},{100,16},{50,16}}, color={0,127,255}));
    connect(val4.port_b, BPHE.port_a2) annotation (Line(points={{38,16},{10.2,16},{10.2,25}},
                                                                                            color={0,127,255}));
    connect(port_a2, val3.port_a) annotation (Line(points={{100,72},{100,16},{71,16},{71,2}},
                                color={0,127,255}));
    connect(val3.port_b, vaR2.port_a) annotation (Line(points={{71,-12},{71,-18},{42,-18},{42,-61},{38,-61}},
                                        color={0,127,255}));
    connect(vaR2.port_b, chi.port_a2) annotation (Line(points={{24,-61},{18,-61},{18,-62},{9.6,-62},{9.6,-58}},
                                 color={0,127,255}));
    connect(val3.port_b, vaR1.port_a)
      annotation (Line(points={{71,-12},{71,-42}},          color={0,127,255}));
    connect(vaR1.port_b, port_b1)
      annotation (Line(points={{71,-56},{71,-86},{104,-86}}, color={0,127,255}));
    connect(u[1], val1.y) annotation (Line(points={{-111,-50.625},{-72,-50.625},{-72,34},{-67.2,34}},
                                                       color={0,0,127}));
    connect(u[2], val2.y) annotation (Line(points={{-111,-47.875},{-82,-47.875},{-82,-28},{-84,-28},{-84,82},{-48,82},{-48,77.2}},
                                              color={0,0,127}));
    connect(u[3], val3.y) annotation (Line(points={{-111,-45.125},{-72,-45.125},{-72,14},{32,14},{32,2},{58,2},{58,-5},{62.6,-5}},
                        color={0,0,127}));
    connect(u[4], val4.y) annotation (Line(points={{-111,-42.375},{-72,-42.375},{-72,14},{32,14},{32,23.2},{44,23.2}},
          color={0,0,127}));
    connect(u[5], vaR1.y) annotation (Line(points={{-111,-39.625},{-72,-39.625},{-72,14},{32,14},{32,2},{58,2},{58,-49},{62.6,-49}},
                            color={0,0,127}));
    connect(u[6], vaR2.y) annotation (Line(points={{-111,-36.875},{-72,-36.875},{-72,14},{32,14},{32,2},{58,2},{58,-52.6},{31,-52.6}},
                                color={0,0,127}));
    connect(u[7], vaR3.y) annotation (Line(points={{-111,-34.125},{-111,-26},{-79.2,-26}},
                          color={0,0,127}));
    connect(u[8], vaR4.y) annotation (Line(points={{-111,-31.375},{-58,-31.375},{-58,-32},{-48,-32},{-48,-33},{-47,-33}},
                                                                     color={0,
            0,127}));
    connect(senTem1.port, BPHE.port_b2) annotation (Line(points={{6,74},{6,62},{10.2,62},{10.2,57}},
                                                                                                   color={0,127,255}));
    connect(val2.port_b, senMasFlo.port_a) annotation (Line(points={{-42,70},{-36,70}}, color={0,127,255}));
    connect(senMasFlo.port_b, BPHE.port_a1) annotation (Line(points={{-16,70},{-10.2,70},{-10.2,57}}, color={0,127,255}));
    connect(BPHE.port_b2, senMasFlo1.port_a) annotation (Line(points={{10.2,57},{10.2,72},{32,72}}, color={0,127,255}));
    connect(senMasFlo1.port_b, val3.port_b) annotation (Line(points={{52,72},{60,72},{60,-16},{71,-16},{71,-12}}, color={0,127,255}));
    connect(chi.port_b2, senMasFlo2.port_a) annotation (Line(points={{9.6,-26},{8,-26},{8,-14},{20,-14}}, color={0,127,255}));
    connect(senMasFlo2.port_b, vaR1.port_b) annotation (Line(points={{40,-14},{50,-14},{50,-64},{71,-64},{71,-56}}, color={0,127,255}));
    annotation (Icon(coordinateSystem(preserveAspectRatio=false, extent={{-180,-100},{160,100}}),
                                                                  graphics={
            Rectangle(
            extent={{-100,100},{102,-100}},
            lineColor={28,108,200},
            fillColor={135,135,135},
            fillPattern=FillPattern.Solid), Text(
            extent={{-48,40},{58,-36}},
            textColor={0,0,0},
            textString="%name",
            textStyle={TextStyle.Bold})}),                         Diagram(
          coordinateSystem(preserveAspectRatio=false, extent={{-180,-100},{160,100}})));
  end ChillerWithHex2;

  model ChillerWithHex3 "主机加板换组合模块"
    //KPIs
    Modelica.Units.SI.Power Power_chiller=chi.P;
    Modelica.Units.SI.Power Q_flow_BPHE=BPHE.Q1_flow;

    parameter Modelica.Units.SI.MassFlowRate m1_flow_nominal=200;
    parameter Modelica.Units.SI.MassFlowRate m2_flow_nominal=200;
    parameter Modelica.Units.SI.PressureDifference chidp1_nominal(displayUnit="kPa") =  60000;
    parameter Modelica.Units.SI.PressureDifference chidp2_nominal(displayUnit="kPa") =  60000;
    parameter Modelica.Units.SI.PressureDifference valdp1_nominal(displayUnit="kPa") =  1000;
    parameter Modelica.Units.SI.PressureDifference valdp2_nominal(displayUnit="kPa") =  1000;
    parameter Modelica.Units.SI.PressureDifference hexdp1_nominal(displayUnit="kPa") =  60000;
    parameter Modelica.Units.SI.PressureDifference hexdp2_nominal(displayUnit="kPa") =  60000;
    parameter Modelica.Units.SI.EnergyFlowRate Q_flow_nominal(displayUnit="kW") = 1111000;
    parameter Modelica.Units.SI.Temperature T_a1_nominal=293.15;
    parameter Modelica.Units.SI.Temperature T_a2_nominal=303.15;
    parameter Modelica.Units.SI.MassFlowRate hexm1_flow_nominal=200;
    parameter Modelica.Units.SI.MassFlowRate hexm2_flow_nominal=200;

    Buildings.Fluid.Chillers.ElectricEIR chi(
      redeclare package Medium1 = Buildings.Media.Water,
      redeclare package Medium2 = Buildings.Media.Water,
      m1_flow_nominal=m1_flow_nominal,
      m2_flow_nominal=m2_flow_nominal,
      dp1_nominal(displayUnit="kPa") = chidp1_nominal,
      dp2_nominal(displayUnit="kPa") = chidp2_nominal,
      have_switchover=false,
      per=CoolingStation.Component.Data.Chiller()) annotation (Placement(
          transformation(
          extent={{-16,16},{16,-16}},
          rotation=-90,
          origin={0,-42})));
    Modelica.Fluid.Interfaces.FluidPort_a port_a1
      annotation (Placement(transformation(extent={{-110,60},{-90,80}}),
          iconTransformation(extent={{-110,60},{-90,80}})));
    Modelica.Fluid.Interfaces.FluidPort_b port_b1
      annotation (Placement(transformation(extent={{94,-96},{114,-76}}),
          iconTransformation(extent={{94,-96},{114,-76}})));
    Modelica.Fluid.Interfaces.FluidPort_a port_a2
      annotation (Placement(transformation(extent={{90,62},{110,82}}),
          iconTransformation(extent={{90,62},{110,82}})));
    Modelica.Fluid.Interfaces.FluidPort_b port_b2
      annotation (Placement(transformation(extent={{-110,-96},{-90,-76}}),
          iconTransformation(extent={{-110,-96},{-90,-76}})));
    Buildings.Fluid.HeatExchangers.PlateHeatExchangerEffectivenessNTU BPHE(
      redeclare package Medium1 = Buildings.Media.Water,
      redeclare package Medium2 = Buildings.Media.Water,
      m1_flow_nominal=hexm1_flow_nominal,
      m2_flow_nominal=hexm2_flow_nominal,
      dp1_nominal=hexdp1_nominal,
      dp2_nominal=hexdp2_nominal,
      configuration=Buildings.Fluid.Types.HeatExchangerConfiguration.CounterFlow,
      use_Q_flow_nominal=true,
      Q_flow_nominal(displayUnit="kW") = Q_flow_nominal,
      T_a1_nominal=T_a1_nominal,
      T_a2_nominal=T_a2_nominal,
      eps_nominal=0.8)
                     annotation (Placement(transformation(
          extent={{16,-17},{-16,17}},
          rotation=90,
          origin={0,41})));

    Buildings.Fluid.Actuators.Valves.TwoWayLinear val1(
      redeclare package Medium = Buildings.Media.Water,
      m_flow_nominal=m1_flow_nominal,
      dpValve_nominal(displayUnit="kPa") = valdp1_nominal)
      annotation (Placement(transformation(extent={{-6,6},{6,-6}},
          rotation=-90,
          origin={-60,34})));
    Buildings.Fluid.Actuators.Valves.TwoWayLinear val2(
      redeclare package Medium = Buildings.Media.Water,
      m_flow_nominal=m1_flow_nominal,
      dpValve_nominal(displayUnit="kPa") = valdp1_nominal)
      annotation (Placement(transformation(extent={{-6,-6},{6,6}},
          rotation=0,
          origin={-48,70})));
    Buildings.Fluid.Actuators.Valves.TwoWayLinear val3(
      redeclare package Medium = Buildings.Media.Water,
      m_flow_nominal=m1_flow_nominal,
      dpValve_nominal(displayUnit="kPa") = valdp1_nominal) annotation (Placement(
          transformation(
          extent={{7,-7},{-7,7}},
          rotation=90,
          origin={71,-5})));
    Buildings.Fluid.Actuators.Valves.TwoWayLinear val4(
      redeclare package Medium = Buildings.Media.Water,
      m_flow_nominal=m1_flow_nominal,
      dpValve_nominal(displayUnit="kPa") = valdp1_nominal)
      annotation (Placement(transformation(extent={{50,10},{38,22}})));
    Buildings.Fluid.Actuators.Valves.TwoWayLinear vaR1(
      redeclare package Medium = Buildings.Media.Water,
      m_flow_nominal=m1_flow_nominal,
      dpValve_nominal(displayUnit="kPa") = valdp1_nominal)
      annotation (Placement(transformation(extent={{7,-7},{-7,7}},
          rotation=90,
          origin={71,-49})));
    Buildings.Fluid.Actuators.Valves.TwoWayLinear vaR2(
      redeclare package Medium = Buildings.Media.Water,
      m_flow_nominal=m1_flow_nominal,
      dpValve_nominal(displayUnit="kPa") = valdp1_nominal)
      annotation (Placement(transformation(extent={{7,-7},{-7,7}},
          rotation=0,
          origin={31,-61})));
    Buildings.Fluid.Actuators.Valves.TwoWayLinear vaR3(
      redeclare package Medium = Buildings.Media.Water,
      m_flow_nominal=m1_flow_nominal,
      dpValve_nominal(displayUnit="kPa") = valdp1_nominal)
      annotation (Placement(transformation(extent={{-6,6},{6,-6}},
          rotation=270,
          origin={-72,-26})));
    Buildings.Fluid.Actuators.Valves.TwoWayLinear vaR4(
      redeclare package Medium = Buildings.Media.Water,
      m_flow_nominal=m2_flow_nominal,
      dpValve_nominal(displayUnit="kPa") = valdp1_nominal)
      annotation (Placement(transformation(extent={{-5,5},{5,-5}},
          rotation=0,
          origin={-47,-27})));
    Modelica.Blocks.Interfaces.RealInput Tset annotation (Placement(
          transformation(
          extent={{-7,-7},{7,7}},
          rotation=-90,
          origin={5,3}), iconTransformation(extent={{-122,28},{-100,50}})));
    Modelica.Blocks.Interfaces.BooleanInput Chiswitch annotation (Placement(
          transformation(
          extent={{-11,-11},{11,11}},
          rotation=0,
          origin={-111,1}),
                          iconTransformation(
          extent={{-11,-11},{11,11}},
          rotation=0,
          origin={-111,1})));
    Modelica.Blocks.Interfaces.RealInput u[8]
      "模式切换阀门控制信号接口" annotation (Placement(
          transformation(extent={{-122,-52},{-100,-30}}), iconTransformation(
            extent={{-122,-52},{-100,-30}})));
    Buildings.Fluid.Sensors.Temperature senTem1(redeclare package Medium =
          Buildings.Media.Water)
      annotation (Placement(transformation(extent={{-4,74},{16,94}})));
    Buildings.Fluid.Sensors.MassFlowRate senMasFlo annotation (Placement(transformation(extent={{-36,60},{-16,80}})));
    Buildings.Fluid.Sensors.MassFlowRate senMasFlo1 annotation (Placement(transformation(extent={{32,62},{52,82}})));
    Buildings.Fluid.Sensors.MassFlowRate senMasFlo2 annotation (Placement(transformation(extent={{20,-24},{40,-4}})));
    Buildings.Fluid.Sensors.Temperature senTem2(redeclare package Medium =
          Buildings.Media.Water)
      annotation (Placement(transformation(extent={{-20,74},{0,94}})));
    Buildings.Fluid.Sensors.Temperature senTem3(redeclare package Medium =
          Buildings.Media.Water)
      annotation (Placement(transformation(extent={{-46,20},{-26,40}})));
    Buildings.Fluid.Sensors.Temperature senTem4(redeclare package Medium =
          Buildings.Media.Water)
      annotation (Placement(transformation(extent={{20,26},{40,46}})));
  equation
    connect(Tset, chi.TSet)
      annotation (Line(points={{5,3},{4.8,4},{4.8,-22.8}}, color={0,0,127}));
    connect(Chiswitch, chi.on) annotation (Line(points={{-111,1},{-58,1},{-58,2},{-4.8,2},{-4.8,-22.8}},
          color={255,0,255}));
    connect(port_b2, port_b2)
      annotation (Line(points={{-100,-86},{-100,-86}}, color={0,127,255}));
    connect(port_a1, val2.port_a)
      annotation (Line(points={{-100,70},{-54,70}}, color={0,127,255}));
    connect(port_a1, val1.port_a) annotation (Line(points={{-100,70},{-60,70},{-60,40}},
                                    color={0,127,255}));
    connect(val1.port_b, vaR4.port_a)
      annotation (Line(points={{-60,28},{-60,-16},{-52,-16},{-52,-27}},
                                                          color={0,127,255}));
    connect(BPHE.port_b1, vaR4.port_a) annotation (Line(points={{-10.2,25},{-10.2,-16},{-52,-16},{-52,-27}}, color={0,127,255}));
    connect(vaR4.port_b, chi.port_a1) annotation (Line(points={{-42,-27},{-9.6,-26}},
                        color={0,127,255}));
    connect(val1.port_b, vaR3.port_a) annotation (Line(points={{-60,28},{-60,-16},{-72,-16},{-72,-20}},
                        color={0,127,255}));
    connect(chi.port_b1, port_b2) annotation (Line(points={{-9.6,-58},{-8,-58},{-8,-86},{-100,-86}},
                        color={0,127,255}));
    connect(vaR3.port_b, port_b2) annotation (Line(points={{-72,-32},{-72,-86},{-100,
            -86}}, color={0,127,255}));
    connect(port_a2, val4.port_a)
      annotation (Line(points={{100,72},{100,16},{50,16}}, color={0,127,255}));
    connect(val4.port_b, BPHE.port_a2) annotation (Line(points={{38,16},{10.2,16},{10.2,25}},
                                                                                            color={0,127,255}));
    connect(port_a2, val3.port_a) annotation (Line(points={{100,72},{100,16},{71,16},{71,2}},
                                color={0,127,255}));
    connect(val3.port_b, vaR2.port_a) annotation (Line(points={{71,-12},{71,-18},{42,-18},{42,-61},{38,-61}},
                                        color={0,127,255}));
    connect(vaR2.port_b, chi.port_a2) annotation (Line(points={{24,-61},{18,-61},{18,-62},{9.6,-62},{9.6,-58}},
                                 color={0,127,255}));
    connect(val3.port_b, vaR1.port_a)
      annotation (Line(points={{71,-12},{71,-42}},          color={0,127,255}));
    connect(vaR1.port_b, port_b1)
      annotation (Line(points={{71,-56},{71,-86},{104,-86}}, color={0,127,255}));
    connect(u[1], val1.y) annotation (Line(points={{-111,-50.625},{-72,-50.625},{-72,34},{-67.2,34}},
                                                       color={0,0,127}));
    connect(u[2], val2.y) annotation (Line(points={{-111,-47.875},{-82,-47.875},{-82,-28},{-84,-28},{-84,82},{-48,82},{-48,77.2}},
                                              color={0,0,127}));
    connect(u[3], val3.y) annotation (Line(points={{-111,-45.125},{-72,-45.125},{-72,14},{32,14},{32,2},{58,2},{58,-5},{62.6,-5}},
                        color={0,0,127}));
    connect(u[4], val4.y) annotation (Line(points={{-111,-42.375},{-72,-42.375},{-72,14},{32,14},{32,23.2},{44,23.2}},
          color={0,0,127}));
    connect(u[5], vaR1.y) annotation (Line(points={{-111,-39.625},{-72,-39.625},{-72,14},{32,14},{32,2},{58,2},{58,-49},{62.6,-49}},
                            color={0,0,127}));
    connect(u[6], vaR2.y) annotation (Line(points={{-111,-36.875},{-72,-36.875},{-72,14},{32,14},{32,2},{58,2},{58,-52.6},{31,-52.6}},
                                color={0,0,127}));
    connect(u[7], vaR3.y) annotation (Line(points={{-111,-34.125},{-111,-26},{-79.2,-26}},
                          color={0,0,127}));
    connect(u[8], vaR4.y) annotation (Line(points={{-111,-31.375},{-58,-31.375},{-58,-32},{-48,-32},{-48,-33},{-47,-33}},
                                                                     color={0,
            0,127}));
    connect(senTem1.port, BPHE.port_b2) annotation (Line(points={{6,74},{6,62},{10.2,62},{10.2,57}},
                                                                                                   color={0,127,255}));
    connect(val2.port_b, senMasFlo.port_a) annotation (Line(points={{-42,70},{-36,70}}, color={0,127,255}));
    connect(senMasFlo.port_b, BPHE.port_a1) annotation (Line(points={{-16,70},{-10.2,70},{-10.2,57}}, color={0,127,255}));
    connect(BPHE.port_b2, senMasFlo1.port_a) annotation (Line(points={{10.2,57},{10.2,72},{32,72}}, color={0,127,255}));
    connect(senMasFlo1.port_b, val3.port_b) annotation (Line(points={{52,72},{60,72},{60,-16},{71,-16},{71,-12}}, color={0,127,255}));
    connect(chi.port_b2, senMasFlo2.port_a) annotation (Line(points={{9.6,-26},{8,-26},{8,-14},{20,-14}}, color={0,127,255}));
    connect(senMasFlo2.port_b, vaR1.port_b) annotation (Line(points={{40,-14},{50,-14},{50,-64},{71,-64},{71,-56}}, color={0,127,255}));
    connect(senTem2.port, BPHE.port_a1) annotation (Line(points={{-10,74},{-10.2,57}}, color={0,127,255}));
    connect(senTem3.port, BPHE.port_b1) annotation (Line(points={{-36,20},{-36,12},{-10.2,12},{-10.2,25}}, color={0,127,255}));
    connect(BPHE.port_a2, senTem4.port) annotation (Line(points={{10.2,25},{10.2,16},{30,16},{30,26}}, color={0,127,255}));
    annotation (Icon(coordinateSystem(preserveAspectRatio=false, extent={{-180,-100},{160,100}}),
                                                                  graphics={
            Rectangle(
            extent={{-100,100},{102,-100}},
            lineColor={28,108,200},
            fillColor={135,135,135},
            fillPattern=FillPattern.Solid), Text(
            extent={{-48,40},{58,-36}},
            textColor={0,0,0},
            textString="%name",
            textStyle={TextStyle.Bold})}),                         Diagram(
          coordinateSystem(preserveAspectRatio=false, extent={{-180,-100},{160,100}})));
  end ChillerWithHex3;

  model StorageTankWithPump "蓄冷系统模型"
    parameter Modelica.Units.SI.MassFlowRate m1_flow_nominal=264 "额定蓄冷流量";
    parameter Modelica.Units.SI.MassFlowRate m2_flow_nominal=264 "额定释冷流量";
    parameter Modelica.Units.SI.PressureDifference val9dp_nominal(displayUnit="kPa") =  10000 "阀门9的全开时的额定阻力";
    parameter Modelica.Units.SI.PressureDifference val10dp_nominal(displayUnit="kPa") =  10000 "阀门10的全开时的额定阻力";
    parameter Modelica.Units.SI.PressureDifference tankdp_nominal(displayUnit="kPa") =  50000 "水箱的额定阻力";

    Buildings.Fluid.Storage.StratifiedEnhanced tan1(
      redeclare package Medium = Buildings.Media.Water,
      m_flow_nominal=m1_flow_nominal,
      VTan=780,
      hTan=9.35,
      dIns=0.5,
      nSeg=4)
      annotation (Placement(transformation(extent={{6,-30},{64,28}})));

    Modelica.Fluid.Interfaces.FluidPort_a port_a annotation (Placement(
          transformation(extent={{-58,-80},{-38,-60}}), iconTransformation(
            extent={{-58,-80},{-38,-60}})));
    Modelica.Fluid.Interfaces.FluidPort_b port_b annotation (Placement(
          transformation(extent={{90,52},{110,72}}), iconTransformation(
            extent={{-60,62},{-40,82}})));
    Buildings.Fluid.Actuators.Valves.TwoWayLinear val2(
      redeclare package Medium = Buildings.Media.Water,
      m_flow_nominal=m1_flow_nominal,
      dpValve_nominal(displayUnit="kPa") = val9dp_nominal)
      annotation (Placement(transformation(extent={{-6,-6},{6,6}},
          rotation=0,
          origin={-56,-40})));
    Buildings.Fluid.Movers.SpeedControlled_y mov(
      redeclare package Medium = Buildings.Media.Water,
      redeclare CoolingStation.Component.Data.StoragePumpData per,
      addPowerToMedium=false)
      annotation (Placement(transformation(extent={{-28,-88},{-48,-68}})));
    Modelica.Blocks.Interfaces.RealInput Val9 "蓄冷时打开，释冷时关闭"
      annotation (Placement(transformation(extent={{-74,28},{-50,52}}),
          iconTransformation(extent={{-74,28},{-50,52}})));
    Buildings.Fluid.Actuators.Valves.TwoWayLinear val1(
      redeclare package Medium = Buildings.Media.Water,
      m_flow_nominal=m2_flow_nominal,
      dpValve_nominal(displayUnit="kPa") = val10dp_nominal)
      annotation (Placement(transformation(extent={{6,-6},{-6,6}},
          rotation=0,
          origin={-66,-78})));
    Modelica.Blocks.Interfaces.RealInput Val10
      "蓄冷时关闭，释冷时打开"
      annotation (Placement(transformation(extent={{-74,-12},{-50,12}}),
          iconTransformation(extent={{-74,-12},{-50,12}})));
    Modelica.Blocks.Interfaces.RealInput StoragePumpSignal "蓄冷水泵控制信号"
      annotation (Placement(transformation(extent={{-74,-52},{-50,-28}}),
          iconTransformation(extent={{-74,-52},{-50,-28}})));
  equation
    connect(port_a, port_a)
      annotation (Line(points={{-48,-70},{-48,-70}}, color={0,127,255}));
    connect(port_a, val2.port_a) annotation (Line(points={{-48,-70},{-80,-70},
            {-80,-26},{-76,-26},{-76,-24},{-62,-24},{-62,-40}}, color={0,127,
            255}));
    connect(val2.port_b, tan1.port_b)
      annotation (Line(points={{-50,-40},{64,-40},{64,-1}},  color={0,127,255}));
    connect(tan1.port_a, port_b) annotation (Line(points={{6,-1},{6,62},{100,62}},
                      color={0,127,255}));
    connect(val2.y, Val9) annotation (Line(points={{-56,-32.8},{-56,40},{-62,40}},
          color={0,0,127}));
    connect(tan1.port_b, mov.port_a) annotation (Line(points={{64,-1},{64,-40},{-22,-40},{-22,-78},{-28,-78}},
                                       color={0,127,255}));
    connect(mov.port_b, val1.port_a)
      annotation (Line(points={{-48,-78},{-60,-78}}, color={0,127,255}));
    connect(val1.port_b, port_a) annotation (Line(points={{-72,-78},{-80,-78},
            {-80,-70},{-48,-70}}, color={0,127,255}));
    connect(Val10, val1.y) annotation (Line(points={{-62,0},{-78,0},{-78,-70.8},{-66,
            -70.8}},      color={0,0,127}));
    connect(StoragePumpSignal, mov.y) annotation (Line(points={{-62,-40},{-76,-40},
            {-76,-56},{-38,-56},{-38,-66}}, color={0,0,127}));
    annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
            Rectangle(
            extent={{-50,90},{68,-90}},
            lineColor={28,108,200},
            fillColor={135,135,135},
            fillPattern=FillPattern.Solid), Text(
            extent={{-24,52},{52,-58}},
            textColor={0,0,0},
            textString="Storage
System",    textStyle={TextStyle.Bold})}),                         Diagram(
          coordinateSystem(preserveAspectRatio=false)));
  end StorageTankWithPump;

  model StorageTankWithPump2 "蓄冷系统模型 updated version"
    Modelica.Units.SI.Power Power=pump.P;
    parameter Modelica.Units.SI.MassFlowRate m1_flow_nominal=264 "额定蓄冷流量";
    parameter Modelica.Units.SI.MassFlowRate m2_flow_nominal=264 "额定释冷流量";
    parameter Modelica.Units.SI.PressureDifference val9dp_nominal(displayUnit="kPa") =  10000 "阀门9的全开时的额定阻力";
    parameter Modelica.Units.SI.PressureDifference val10dp_nominal(displayUnit="kPa") =  10000 "阀门10的全开时的额定阻力";
    parameter Modelica.Units.SI.PressureDifference tankdp_nominal(displayUnit="kPa") =  50000 "水箱的额定阻力";

    Buildings.Fluid.Storage.StratifiedEnhanced tan1(
      redeclare package Medium = Buildings.Media.Water,
      allowFlowReversal=false,
      m_flow_nominal=m1_flow_nominal,
      VTan=780,
      hTan=9.35,
      dIns=0.5,
      nSeg=5,
      energyDynamics=Modelica.Fluid.Types.Dynamics.SteadyStateInitial,
      p_start=100000)
      annotation (Placement(transformation(extent={{-36,4},{30,70}})));

    Modelica.Fluid.Interfaces.FluidPort_a port_a annotation (Placement(
          transformation(extent={{-110,-10},{-90,10}}), iconTransformation(
            extent={{-110,-10},{-90,10}})));
    Modelica.Fluid.Interfaces.FluidPort_b port_b annotation (Placement(
          transformation(extent={{92,-10},{112,10}}),iconTransformation(
            extent={{-60,62},{-40,82}})));
    Buildings.Fluid.Actuators.Valves.TwoWayLinear val2(
      redeclare package Medium = Buildings.Media.Water,
      m_flow_nominal=m1_flow_nominal,
      dpValve_nominal(displayUnit="kPa") = val9dp_nominal)
      annotation (Placement(transformation(extent={{-6,-6},{6,6}},
          rotation=0,
          origin={-8,-34})));
    Buildings.Fluid.Movers.SpeedControlled_y pump(
      redeclare package Medium = Buildings.Media.Water,
      redeclare CoolingStation.Component.Data.StoragePumpData per,
      addPowerToMedium=false) annotation (Placement(transformation(extent={{14,-88},{-6,-68}})));
    Modelica.Blocks.Interfaces.RealInput Val9 "蓄冷时打开，释冷时关闭"
      annotation (Placement(transformation(extent={{-124,82},{-100,106}}),
          iconTransformation(extent={{-124,82},{-100,106}})));
    Buildings.Fluid.Actuators.Valves.TwoWayLinear val1(
      redeclare package Medium = Buildings.Media.Water,
      m_flow_nominal=m2_flow_nominal,
      dpValve_nominal(displayUnit="kPa") = val10dp_nominal)
      annotation (Placement(transformation(extent={{6,-6},{-6,6}},
          rotation=0,
          origin={-36,-78})));
    Modelica.Blocks.Interfaces.RealInput Val10
      "蓄冷时关闭，释冷时打开"
      annotation (Placement(transformation(extent={{-124,60},{-100,84}}),
          iconTransformation(extent={{-124,60},{-100,84}})));
    Modelica.Blocks.Interfaces.RealInput StoragePump_POS "蓄冷水泵控制信号"
      annotation (Placement(transformation(extent={{-124,38},{-100,62}}), iconTransformation(extent={{-124,38},{-100,62}})));
    Modelica.Blocks.Sources.RealExpression valve2_opening(y=Val9) annotation (Placement(transformation(extent={{-42,-24},{-22,-4}})));
    Modelica.Blocks.Sources.RealExpression pump_pos(y=StoragePump_POS) annotation (Placement(transformation(extent={{28,-62},{8,-42}})));
    Modelica.Blocks.Sources.RealExpression valve1_opening(y=Val10) annotation (Placement(transformation(extent={{-60,-64},{-40,-44}})));
    Buildings.Fluid.Actuators.Valves.TwoWayLinear val3(
      redeclare package Medium = Buildings.Media.Water,
      m_flow_nominal=m1_flow_nominal,
      dpValve_nominal(displayUnit="kPa") = val9dp_nominal)
      annotation (Placement(transformation(extent={{-6,-6},{6,6}},
          rotation=0,
          origin={62,36})));
    Modelica.Blocks.Sources.RealExpression realExpression(y=1) annotation (Placement(transformation(extent={{40,54},{60,74}})));
  equation
    connect(port_a, port_a)
      annotation (Line(points={{-100,0},{-100,0}},   color={0,127,255}));
    connect(port_a, val2.port_a) annotation (Line(points={{-100,0},{-80,0},{-80,-34},{-14,-34}},
                                                                color={0,127,
            255}));
    connect(pump.port_b, val1.port_a) annotation (Line(points={{-6,-78},{-30,-78}}, color={0,127,255}));
    connect(val1.port_b, port_a) annotation (Line(points={{-42,-78},{-80,-78},{-80,0},{-100,0}},
                                  color={0,127,255}));
    connect(valve2_opening.y, val2.y) annotation (Line(points={{-21,-14},{-8,-14},{-8,-26.8}}, color={0,0,127}));
    connect(pump.y, pump_pos.y) annotation (Line(points={{4,-66},{6,-66},{6,-52},{7,-52}}, color={0,0,127}));
    connect(valve1_opening.y, val1.y) annotation (Line(points={{-39,-54},{-36,-54},{-36,-70.8}}, color={0,0,127}));
    connect(val2.port_b, tan1.port_a) annotation (Line(points={{-2,-34},{4,-34},{4,0},{-44,0},{-44,70},{-3,70}},
                                                                                                           color={0,127,255}));
    connect(pump.port_a, tan1.port_a) annotation (Line(points={{14,-78},{34,-78},{34,0},{-44,0},{-44,70},{-3,70}},  color={0,127,255}));
    connect(tan1.port_b, val3.port_a) annotation (Line(points={{-3,4},{56,4},{56,36}},   color={0,127,255}));
    connect(val3.port_b, port_b) annotation (Line(points={{68,36},{88,36},{88,0},{102,0}}, color={0,127,255}));
    connect(realExpression.y, val3.y) annotation (Line(points={{61,64},{66,64},{66,48},{62,48},{62,43.2}}, color={0,0,127}));
    annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
            Rectangle(
            extent={{-50,90},{68,-90}},
            lineColor={28,108,200},
            fillColor={135,135,135},
            fillPattern=FillPattern.Solid), Text(
            extent={{-24,52},{52,-58}},
            textColor={0,0,0},
            textString="Storage
System",    textStyle={TextStyle.Bold})}),                         Diagram(
          coordinateSystem(preserveAspectRatio=false)));
  end StorageTankWithPump2;

  model ModelSwitch "三种模式切换时的阀门控制模块"
    Modelica.Blocks.Interfaces.RealInput u
      "模式信号：1-冷水机组制冷运行；2-部分自然冷却运行；3-全部自然冷却运行"    annotation (Placement(transformation(extent={{-100,-20},{-60,20}})));
    Modelica.Blocks.Interfaces.RealOutput y[8]
      "八个阀门的控制信号：1表示打开，0表示关闭" annotation (
        Placement(transformation(extent={{60,-20},{100,20}}), iconTransformation(
            extent={{60,-20},{100,20}})));
    parameter Real chillerMode[8]={1,0,1,0,0,1,0,1}    "冷水机组制冷运行时的阀门状态";
    parameter Real partialFreeCoolingMode[8]={0,1,0,1,0,1,0,1}    "部分自然冷却运行时的阀门状态";
    parameter Real fullFreeCoolingMode[8]={0,1,0,1,1,0,1,0}     "全部自然冷却运行时的阀门状态";
    parameter Real defaultMode[8]={0,0,0,0,0,0,0,0}     "默认/故障状态下的阀门状态";
    Boolean isModeValid "指示当前模式是否有效";
  equation
    isModeValid = (u >= 1) and (u <= 3) and (abs(u - floor(u)) < 1e-6);
    if u == 1 then
      y = chillerMode;
    elseif u == 2 then
      y = partialFreeCoolingMode;
    elseif u == 3 then
      y = fullFreeCoolingMode;
    else
      y = defaultMode;
    end if;
    annotation (
      Icon(coordinateSystem(preserveAspectRatio=false), graphics={Rectangle(
            extent={{-60,36},{60,-40}},
            lineColor={28,108,200},
            fillColor={135,135,135},
            fillPattern=FillPattern.Solid), Text(
            extent={{-44,26},{46,-24}},
            textColor={0,0,0},
            textString="Mode
Switch",    textStyle={TextStyle.Bold})}),
      Diagram(coordinateSystem(preserveAspectRatio=false)),
      Documentation(info="该模块根据输入的模式信号u控制8个阀门的开关状态。\n
            模式说明：\n
            - 模式1（冷水机组制冷）：阀门状态为[1,0,1,0,0,1,0,1]\n
            - 模式2（部分自然冷却）：阀门状态为[0,1,0,1,0,1,0,1]\n
            - 模式3（全部自然冷却）：阀门状态为[0,1,0,1,1,0,1,0]\n
            - 无效模式：所有阀门关闭，状态为[0,0,0,0,0,0,0,0]"));
  end ModelSwitch;

  model Flowchange
  import Modelica.Fluid;

    // 声明通用流体端口，使用可替换的介质定义
    replaceable package Medium =    Modelica.Media.Interfaces.PartialMedium "Medium in the component"
        annotation (choices(
          choice(redeclare package Medium = Buildings.Media.Air "Moist air"),
          choice(redeclare package Medium = Buildings.Media.Water "Water"),
          choice(redeclare package Medium =
              Buildings.Media.Antifreeze.PropyleneGlycolWater (
                property_T=293.15,
                X_a=0.40)
                "Propylene glycol water, 40% mass fraction")));

    Modelica.Fluid.Interfaces.FluidPort_a port_a(redeclare package Medium = Medium) annotation (Placement(
          transformation(extent={{-100,-14},{-72,14}}), iconTransformation(extent={{-100,
              -14},{-72,14}})));
    Modelica.Fluid.Interfaces.FluidPort_b port_b(redeclare package Medium = Medium) annotation (Placement(
          transformation(extent={{74,-14},{100,12}}), iconTransformation(extent={{74,-14},
              {100,12}})));
    Modelica.Units.SI.Temperature Ta;
    Modelica.Units.SI.Temperature Tb;

    Modelica.Blocks.Interfaces.RealInput n annotation (Placement(
          transformation(
          extent={{-13,-13},{13,13}},
          rotation=-90,
          origin={-1,43}), iconTransformation(
          extent={{-13,-13},{13,13}},
          rotation=-90,
          origin={-1,43})));
  equation
    port_b.m_flow=-n* port_a.m_flow;
    port_b.p=port_a.p;
    Ta=Modelica.Media.Water.ConstantPropertyLiquidWater.temperature_phX(port_a.p,inStream(port_a.h_outflow),port_a.Xi_outflow);
    Ta=Tb;
    //inStream(port_b.h_outflow)=port_b.h_outflow;
    //inStream(port_b.h_outflow)=port_a.h_outflow;
    port_a.h_outflow=Modelica.Media.Water.ConstantPropertyLiquidWater.specificEnthalpy_pTX(port_a.p,Ta,port_a.Xi_outflow);
    port_b.h_outflow=Modelica.Media.Water.ConstantPropertyLiquidWater.specificEnthalpy_pTX(port_b.p,Tb,port_b.Xi_outflow);
    //inStream(port_b.h_outflow)=port_a.h_outflow;
    //inStream(port_a.h_outflow)=port_b.h_outflow;
    port_a.Xi_outflow=port_b.Xi_outflow;
    port_a.C_outflow=port_b.C_outflow;

    annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={Line(
              points={{-80,40}}, color={28,108,200}), Polygon(
            points={{-80,40},{-80,-40},{80,-20},{80,20},{-80,40}},
            lineColor={0,0,0},
            fillColor={0,128,255},
            fillPattern=FillPattern.Solid)}),                      Diagram(
          coordinateSystem(preserveAspectRatio=false)));
  end Flowchange;

  model MultipleChiller "多台同型号冷水机组并联模型"
    Chiller.SingleChiller singleChiller annotation (Placement(transformation(extent={{-48,-36},{34,40}})));
    Modelica.Blocks.Interfaces.RealInput u1
      "设备运行模式信号：1、2、3" annotation (Placement(
          transformation(extent={{-120,70},{-100,90}}), iconTransformation(
            extent={{-120,56},{-100,76}})));
    Modelica.Blocks.Interfaces.RealInput u2 "冷却塔变频信号"
      annotation (Placement(transformation(extent={{-120,46},{-100,66}}),
          iconTransformation(extent={{-120,32},{-100,52}})));
    Modelica.Blocks.Interfaces.RealInput Cpump "冷冻水泵控制信号"
      annotation (Placement(transformation(extent={{-124,20},{-100,44}}),
          iconTransformation(extent={{-120,8},{-100,28}})));
    Modelica.Blocks.Interfaces.RealInput CTpump "冷却水泵控制信号"
      annotation (Placement(transformation(extent={{-120,-4},{-100,16}}),
          iconTransformation(extent={{-120,-18},{-100,2}})));
    Modelica.Blocks.Interfaces.BooleanInput u "冷水机组开关信号"
      annotation (Placement(transformation(extent={{-120,-30},{-100,-10}}),
          iconTransformation(extent={{-120,-44},{-100,-24}})));
    Modelica.Blocks.Interfaces.RealInput Tset
      "冷水机组出水温度设定值，K" annotation (Placement(
          transformation(extent={{-120,-60},{-100,-40}}), iconTransformation(
            extent={{-120,-74},{-100,-54}})));
    Modelica.Blocks.Interfaces.RealInput Twb "室外空气湿球温度，K"
      annotation (Placement(transformation(extent={{-120,-84},{-100,-64}}),
          iconTransformation(extent={{-120,-98},{-100,-78}})));
    Modelica.Fluid.Interfaces.FluidPort_b port_b
      annotation (Placement(transformation(extent={{90,-70},{110,-50}}),
          iconTransformation(extent={{90,-84},{110,-64}})));
    Modelica.Fluid.Interfaces.FluidPort_a port_a
      annotation (Placement(transformation(extent={{90,50},{110,70}}),
          iconTransformation(extent={{90,36},{110,56}})));
    Modelica.Blocks.Interfaces.IntegerInput n "主机开启台数"
      annotation (Placement(transformation(extent={{-120,78},{-100,98}}),
          iconTransformation(extent={{-120,78},{-100,98}})));
    Flowchange flowchange annotation (Placement(transformation(
          extent={{-10,10},{10,-10}},
          rotation=180,
          origin={68,60})));
    Flowchange flowchange1 annotation (Placement(transformation(
          extent={{10,10},{-10,-10}},
          rotation=180,
          origin={68,-26})));
    Modelica.Blocks.Math.Division division
      annotation (Placement(transformation(extent={{-18,62},{2,82}})));
    Modelica.Blocks.Sources.Constant const(k=1)
      annotation (Placement(transformation(extent={{-56,82},{-46,92}})));
    Modelica.Blocks.Math.IntegerToReal integerToReal
      annotation (Placement(transformation(extent={{-56,56},{-44,68}})));
  equation
    connect(singleChiller.u1, u1) annotation (Line(points={{-52.1,32.4},{-94,
            32.4},{-94,80},{-110,80}}, color={0,0,127}));
    connect(singleChiller.u2, u2) annotation (Line(points={{-52.1,23.28},{-94,
            23.28},{-94,30},{-96,30},{-96,56},{-110,56}}, color={0,0,127}));
    connect(singleChiller.Cpump, Cpump) annotation (Line(points={{-52.1,14.16},
            {-66,14.16},{-66,32},{-112,32}}, color={0,0,127}));
    connect(singleChiller.CTpump, CTpump) annotation (Line(points={{-52.1,
            4.28},{-96,4.28},{-96,6},{-110,6}}, color={0,0,127}));
    connect(singleChiller.u, u) annotation (Line(points={{-52.1,-5.6},{-94,
            -5.6},{-94,-20},{-110,-20}}, color={255,0,255}));
    connect(singleChiller.Tset, Tset) annotation (Line(points={{-52.1,-17},{
            -52.1,-18},{-90,-18},{-90,-50},{-110,-50}}, color={0,0,127}));
    connect(singleChiller.Twb, Twb) annotation (Line(points={{-52.1,-26.12},{
            -88,-26.12},{-88,-74},{-110,-74}}, color={0,0,127}));
    connect(port_a, flowchange.port_a)
      annotation (Line(points={{100,60},{76.6,60}}, color={0,127,255}));
    connect(flowchange.port_b, singleChiller.port_a) annotation (Line(points=
            {{59.3,59.9},{44,59.9},{44,24.8},{34,24.8}}, color={0,127,255}));
    connect(singleChiller.port_b, flowchange1.port_a) annotation (Line(points=
           {{34,-20.8},{58,-20.8},{58,-26},{59.4,-26}}, color={0,127,255}));
    connect(flowchange1.port_b, port_b) annotation (Line(points={{76.7,-26.1},
            {86,-26.1},{86,-60},{100,-60}}, color={0,127,255}));
    connect(const.y, division.u1) annotation (Line(points={{-45.5,87},{-26,87},
            {-26,78},{-20,78}}, color={0,0,127}));
    connect(n, integerToReal.u) annotation (Line(points={{-110,88},{-88,88},{
            -88,62},{-57.2,62}}, color={255,127,0}));
    connect(integerToReal.y, division.u2) annotation (Line(points={{-43.4,62},
            {-26,62},{-26,66},{-20,66}}, color={0,0,127}));
    connect(division.y, flowchange.n) annotation (Line(points={{3,72},{54,72},
            {54,74},{68.1,74},{68.1,64.3}}, color={0,0,127}));
    connect(integerToReal.y, flowchange1.n) annotation (Line(points={{-43.4,
            62},{-26,62},{-26,56},{52,56},{52,-12},{67.9,-12},{67.9,-21.7}},
          color={0,0,127}));
    annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
            Rectangle(
            extent={{-100,100},{100,-100}},
            lineColor={28,108,200},
            fillColor={135,135,135},
            fillPattern=FillPattern.Solid), Text(
            extent={{-88,56},{94,-52}},
            textColor={0,0,0},
            textString="N-Chiller Groups",
            textStyle={TextStyle.Bold})}),                         Diagram(
          coordinateSystem(preserveAspectRatio=false)));
  end MultipleChiller;

  model User_onepipeflow
    //configuration
    parameter Modelica.Units.SI.MassFlowRate m_flow_nominal=150 "nominal value";
    parameter Modelica.Units.SI.PressureDifference dp_nominal=380000;
    Modelica.Units.SI.Power Q_flow=pip.conPipWal[1].Q_flow+pip1.conPipWal[1].Q_flow;

    Modelica.Fluid.Interfaces.FluidPort_a port_a annotation (Placement(transformation(extent={{-110,-10},{-90,10}})));
    Modelica.Fluid.Interfaces.FluidPort_b port_b annotation (Placement(transformation(extent={{90,-10},{110,10}})));
    Buildings.Fluid.Actuators.Valves.TwoWayLinear val1(
      redeclare package Medium = Buildings.Media.Water,
      m_flow_nominal=m_flow_nominal,
      dpValve_nominal=5)  annotation (Placement(transformation(extent={{8,-20},{34,6}})));
    Buildings.Fluid.FixedResistances.Pipe pip1(
      redeclare package Medium = Buildings.Media.Water,
      m_flow_nominal=m_flow_nominal,
      dp_nominal=dp_nominal,
      nSeg=1,
      thicknessIns=0.01,
      lambdaIns=1,
      length=10) annotation (Placement(transformation(extent={{-48,-22},{-18,8}})));
    Modelica.Blocks.Sources.RealExpression realExpression1(y=1) annotation (Placement(transformation(extent={{-12,4},{8,24}})));
    PrescribedHeatFlow prescribedHeatFlow(T_ref=T_ref, alpha=1000) annotation (Placement(transformation(extent={{-64,34},{-44,54}})));
    Modelica.Blocks.Sources.RealExpression realExpression2(y=Load)  annotation (Placement(transformation(extent={{-70,50},{-50,70}})));
    Modelica.Units.SI.Temperature portb_T;
    Modelica.Units.SI.Temperature T_ref;
    Modelica.Blocks.Sources.RealExpression realExpression3(y=if n > 2 then 1 else 0)
      annotation (Placement(transformation(extent={{-12,-32},{8,-12}})));
    Modelica.Blocks.Interfaces.RealInput Load
      annotation (Placement(transformation(extent={{-116,18},{-86,48}}),
      iconTransformation(extent={{-116,18},{-86,48}})));
  equation
      Load*1000=4341*pip.m_flow*(-pip.sta_a.T +portb_T);
      Load*1000=(T_ref-portb_T)*pip.conPipWal[1].G;
    connect(port_a, pip1.port_a) annotation (Line(points={{-100,0},{-100,-7},{-48,-7}},   color={0,127,255}));
    connect(pip1.port_b, val1.port_a) annotation (Line(points={{-18,-7},{8,-7}},   color={0,127,255}));
    connect(val1.port_b, port_b) annotation (Line(points={{34,-7},{66,-7},{66,-6},{100,-6},{100,0}},     color={0,127,255}));
    connect(realExpression1.y, val1.y) annotation (Line(points={{9,14},{20,14},{20,8.6},{21,8.6}},   color={0,0,127}));
    connect(prescribedHeatFlow.port, pip1.heatPort)
      annotation (Line(points={{-44,44},{-33,44},{-33,0.5}},                           color={191,0,0}));
    connect(prescribedHeatFlow.Q_flow, realExpression2.y) annotation (Line(points={{-64,44},{-74,44},{-74,74},{-42,74},{-42,60},{-49,60}},
                                                                                                       color={0,0,127}));
    annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
                                            Text(
            extent={{-72,80},{70,-88}},
            textColor={0,0,0},
            textString="Chiller
Hex
CTower
Pump",      textStyle={TextStyle.Bold}),
            Rectangle(
            extent={{-100,100},{100,-102}},
            lineColor={28,108,200},
            fillColor={135,135,135},
            fillPattern=FillPattern.Solid),
          Text(
            extent={{-74,30},{70,-84}},
            textColor={0,0,0},
            textString="User
",          textStyle={TextStyle.Bold})}),                         Diagram(coordinateSystem(preserveAspectRatio=false)));
  end User_onepipeflow;

  model PrescribedHeatFlow "Prescribed heat flow boundary condition"
    input Modelica.Units.SI.Temperature T_ref "Reference temperature";
    parameter Modelica.Units.SI.LinearTemperatureCoefficient alpha=0 "Temperature coefficient of heat flow rate";
    Modelica.Blocks.Interfaces.RealInput Q_flow(unit="W")
          annotation (Placement(transformation(
          origin={-100,0},
          extent={{20,-20},{-20,20}},
          rotation=180)));
    Modelica.Thermal.HeatTransfer.Interfaces.HeatPort_b port annotation (Placement(transformation(extent={{90,-10},{110,10}})));
  equation
    port.Q_flow = -Q_flow*(1 + alpha*(port.T - T_ref));
    annotation (
      Icon(coordinateSystem(preserveAspectRatio=true, extent={{-100,-100},{
              100,100}}), graphics={
          Line(
            points={{-60,-20},{40,-20}},
            color={191,0,0},
            thickness=0.5),
          Line(
            points={{-60,20},{40,20}},
            color={191,0,0},
            thickness=0.5),
          Line(
            points={{-80,0},{-60,-20}},
            color={191,0,0},
            thickness=0.5),
          Line(
            points={{-80,0},{-60,20}},
            color={191,0,0},
            thickness=0.5),
          Polygon(
            points={{40,0},{40,40},{70,20},{40,0}},
            lineColor={191,0,0},
            fillColor={191,0,0},
            fillPattern=FillPattern.Solid),
          Polygon(
            points={{40,-40},{40,0},{70,-20},{40,-40}},
            lineColor={191,0,0},
            fillColor={191,0,0},
            fillPattern=FillPattern.Solid),
          Rectangle(
            extent={{70,40},{90,-40}},
            lineColor={191,0,0},
            fillColor={191,0,0},
            fillPattern=FillPattern.Solid),
          Text(
            extent={{-150,100},{150,60}},
            textString="%name",
            textColor={0,0,255})}),
      Documentation(info="<html>
<p>
This model allows a specified amount of heat flow rate to be \"injected\"
into a thermal system at a given port.  The amount of heat
is given by the input signal Q_flow into the model. The heat flows into the
component to which the component PrescribedHeatFlow is connected,
if the input signal is positive.
</p>
<p>
If parameter alpha is &lt;&gt; 0, the heat flow is multiplied by (1 + alpha*(port.T - T_ref))
in order to simulate temperature dependent losses (which are given with respect to reference temperature T_ref).
</p>
</html>"));
  end PrescribedHeatFlow;

  package User
    model User_1pipe_Load
      //configuration
      parameter Modelica.Units.SI.MassFlowRate m_flow_nominal=150 "nominal value";
      parameter Modelica.Units.SI.PressureDifference dp_nominal=305000;
      Modelica.Units.SI.Power Q_flow=pip.conPipWal[1].Q_flow;
      Modelica.Fluid.Interfaces.FluidPort_a port_a
        annotation (Placement(transformation(extent={{-110,-10},{-90,10}})));
      Modelica.Fluid.Interfaces.FluidPort_b port_b
        annotation (Placement(transformation(extent={{90,-8},{110,12}})));
      Buildings.Fluid.Actuators.Valves.TwoWayLinear val2(
        redeclare package Medium = Buildings.Media.Water,
        m_flow_nominal=m_flow_nominal,
        dpValve_nominal=5)  annotation (Placement(transformation(extent={{4,-12},{30,14}})));
      Buildings.Fluid.FixedResistances.Pipe pip(
        redeclare package Medium = Buildings.Media.Water,
        m_flow_nominal=m_flow_nominal,
        m_flow_small=0.1,
        dp_nominal=dp_nominal,
        nSeg=1,
        thicknessIns=0.01,
        lambdaIns=1,
        length=10) annotation (Placement(transformation(extent={{-48,-14},{-18,16}})));
      Modelica.Blocks.Sources.RealExpression realExpression1(y=1) annotation (Placement(transformation(extent={{-10,20},{10,40}})));
      PrescribedHeatFlow prescribedHeatFlow(T_ref=T_ref, alpha=100) annotation (Placement(transformation(extent={{-60,70},{-40,90}})));
      Modelica.Blocks.Sources.RealExpression realExpression2(y=Load)  annotation (Placement(transformation(extent={{-86,86},{-66,106}})));
      Modelica.Units.SI.Temperature portb_T(start=40+273.15);
      Modelica.Units.SI.Temperature T_ref;
      Modelica.Blocks.Interfaces.RealInput Load
        annotation (Placement(transformation(extent={{-116,18},{-86,48}}),
        iconTransformation(extent={{-116,18},{-86,48}})));
      Modelica.Units.SI.MassFlowRate m_flow(start=2000e16);
    equation
      m_flow=pip.m_flow;
        Load*1000=4341*m_flow*(-pip.sta_a.T + portb_T);
        Load*1000=(T_ref - portb_T)*pip.conPipWal[1].G;
      connect(port_a, pip.port_a) annotation (Line(points={{-100,0},{-100,1},{-48,1}}, color={0,127,255}));
      connect(pip.port_b, val2.port_a) annotation (Line(points={{-18,1},{4,1}}, color={0,127,255}));
      connect(val2.port_b, port_b) annotation (Line(points={{30,1},{66,1},{66,2},
              {100,2}},                                                                                    color={0,127,255}));
      connect(realExpression1.y,val2. y) annotation (Line(points={{11,30},{16,30},{16,20},{17,20},{17,16.6}},
                                                                                                       color={0,0,127}));
      connect(prescribedHeatFlow.port, pip.heatPort)
        annotation (Line(points={{-40,80},{-40,66},{-52,66},{-52,12},{-33,12},{-33,8.5}}, color={191,0,0}));
      connect(prescribedHeatFlow.Q_flow, realExpression2.y) annotation (Line(points={{-60,80},{-62,80},{-62,96},{-65,96}},
                                                                                                         color={0,0,127}));
      annotation (Icon(coordinateSystem(preserveAspectRatio=false, extent={{
                -140,-100},{120,120}}),                             graphics={
                                              Text(
              extent={{-72,80},{70,-88}},
              textColor={0,0,0},
              textString="Chiller
Hex
CTower
Pump",        textStyle={TextStyle.Bold}),
              Rectangle(
              extent={{-100,100},{100,-102}},
              lineColor={28,108,200},
              fillColor={135,135,135},
              fillPattern=FillPattern.Solid),
            Text(
              extent={{-74,30},{70,-84}},
              textColor={0,0,0},
              textString="User
",            textStyle={TextStyle.Bold})}),                         Diagram(coordinateSystem(preserveAspectRatio=false, extent={
                {-140,-100},{120,120}})));
    end User_1pipe_Load;

    model User_1pipe_Tref
      //configuration
      parameter Modelica.Units.SI.MassFlowRate m_flow_nominal=296;
      parameter Modelica.Units.SI.PressureDifference dp_nominal=305000;

      Buildings.Fluid.FixedResistances.Pipe pip(
        redeclare package Medium = Buildings.Media.Water,
        m_flow_nominal=m_flow_nominal,
        dp_nominal=dp_nominal,
        nSeg=2,
        thicknessIns=0.01,
        lambdaIns=1,
        length=10)                              annotation (Placement(transformation(extent={{-44,-16},{-14,14}})));
      Buildings.Fluid.Actuators.Valves.TwoWayLinear val(
        redeclare package Medium = Buildings.Media.Water,
        m_flow_nominal=m_flow_nominal,
        dpValve_nominal=5)  annotation (Placement(transformation(extent={{12,-14},{38,12}})));
      Modelica.Fluid.Interfaces.FluidPort_a port_a annotation (Placement(transformation(extent={{-108,-12},{-88,8}})));
      Modelica.Fluid.Interfaces.FluidPort_b port_b annotation (Placement(transformation(extent={{92,-12},{112,8}})));
      Modelica.Blocks.Sources.RealExpression realExpression(y=1) annotation (Placement(transformation(extent={{-10,12},{10,32}})));
      PrescribedHeatFlow prescribedHeatFlow(T_ref=Tref, alpha=1000) annotation (Placement(transformation(extent={{-58,34},{-38,54}})));
      Modelica.Blocks.Sources.RealExpression realExpression2(y=5000e3)
                                                                      annotation (Placement(transformation(extent={{-88,74},{-68,94}})));
      Modelica.Blocks.Interfaces.RealInput Tref
        annotation (Placement(transformation(extent={{-114,-54},{-84,-24}}),
                                                                           iconTransformation(extent={{-114,-54},{-84,-24}})));
    //   Modelica.Units.SI.Temperature portb_T;
    //   Modelica.Units.SI.Temperature T_ref;
    equation
    //   Tref*1000/2=4341*pip.m_flow*(-pip.sta_a.T +portb_T);
    //   Tref*1000/2=(T_ref-portb_T)*9000*pipe1.surfaceAreas[1];
      connect(pip.port_b, val.port_a) annotation (Line(points={{-14,-1},{12,-1}},                color={0,127,255}));
      connect(port_a, pip.port_a) annotation (Line(points={{-98,-2},{-98,-1},{-44,-1}},  color={0,127,255}));
      connect(val.port_b, port_b) annotation (Line(points={{38,-1},{102,-1},{102,-2}},color={0,127,255}));
      connect(realExpression.y, val.y) annotation (Line(points={{11,22},{10,22},{10,24},{24,24},{24,18},{25,18},{25,14.6}},
                                                                                                                         color={0,0,127}));
      connect(prescribedHeatFlow.port, pip.heatPort) annotation (Line(points={{-38,44},{-29,44},{-29,6.5}},  color={191,0,0}));
      connect(prescribedHeatFlow.Q_flow, realExpression2.y) annotation (Line(points={{-58,44},{-64,44},{-64,78},{-62,78},{-62,84},{-67,84}},
                                                                                                         color={0,0,127}));
      annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
                                              Text(
              extent={{-72,80},{70,-88}},
              textColor={0,0,0},
              textString="Chiller
Hex
CTower
Pump",        textStyle={TextStyle.Bold}),
              Rectangle(
              extent={{-100,100},{100,-102}},
              lineColor={28,108,200},
              fillColor={135,135,135},
              fillPattern=FillPattern.Solid),
            Text(
              extent={{-74,30},{70,-84}},
              textColor={0,0,0},
              textString="User
",            textStyle={TextStyle.Bold})}),                         Diagram(coordinateSystem(preserveAspectRatio=false)));
    end User_1pipe_Tref;

    model User_4pipe_Load
      //configuration
      parameter Modelica.Units.SI.MassFlowRate m_flow_nominal=150 "nominal value";
      parameter Modelica.Units.SI.PressureDifference dp_nominal=380000;
      Modelica.Units.SI.Power Q_flow=pip1.conPipWal[1].Q_flow + pip2.conPipWal[1].Q_flow;

      Buildings.Fluid.FixedResistances.Pipe pip1(
        redeclare package Medium = Buildings.Media.Water,
        massDynamics=Modelica.Fluid.Types.Dynamics.DynamicFreeInitial,
        T_start=299.15,
        m_flow_nominal=m_flow_nominal,
        m_flow_small=0.1,
        dp_nominal=dp_nominal,
        nSeg=1,
        thicknessIns=0.01,
        lambdaIns=1,
        length=10) annotation (Placement(transformation(extent={{-48,28},{-18,58}})));
      Buildings.Fluid.Actuators.Valves.TwoWayLinear val1(
        redeclare package Medium = Buildings.Media.Water,
        m_flow_nominal=m_flow_nominal,
        dpValve_nominal=5) annotation (Placement(transformation(extent={{6,30},{32,56}})));
      Modelica.Fluid.Interfaces.FluidPort_a port_a
        annotation (Placement(transformation(extent={{-110,-10},{-90,10}})));
      Modelica.Fluid.Interfaces.FluidPort_b port_b
        annotation (Placement(transformation(extent={{90,-10},{110,10}})));
      Buildings.Fluid.Actuators.Valves.TwoWayLinear val2(
        redeclare package Medium = Buildings.Media.Water,
        m_flow_nominal=m_flow_nominal,
        dpValve_nominal=5)  annotation (Placement(transformation(extent={{6,-20},{32,6}})));
      Buildings.Fluid.FixedResistances.Pipe pip2(
        redeclare package Medium = Buildings.Media.Water,
        m_flow_nominal=m_flow_nominal,
        m_flow_small=0.1,
        dp_nominal=dp_nominal,
        nSeg=1,
        thicknessIns=0.01,
        lambdaIns=1,
        length=10) annotation (Placement(transformation(extent={{-48,-22},{-18,8}})));
      Modelica.Blocks.Sources.RealExpression realExpression(y=1) annotation (Placement(transformation(extent={{-14,56},{6,76}})));
      Modelica.Blocks.Sources.RealExpression realExpression1(y=if n > 1 then 1 else 0)
                                                                  annotation (Placement(transformation(extent={{-12,4},{8,24}})));
      PrescribedHeatFlow prescribedHeatFlow(T_ref=T_ref, alpha=100) annotation (Placement(transformation(extent={{-60,70},{-40,90}})));
      Modelica.Blocks.Sources.RealExpression realExpression2(y=Load)  annotation (Placement(transformation(extent={{-86,86},{-66,106}})));
      Modelica.Units.SI.Temperature portb_T(start=80+273.15);
      Modelica.Units.SI.Temperature T_ref;
      Buildings.Fluid.FixedResistances.Pipe pip3(
        redeclare package Medium = Buildings.Media.Water,
        m_flow_nominal=m_flow_nominal,
        m_flow_small=0.1,
        dp_nominal=dp_nominal,
        nSeg=1,
        thicknessIns=0.01,
        lambdaIns=1,
        length=10) annotation (Placement(transformation(extent={{-46,-58},{-16,-28}})));
      Buildings.Fluid.Actuators.Valves.TwoWayLinear val3(
        redeclare package Medium = Buildings.Media.Water,
        m_flow_nominal=m_flow_nominal,
        dpValve_nominal=5)  annotation (Placement(transformation(extent={{6,-56},{32,-30}})));
      Buildings.Fluid.FixedResistances.Pipe pip4(
        redeclare package Medium = Buildings.Media.Water,
        m_flow_nominal=m_flow_nominal,
        m_flow_small=0.1,
        dp_nominal=dp_nominal,
        nSeg=1,
        thicknessIns=0.01,
        lambdaIns=1,
        length=10) annotation (Placement(transformation(extent={{-48,-92},{-18,-62}})));
      Buildings.Fluid.Actuators.Valves.TwoWayLinear val4(
        redeclare package Medium = Buildings.Media.Water,
        m_flow_nominal=m_flow_nominal,
        dpValve_nominal=5)  annotation (Placement(transformation(extent={{6,-90},{32,-64}})));
      Modelica.Blocks.Sources.RealExpression realExpression3(y=if n > 2 then 1 else 0)
         annotation (Placement(transformation(extent={{-12,-32},{8,-12}})));
      Modelica.Blocks.Sources.RealExpression realExpression4(y=if n > 3 then 1 else 0)
         annotation (Placement(transformation(extent={{-12,-68},{8,-48}})));
      Modelica.Blocks.Interfaces.RealInput Load
        annotation (Placement(transformation(extent={{-116,18},{-86,48}}),
        iconTransformation(extent={{-116,18},{-86,48}})));
      Modelica.Blocks.Interfaces.RealInput n "number of opened flow pipe"
        annotation (Placement(transformation(extent={{-116,42},{-86,72}}),  iconTransformation(extent={{-116,50},{-86,80}})));
      Modelica.Units.SI.MassFlowRate m_flow(start=20);
    equation
      m_flow=pip2.m_flow;
      Load*1000/n=4341*m_flow*(-pip1.sta_a.T + portb_T);
      Load*1000/n=(T_ref - portb_T)*pip1.conPipWal[1].G;
      connect(pip1.port_b, val1.port_a) annotation (Line(points={{-18,43},{6,43}}, color={0,127,255}));
      connect(port_a, pip1.port_a) annotation (Line(points={{-100,0},{-100,43},{-48,43}}, color={0,127,255}));
      connect(val1.port_b, port_b) annotation (Line(points={{32,43},{100,43},{100,0}}, color={0,127,255}));
      connect(port_a,pip2. port_a) annotation (Line(points={{-100,0},{-100,-7},{-48,-7}},   color={0,127,255}));
      connect(pip2.port_b,val2. port_a) annotation (Line(points={{-18,-7},{6,-7}},   color={0,127,255}));
      connect(val2.port_b, port_b) annotation (Line(points={{32,-7},{66,-7},{66,-6},{100,-6},{100,0}},     color={0,127,255}));
      connect(realExpression.y, val1.y) annotation (Line(points={{7,66},{6,66},{6,68},{20,68},{20,62},{19,62},{19,58.6}}, color={0,0,127}));
      connect(realExpression1.y,val2. y) annotation (Line(points={{9,14},{20,14},{20,8.6},{19,8.6}},   color={0,0,127}));
      connect(prescribedHeatFlow.port, pip1.heatPort) annotation (Line(points={{-40,80},{-33,80},{-33,50.5}}, color={191,0,0}));
      connect(prescribedHeatFlow.port,pip2. heatPort)
        annotation (Line(points={{-40,80},{-40,66},{-52,66},{-52,12},{-33,12},{-33,0.5}},color={191,0,0}));
      connect(prescribedHeatFlow.Q_flow, realExpression2.y) annotation (Line(points={{-60,80},{-62,80},{-62,96},{-65,96}},
                                                                                                         color={0,0,127}));
      connect(pip3.port_b,val3. port_a) annotation (Line(points={{-16,-43},{6,-43}}, color={0,127,255}));
      connect(val3.port_b, port_b) annotation (Line(points={{32,-43},{100,-43},{100,0}}, color={0,127,255}));
      connect(prescribedHeatFlow.port,pip3. heatPort)
        annotation (Line(points={{-40,80},{-34,80},{-34,78},{-40,78},{-40,66},{-52,66},{-52,-26},{-32,-26},{-32,-35.5},{-31,-35.5}},
                                                                                                          color={191,0,0}));
      connect(pip4.port_b,val4. port_a) annotation (Line(points={{-18,-77},{6,-77}}, color={0,127,255}));
      connect(val4.port_b, port_b) annotation (Line(points={{32,-77},{100,-77},{100,0}}, color={0,127,255}));
      connect(prescribedHeatFlow.port,pip4. heatPort)
        annotation (Line(points={{-40,80},{-46,80},{-46,66},{-52,66},{-52,-69.5},{-33,-69.5}},                                color={191,0,0}));
      connect(val3.y, realExpression3.y) annotation (Line(points={{19,-27.4},{20,-27.4},{20,-22},{9,-22}},  color={0,0,127}));
      connect(val4.y, realExpression4.y) annotation (Line(points={{19,-61.4},{20,-61.4},{20,-58},{9,-58}},  color={0,0,127}));
      connect(pip3.port_a, port_a) annotation (Line(points={{-46,-43},{-100,-43},{-100,0}}, color={0,127,255}));
      connect(pip4.port_a, port_a) annotation (Line(points={{-48,-77},{-100,-77},{-100,0}}, color={0,127,255}));
      annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
                                              Text(
              extent={{-72,80},{70,-88}},
              textColor={0,0,0},
              textString="Chiller
Hex
CTower
Pump",        textStyle={TextStyle.Bold}),
              Rectangle(
              extent={{-100,100},{100,-102}},
              lineColor={28,108,200},
              fillColor={135,135,135},
              fillPattern=FillPattern.Solid),
            Text(
              extent={{-74,30},{70,-84}},
              textColor={0,0,0},
              textString="User
",            textStyle={TextStyle.Bold})}),                         Diagram(coordinateSystem(preserveAspectRatio=false)));
    end User_4pipe_Load;

    model User_4pipe_Tref
      //configuration
      parameter Modelica.Units.SI.MassFlowRate m_flow_nominal=296;
      parameter Modelica.Units.SI.PressureDifference dp_nominal=305000;

      Buildings.Fluid.FixedResistances.Pipe pip(
        redeclare package Medium = Buildings.Media.Water,
        m_flow_nominal=m_flow_nominal,
        dp_nominal=dp_nominal,
        nSeg=2,
        thicknessIns=0.01,
        lambdaIns=1,
        length=10)                              annotation (Placement(transformation(extent={{-44,-16},{-14,14}})));
      Buildings.Fluid.Actuators.Valves.TwoWayLinear val(
        redeclare package Medium = Buildings.Media.Water,
        m_flow_nominal=m_flow_nominal,
        dpValve_nominal=5)  annotation (Placement(transformation(extent={{12,-14},{38,12}})));
      Modelica.Fluid.Interfaces.FluidPort_a port_a annotation (Placement(transformation(extent={{-108,-12},{-88,8}})));
      Modelica.Fluid.Interfaces.FluidPort_b port_b annotation (Placement(transformation(extent={{92,-12},{112,8}})));
      Modelica.Blocks.Sources.RealExpression realExpression(y=1) annotation (Placement(transformation(extent={{-10,12},{10,32}})));
      PrescribedHeatFlow prescribedHeatFlow(T_ref=Tref, alpha=1000) annotation (Placement(transformation(extent={{-62,82},{-42,102}})));
      Modelica.Blocks.Sources.RealExpression realExpression2(y=5000e3)
                                                                      annotation (Placement(transformation(extent={{-88,74},{-68,94}})));
      Modelica.Blocks.Interfaces.RealInput Tref
        annotation (Placement(transformation(extent={{-114,-54},{-84,-24}}),
                                                                           iconTransformation(extent={{-114,-54},{-84,-24}})));
    //   Modelica.Units.SI.Temperature portb_T;
    //   Modelica.Units.SI.Temperature T_ref;
      Buildings.Fluid.FixedResistances.Pipe pip1(
        redeclare package Medium = Buildings.Media.Water,
        m_flow_nominal=m_flow_nominal,
        dp_nominal=dp_nominal,
        nSeg=2,
        thicknessIns=0.01,
        lambdaIns=1,
        length=10)                              annotation (Placement(transformation(extent={{-44,26},{-14,56}})));
      Buildings.Fluid.Actuators.Valves.TwoWayLinear val1(
        redeclare package Medium = Buildings.Media.Water,
        m_flow_nominal=m_flow_nominal,
        dpValve_nominal=5)  annotation (Placement(transformation(extent={{10,28},{36,54}})));
      Modelica.Blocks.Sources.RealExpression realExpression1(y=1)
                                                                 annotation (Placement(transformation(extent={{-12,54},{8,74}})));
      Buildings.Fluid.FixedResistances.Pipe pip2(
        redeclare package Medium = Buildings.Media.Water,
        m_flow_nominal=m_flow_nominal,
        dp_nominal=dp_nominal,
        nSeg=2,
        thicknessIns=0.01,
        lambdaIns=1,
        length=10)                              annotation (Placement(transformation(extent={{-44,-92},{-14,-62}})));
      Buildings.Fluid.Actuators.Valves.TwoWayLinear val2(
        redeclare package Medium = Buildings.Media.Water,
        m_flow_nominal=m_flow_nominal,
        dpValve_nominal=5)  annotation (Placement(transformation(extent={{12,-90},{38,-64}})));
      Modelica.Blocks.Sources.RealExpression realExpression3(y=1)
                                                                 annotation (Placement(transformation(extent={{-10,-64},{10,-44}})));
      Buildings.Fluid.FixedResistances.Pipe pip3(
        redeclare package Medium = Buildings.Media.Water,
        m_flow_nominal=m_flow_nominal,
        dp_nominal=dp_nominal,
        nSeg=2,
        thicknessIns=0.01,
        lambdaIns=1,
        length=10)                              annotation (Placement(transformation(extent={{-44,-50},{-14,-20}})));
      Buildings.Fluid.Actuators.Valves.TwoWayLinear val3(
        redeclare package Medium = Buildings.Media.Water,
        m_flow_nominal=m_flow_nominal,
        dpValve_nominal=5)  annotation (Placement(transformation(extent={{10,-48},{36,-22}})));
      Modelica.Blocks.Sources.RealExpression realExpression4(y=1)
                                                                 annotation (Placement(transformation(extent={{-8,-26},{12,-6}})));
    equation
    //   Tref*1000/2=4341*pip.m_flow*(-pip.sta_a.T +portb_T);
    //   Tref*1000/2=(T_ref-portb_T)*9000*pipe1.surfaceAreas[1];
      connect(pip.port_b, val.port_a) annotation (Line(points={{-14,-1},{12,-1}},                color={0,127,255}));
      connect(port_a, pip.port_a) annotation (Line(points={{-98,-2},{-98,-1},{-44,-1}},  color={0,127,255}));
      connect(val.port_b, port_b) annotation (Line(points={{38,-1},{102,-1},{102,-2}},color={0,127,255}));
      connect(realExpression.y, val.y) annotation (Line(points={{11,22},{10,22},{10,24},{24,24},{24,18},{25,18},{25,14.6}},
                                                                                                                         color={0,0,127}));
      connect(prescribedHeatFlow.Q_flow, realExpression2.y) annotation (Line(points={{-62,92},{-62,84},{-67,84}},
                                                                                                         color={0,0,127}));
      connect(pip1.port_b, val1.port_a) annotation (Line(points={{-14,41},{10,41}}, color={0,127,255}));
      connect(val1.port_b, port_b) annotation (Line(points={{36,41},{102,41},{102,-2}}, color={0,127,255}));
      connect(realExpression1.y, val1.y) annotation (Line(points={{9,64},{8,64},{8,66},{22,66},{22,60},{23,60},{23,56.6}}, color={0,0,127}));
      connect(pip1.port_a, port_a) annotation (Line(points={{-44,41},{-100,41},{-100,-2},{-98,-2}}, color={0,127,255}));
      connect(prescribedHeatFlow.port, pip1.heatPort)
        annotation (Line(points={{-42,92},{-34,92},{-34,50},{-29,50},{-29,48.5}}, color={191,0,0}));
      connect(prescribedHeatFlow.port, pip.heatPort)
        annotation (Line(points={{-42,92},{-34,92},{-34,60},{-48,60},{-48,18},{-29,18},{-29,6.5}}, color={191,0,0}));
      connect(pip2.port_b, val2.port_a) annotation (Line(points={{-14,-77},{12,-77}}, color={0,127,255}));
      connect(realExpression3.y, val2.y)
        annotation (Line(points={{11,-54},{10,-54},{10,-52},{24,-52},{24,-58},{25,-58},{25,-61.4}}, color={0,0,127}));
      connect(val2.port_b, port_b) annotation (Line(points={{38,-77},{88,-77},{88,-2},{102,-2}}, color={0,127,255}));
      connect(val3.port_b, port_b) annotation (Line(points={{36,-35},{88,-35},{88,-2},{102,-2}}, color={0,127,255}));
      connect(pip3.port_a, port_a) annotation (Line(points={{-44,-35},{-78,-35},{-78,-2},{-98,-2}}, color={0,127,255}));
      connect(pip2.port_a, port_a) annotation (Line(points={{-44,-77},{-74,-77},{-74,-34},{-78,-34},{-78,-2},{-98,-2}}, color={0,127,255}));
      connect(prescribedHeatFlow.port, pip3.heatPort)
        annotation (Line(points={{-42,92},{-34,92},{-34,60},{-48,60},{-48,-18},{-10,-18},{-10,-27.5},{-29,-27.5}}, color={191,0,0}));
      connect(prescribedHeatFlow.port, pip2.heatPort)
        annotation (Line(points={{-42,92},{-34,92},{-34,60},{-48,60},{-48,-58},{-29,-58},{-29,-69.5}}, color={191,0,0}));
      connect(realExpression4.y, val3.y) annotation (Line(points={{13,-16},{23,-16},{23,-19.4}}, color={0,0,127}));
      annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
                                              Text(
              extent={{-72,80},{70,-88}},
              textColor={0,0,0},
              textString="Chiller
Hex
CTower
Pump",        textStyle={TextStyle.Bold}),
              Rectangle(
              extent={{-100,100},{100,-102}},
              lineColor={28,108,200},
              fillColor={135,135,135},
              fillPattern=FillPattern.Solid),
            Text(
              extent={{-74,30},{70,-84}},
              textColor={0,0,0},
              textString="User
",            textStyle={TextStyle.Bold})}),                         Diagram(coordinateSystem(preserveAspectRatio=false)));
    end User_4pipe_Tref;
  end User;

  package PIDcontroller
    model SimplePI "PI controler with timer defining when to stop the controller and hold the output"

      parameter Real k "gain";
      parameter Modelica.Units.SI.Time Ti "Integration time";
      parameter Modelica.Units.SI.Time stopTime "stop controller and hold output";

      parameter Real setPoint;
      parameter Real startOutput "from 0~1" annotation(Evaluate=false);
      input Real measurement annotation(Dialog);

      Modelica.Blocks.Continuous.LimPID PID(
        controllerType=Modelica.Blocks.Types.SimpleController.PI,
        k=k,
        Ti=Ti,
        yMin=0,
        initType=Modelica.Blocks.Types.Init.InitialOutput,
        xi_start=startOutput,
        y_start=startOutput,
        yMax=1) "output range from 0~1"
        annotation (Placement(transformation(extent={{-10,-10},{10,10}})));
      Modelica.Blocks.Sources.Constant setPointB(k=setPoint)
        annotation (Placement(transformation(extent={{-68,-50},{-48,-30}})));
      Modelica.Blocks.Sources.RealExpression realExpression(y=measurement)
        annotation (Placement(transformation(extent={{-90,-20},{-68,0}})));
      Modelica.Blocks.Interfaces.RealOutput y "Connector of actuator output signal"
        annotation (Placement(transformation(extent={{80,-10},{100,10}}),
            iconTransformation(extent={{80,-10},{100,10}})));
      Modelica.Blocks.Logical.Greater greater
        annotation (Placement(transformation(extent={{-48,2},{-38,12}})));
      Modelica.Blocks.Sources.Constant stopT(k=stopTime)
        annotation (Placement(transformation(extent={{-62,-6},{-54,2}})));
      Modelica.Blocks.Logical.Switch switch1
        annotation (Placement(transformation(extent={{-28,-6},{-16,6}})));
      Modelica.Blocks.Sources.ContinuousClock clock annotation (Placement(
            transformation(
            extent={{-5,-5},{5,5}},
            rotation=0,
            origin={-71,7})));
    equation
      connect(setPointB.y, PID.u_m) annotation (Line(
          points={{-47,-40},{0,-40},{0,-12}},
          color={0,0,127},
          smooth=Smooth.None));
      connect(PID.y, y) annotation (Line(
          points={{11,0},{90,0}},
          color={0,0,127},
          smooth=Smooth.None));
      connect(realExpression.y, switch1.u3) annotation (Line(
          points={{-66.9,-10},{-40,-10},{-40,-4.8},{-29.2,-4.8}},
          color={0,0,127},
          smooth=Smooth.None));
      connect(switch1.y, PID.u_s) annotation (Line(
          points={{-15.4,0},{-12,0}},
          color={0,0,127},
          smooth=Smooth.None));
      connect(clock.y, greater.u1) annotation (Line(
          points={{-65.5,7},{-49,7}},
          color={0,0,127},
          smooth=Smooth.None));
      connect(stopT.y, greater.u2) annotation (Line(
          points={{-53.6,-2},{-52,-2},{-52,3},{-49,3}},
          color={0,0,127},
          smooth=Smooth.None));
      connect(greater.y, switch1.u2) annotation (Line(
          points={{-37.5,7},{-34,7},{-34,0},{-29.2,0}},
          color={255,0,255},
          smooth=Smooth.None));
      connect(setPointB.y, switch1.u1) annotation (Line(
          points={{-47,-40},{-36,-40},{-36,4.8},{-29.2,4.8}},
          color={0,0,127},
          smooth=Smooth.None));
      annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
                -100},{100,100}}), graphics), Icon(coordinateSystem(
              preserveAspectRatio=false, extent={{-100,-100},{100,100}}), graphics={
              Rectangle(
              extent={{-60,60},{80,-60}},
              lineColor={0,0,0},
              fillColor={85,170,255},
              fillPattern=FillPattern.Solid),
            Line(
              points={{-34,36},{-34,-38},{60,-38}},
              color={0,0,0},
              smooth=Smooth.None),
            Line(
              points={{-34,-38},{4,12},{46,12}},
              color={255,0,0},
              smooth=Smooth.None)}));
    end SimplePI;
  end PIDcontroller;

  package Loadpipe
    model Load "恒定换热系数用户侧换热模块"

      Modelica.Fluid.Interfaces.FluidPort_a port_a
        annotation (Placement(transformation(extent={{-110,-10},{-90,10}})));
      Modelica.Fluid.Interfaces.FluidPort_b port_b
        annotation (Placement(transformation(extent={{90,-10},{110,10}})));
       Modelica.Units.SI.Temperature Ta;
       Modelica.Units.SI.Temperature Tb;
       Modelica.Units.SI.EnergyFlowRate q;

      parameter Modelica.Units.SI.EnergyFlowRate Qmax=5000000 "最大负荷量 W";

      Modelica.Blocks.Interfaces.RealInput CoolingLoad "逐时冷负荷接口"
        annotation (Placement(transformation(
            extent={{-16,-16},{16,16}},
            rotation=-90,
            origin={0,78}), iconTransformation(
            extent={{-16,-16},{16,16}},
            rotation=-90,
            origin={0,78})));
    equation
      port_a.p=port_b.p;
      0 = port_a.m_flow + port_b.m_flow;
      port_a.Xi_outflow = inStream(port_b.Xi_outflow);
      port_b.Xi_outflow = inStream(port_a.Xi_outflow);
      port_a.C_outflow = inStream(port_b.C_outflow);
      port_b.C_outflow = inStream(port_a.C_outflow);
      //q=if (Ta<273.15+14) then Q else 0;
      if CoolingLoad>Qmax then
        q=Qmax;
      else
        q=CoolingLoad;
      end if;
      if abs(port_a.m_flow)>10 then
      Tb=Ta+q/(4180*port_a.m_flow);
      else
        Tb=Ta;
      end if;
      inStream(port_a.h_outflow)=Buildings.Media.Water.enthalpyOfLiquid(Ta);
      port_b.h_outflow=Buildings.Media.Water.enthalpyOfLiquid(Tb);
      port_a.h_outflow = inStream(port_b.h_outflow);
        annotation (Placement(transformation(extent={{-140,50},{-100,90}})),
                  Icon(graphics={Rectangle(
              extent={{-100,64},{100,-62}},
              lineColor={28,108,200},
              fillColor={28,108,200},
              fillPattern=FillPattern.HorizontalCylinder),
                             Text(
              extent={{-88,-70},{82,-90}},
              textColor={28,108,200},
              textString="%name")}));
    end Load;

    model Load2 "恒定换热系数用户侧换热模块（温度平滑过渡）"

      Modelica.Fluid.Interfaces.FluidPort_a port_a
        annotation (Placement(transformation(extent={{-110,-10},{-90,10}})));
      Modelica.Fluid.Interfaces.FluidPort_b port_b
        annotation (Placement(transformation(extent={{90,-10},{110,10}})));
      Modelica.Units.SI.Temperature Ta;
      Modelica.Units.SI.Temperature Tb;
      Modelica.Units.SI.Temperature Tb_smooth "平滑后的出口温度";
      Modelica.Units.SI.EnergyFlowRate q;
      parameter Modelica.Units.SI.MassFlowRate mlim=10 "临界质量流量";

      parameter Modelica.Units.SI.EnergyFlowRate Qmax=5000000 "最大负荷量 W";
      parameter Modelica.Units.SI.Time T_trans=150 "温度过渡时间常数，单位：秒";

      Modelica.Blocks.Interfaces.RealInput CoolingLoad "逐时冷负荷接口"
        annotation (Placement(transformation(
            extent={{-16,-16},{16,16}},
            rotation=-90,
            origin={0,78}), iconTransformation(
            extent={{-16,-16},{16,16}},
            rotation=-90,
            origin={0,78})));

      // 计算受限的负荷（不超过最大值）
      Modelica.Units.SI.EnergyFlowRate q_limited = if CoolingLoad > Qmax then Qmax else CoolingLoad;
      // 计算理论出口温度（未平滑）
      Modelica.Units.SI.Temperature Tb_theoretical;

    equation
      port_a.p = port_b.p;
      0 = port_a.m_flow + port_b.m_flow;
      port_a.Xi_outflow = inStream(port_b.Xi_outflow);
      port_b.Xi_outflow = inStream(port_a.Xi_outflow);
      port_a.C_outflow = inStream(port_b.C_outflow);
      port_b.C_outflow = inStream(port_a.C_outflow);

      // 负荷直接使用受限值（不进行平滑）
      q = q_limited;

      // 计算理论出口温度
      if abs(port_a.m_flow)<mlim then
        Tb_theoretical = Ta;
      else

        Tb_theoretical = Ta + q/(4180*port_a.m_flow);
      end if;

      // 对温度添加一阶惯性环节实现平滑过渡
      T_trans * der(Tb_smooth) + Tb_smooth = Tb_theoretical;
      Tb = Tb_smooth;

      inStream(port_a.h_outflow) = Buildings.Media.Water.enthalpyOfLiquid(Ta);
      port_b.h_outflow = Buildings.Media.Water.enthalpyOfLiquid(Tb);
      port_a.h_outflow = inStream(port_b.h_outflow);

      annotation (
        Placement(transformation(extent={{-140,50},{-100,90}})),
        Icon(graphics={
          Rectangle(
            extent={{-100,64},{100,-62}},
            lineColor={28,108,200},
            fillColor={28,108,200},
            fillPattern=FillPattern.HorizontalCylinder),
          Text(
            extent={{-88,-70},{82,-90}},
            textColor={28,108,200},
            textString="%name")}));
    end Load2;
  end Loadpipe;

  package Chiller
    model SingleChiller "单台主机制冷循环"
      Buildings.Fluid.Sensors.Temperature senTem(redeclare package Medium =
            Buildings.Media.Water)
        annotation (Placement(transformation(extent={{-16,74},{4,94}})));
      Buildings.Fluid.Sensors.Temperature senTem1(redeclare package Medium =
            Buildings.Media.Water)
        annotation (Placement(transformation(extent={{28,70},{48,90}})));
      Buildings.Fluid.Sensors.Temperature senTem2(redeclare package Medium =
            Buildings.Media.Water)
        annotation (Placement(transformation(extent={{-84,-38},{-64,-18}})));
      Buildings.Fluid.Sensors.Temperature senTem3(redeclare package Medium =
            Buildings.Media.Water)
        annotation (Placement(transformation(extent={{34,-34},{54,-14}})));
      Buildings.Fluid.HeatExchangers.CoolingTowers.Merkel coolingTower(
        redeclare package Medium = Buildings.Media.Water,
        m_flow_nominal=296.4,
        dp_nominal(displayUnit="kPa") = 60000,
        TWatIn_nominal=311.15,
        TWatOut_nominal=305.15,
        redeclare Buildings.Fluid.HeatExchangers.CoolingTowers.Data.UAMerkel UACor)
        annotation (Placement(transformation(extent={{-200,18},{-166,48}})));
      Buildings.Fluid.Movers.SpeedControlled_y mov(
        redeclare package Medium = Buildings.Media.Water,
        redeclare CoolingStation.Component.Data.ChillerPumpData per,
        addPowerToMedium=false)
        annotation (Placement(transformation(extent={{-180,-46},{-206,-20}})));
      Buildings.Fluid.Sources.Boundary_pT bou2(
        redeclare package Medium = Buildings.Media.Water,
        p=100000,
        nPorts=2)
        annotation (Placement(transformation(extent={{-10,-10},{10,10}},
            rotation=90,
            origin={-164,-54})));
      Component.ModelSwitch modelSwitch
        annotation (Placement(transformation(extent={{-92,-20},{-54,32}})));
      Component.ChillerWithHex2 chillerWithHex2_1
        annotation (Placement(transformation(extent={{-18,6},{12,34}})));
      Buildings.Fluid.Movers.SpeedControlled_y mov1(
        redeclare package Medium = Buildings.Media.Water,
        redeclare CoolingStation.Component.Data.ChillerPumpData per,
        addPowerToMedium=false)
        annotation (Placement(transformation(extent={{82,14},{50,46}})));
      Buildings.Fluid.Actuators.Valves.TwoWayLinear val(
        redeclare package Medium = Buildings.Media.Water,
        m_flow_nominal=300,
        dpValve_nominal(displayUnit="kPa") = 1550000,
        dpFixed_nominal(displayUnit="kPa") = 1000)
        annotation (Placement(transformation(extent={{-146,24},{-126,44}})));
      Modelica.Blocks.Sources.Step step3(
        height=1,
        offset=0,
        startTime=0)
        annotation (Placement(transformation(extent={{-168,84},{-154,98}})));
      Modelica.Fluid.Interfaces.FluidPort_a port_a
        annotation (Placement(transformation(extent={{90,50},{110,70}})));
      Modelica.Fluid.Interfaces.FluidPort_b port_b
        annotation (Placement(transformation(extent={{90,-70},{110,-50}})));
      Modelica.Blocks.Interfaces.RealInput Tset
        "冷水机组出水温度设定值，K" annotation (Placement(
            transformation(extent={{-120,-60},{-100,-40}}), iconTransformation(
              extent={{-120,-60},{-100,-40}})));
      Modelica.Blocks.Interfaces.BooleanInput u "冷水机组开关信号"
        annotation (Placement(transformation(extent={{-120,-30},{-100,-10}}),
            iconTransformation(extent={{-120,-30},{-100,-10}})));
      Modelica.Blocks.Interfaces.RealInput u1 "设备运行模式信号：1、2、3"
                                               annotation (Placement(
            transformation(extent={{-120,70},{-100,90}}), iconTransformation(
              extent={{-120,70},{-100,90}})));
      Modelica.Blocks.Interfaces.RealInput u2 "冷却塔变频信号"
        annotation (Placement(transformation(extent={{-120,46},{-100,66}}),
            iconTransformation(extent={{-120,46},{-100,66}})));
      Modelica.Blocks.Interfaces.RealInput Twb "室外空气湿球温度，K"
        annotation (Placement(transformation(extent={{-120,-84},{-100,-64}}),
            iconTransformation(extent={{-120,-84},{-100,-64}})));
      Modelica.Blocks.Interfaces.RealInput CTpump "冷却水泵控制信号"
        annotation (Placement(transformation(extent={{-120,-4},{-100,16}}),
            iconTransformation(extent={{-120,-4},{-100,16}})));
      Modelica.Blocks.Interfaces.RealInput Cpump "冷冻水泵控制信号"
        annotation (Placement(transformation(extent={{52,96},{76,120}}),
            iconTransformation(extent={{-120,22},{-100,42}})));
    equation
      connect(mov.port_b, coolingTower.port_a)
        annotation (Line(points={{-206,-33},{-206,-62},{-238,-62},{-238,33},{-200,33}}, color={0,127,255}));
      connect(bou2.ports[1], mov.port_a) annotation (Line(points={{-166,-44},{-166,-33},{-180,-33}},
                                                   color={0,127,255}));
      connect(senTem.port, chillerWithHex2_1.port_a1) annotation (Line(points={{-6,74},{-6,44},{-10.9412,44},{-10.9412,29.8}},
                                                           color={0,127,255}));
      connect(chillerWithHex2_1.port_b2, bou2.ports[2]) annotation (Line(points={{-10.9412,7.96},{-32,7.96},{-32,-52},{-148,-52},{-148,-40},{
              -162,-40},{-162,-44}},                                    color={
              0,127,255}));
      connect(senTem2.port, chillerWithHex2_1.port_b2) annotation (Line(points={{-74,-38},{-32,-38},{-32,7.96},{-10.9412,7.96}},
                                                                       color={0,
              127,255}));
      connect(modelSwitch.y, chillerWithHex2_1.u) annotation (Line(points={{-57.8,6},{-34,6},{-34,14.26},{-11.9118,14.26}},
                                                           color={0,0,127}));
      connect(senTem1.port, chillerWithHex2_1.port_a2) annotation (Line(points={{38,70},{38,30.08},{6.70588,30.08}},
                                                            color={0,127,255}));
      connect(mov1.port_b, chillerWithHex2_1.port_a2) annotation (Line(points={{50,30},{31.15,30},{31.15,30.08},{6.70588,30.08}},
                                                   color={0,127,255}));
      connect(senTem3.port, chillerWithHex2_1.port_b1) annotation (Line(points={{44,-34},{44,-40},{18,-40},{18,7.96},{7.05882,7.96}},
                                                                     color={0,
              127,255}));
      connect(coolingTower.port_b, val.port_a) annotation (Line(points={{-166,33},{-166,34},{-146,34}}, color={0,127,255}));
      connect(val.port_b, chillerWithHex2_1.port_a1) annotation (Line(points={{-126,34},{-10.9412,34},{-10.9412,29.8}},
                                             color={0,127,255}));
      connect(step3.y, val.y) annotation (Line(points={{-153.3,91},{-136,91},{-136,46}},
                         color={0,0,127}));
      connect(mov1.port_a, port_a) annotation (Line(points={{82,30},{100,30},{
              100,60}}, color={0,127,255}));
      connect(chillerWithHex2_1.port_b1, port_b) annotation (Line(points={{7.05882,7.96},{18,7.96},{18,-40},{100,-40},{100,-60}},
                                                             color={0,127,255}));
      connect(Tset, chillerWithHex2_1.Tset) annotation (Line(points={{-110,-50},{-110,25.46},{-11.9118,25.46}},
                                            color={0,0,127}));
      connect(u, chillerWithHex2_1.Chiswitch) annotation (Line(points={{-110,-20},{-40.325,-20},{-40.325,20.14},{-11.9118,20.14}},
                                                                  color={255,0,
              255}));
      connect(u1, modelSwitch.u) annotation (Line(points={{-110,80},{-94,80},{-94,32},{-96,32},{-96,6},{-88.2,6}},
                                  color={0,0,127}));
      connect(u2, coolingTower.y) annotation (Line(points={{-110,56},{-203.4,56},{-203.4,45}}, color={0,0,127}));
      connect(coolingTower.TAir, Twb)
        annotation (Line(points={{-203.4,39},{-212,39},{-212,60},{-132,60},{-132,-74},{-110,-74}}, color={0,0,127}));
      connect(CTpump, mov.y) annotation (Line(points={{-110,6},{-193,6},{-193,
              -17.4}}, color={0,0,127}));
      connect(Cpump, mov1.y) annotation (Line(points={{64,108},{64,58},{66,58},
              {66,49.2}}, color={0,0,127}));
      annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
              Rectangle(
              extent={{-100,100},{100,-102}},
              lineColor={28,108,200},
              fillColor={135,135,135},
              fillPattern=FillPattern.Solid), Text(
              extent={{-72,88},{70,-80}},
              textColor={0,0,0},
              textString="Chiller
Hex
CTower
Pump",        textStyle={TextStyle.Bold})}),                         Diagram(
            coordinateSystem(preserveAspectRatio=false)),
        experiment(StopTime=7300, __Dymola_Algorithm="Dassl"));
    end SingleChiller;

    model SingleChiller2 "单台主机制冷循环_with pipe in system"
      Modelica.Units.SI.Power Power=chiller.chi.P + CoolingTower.PFan + coolingWaterPump.P + chillerWaterPump.P;
      //settings for dp nominal value
      parameter Modelica.Units.SI.MassFlowRate m1_flow_nominal=200;
      parameter Modelica.Units.SI.MassFlowRate m2_flow_nominal=200;
      parameter Modelica.Units.SI.PressureDifference chidp1_nominal=140000;
      parameter Modelica.Units.SI.PressureDifference chidp2_nominal=60000;
      parameter Modelica.Units.SI.PressureDifference valdp1_nominal=1000;
      parameter Modelica.Units.SI.PressureDifference valdp2_nominal=1000;
      parameter Modelica.Units.SI.PressureDifference hexdp1_nominal=140000;
      parameter Modelica.Units.SI.PressureDifference hexdp2_nominal=60000;
      parameter Modelica.Units.SI.EnergyFlowRate Q_flow_nominal=1111000;
      parameter Modelica.Units.SI.Temperature T_a1_nominal=297.15;
      parameter Modelica.Units.SI.Temperature T_a2_nominal=311.15;
      parameter Modelica.Units.SI.MassFlowRate hexm1_flow_nominal=200;
      parameter Modelica.Units.SI.MassFlowRate hexm2_flow_nominal=200;

      //sensor for temperature
      Buildings.Fluid.Sensors.Temperature senTem(redeclare package Medium =
            Buildings.Media.Water, warnAboutOnePortConnection=false)
        annotation (Placement(transformation(extent={{-28,74},{-8,94}})));
      Buildings.Fluid.Sensors.Temperature senTem1(redeclare package Medium =
            Buildings.Media.Water, warnAboutOnePortConnection=false)
        annotation (Placement(transformation(extent={{22,74},{42,94}})));
      Buildings.Fluid.Sensors.Temperature senTem2(redeclare package Medium =
            Buildings.Media.Water, warnAboutOnePortConnection=false)
        annotation (Placement(transformation(extent={{-28,-66},{-8,-86}})));
      Buildings.Fluid.Sensors.Temperature senTem3(redeclare package Medium =
            Buildings.Media.Water, warnAboutOnePortConnection=false)
        annotation (Placement(transformation(extent={{8,-66},{28,-86}})));
      Buildings.Fluid.HeatExchangers.CoolingTowers.Merkel CoolingTower(
        redeclare package Medium = Buildings.Media.Water,
        m_flow_nominal=322,
        dp_nominal(displayUnit="kPa") = 240000,
        TWatIn_nominal=311.15,
        TWatOut_nominal=305.15,
        redeclare Buildings.Fluid.HeatExchangers.CoolingTowers.Data.UAMerkel UACor)
        annotation (Placement(transformation(extent={{-198,20},{-164,50}})));
      Buildings.Fluid.Movers.SpeedControlled_y coolingWaterPump(
        redeclare package Medium = Buildings.Media.Water,
        redeclare Data.CoolingTowerPumpData per,
        addPowerToMedium=false) "冷却水泵" annotation (Placement(transformation(extent={{-182,-60},{-208,-34}})));
      Buildings.Fluid.Sources.Boundary_pT bou2(
        redeclare package Medium = Buildings.Media.Water,
        p=100000,
        T=307.15,
        nPorts=2) "接地1bar"
        annotation (Placement(transformation(extent={{-10,-10},{10,10}},
            rotation=90,
            origin={-132,-62})));
      Component.ModelSwitch modelSwitch
        annotation (Placement(transformation(extent={{-72,-12},{-34,40}})));
      Component.ChillerWithHex2 chiller(
        m1_flow_nominal=m1_flow_nominal,
        m2_flow_nominal=m2_flow_nominal,
        chidp1_nominal=chidp1_nominal,
        chidp2_nominal=chidp2_nominal,
        valdp1_nominal(displayUnit="Pa") = valdp1_nominal,
        valdp2_nominal(displayUnit="Pa") = valdp2_nominal,
        hexdp1_nominal=hexdp1_nominal,
        hexdp2_nominal=hexdp2_nominal,
        Q_flow_nominal=Q_flow_nominal,
        T_a1_nominal=T_a1_nominal,
        T_a2_nominal=T_a2_nominal,
        hexm1_flow_nominal=hexm1_flow_nominal,
        hexm2_flow_nominal=hexm2_flow_nominal)
                                annotation (Placement(transformation(extent={{-18,6},{24,34}})));
      Buildings.Fluid.Movers.SpeedControlled_y chillerWaterPump(
        redeclare package Medium = Buildings.Media.Water,
        redeclare CoolingStation.Component.Data.ChillerPumpData per,
        addPowerToMedium=false) annotation (Placement(transformation(extent={{86,18},{60,44}})));
      Modelica.Fluid.Interfaces.FluidPort_a port_a
        annotation (Placement(transformation(extent={{92,64},{112,84}}),iconTransformation(extent={{92,64},{112,84}})));
      Modelica.Fluid.Interfaces.FluidPort_b port_b
        annotation (Placement(transformation(extent={{92,-50},{112,-30}}),iconTransformation(extent={{92,-50},{112,-30}})));
      Modelica.Blocks.Interfaces.RealInput Tset
        "冷水机组出水温度设定值，K" annotation (Placement(
            transformation(extent={{-270,28},{-250,48}}),   iconTransformation(
              extent={{-270,28},{-250,48}})));
      Modelica.Blocks.Interfaces.BooleanInput u "冷水机组开关信号"
        annotation (Placement(transformation(extent={{-270,-46},{-250,-26}}),
            iconTransformation(extent={{-270,-46},{-250,-26}})));
      Modelica.Blocks.Interfaces.RealInput controlValve_opening "设备运行模式信号：1、2、3"
        annotation (Placement(transformation(extent={{-270,-30},{-250,-10}}),
                                                                            iconTransformation(extent={{-270,-30},{-250,-10}})));
      Modelica.Blocks.Interfaces.RealInput fan_Spd "冷却塔变频信号"
        annotation (Placement(transformation(extent={{-270,10},{-250,30}}), iconTransformation(extent={{-270,10},{-250,30}})));
      Modelica.Blocks.Interfaces.RealInput Twb "室外空气湿球温度，K"
        annotation (Placement(transformation(extent={{-270,-10},{-250,10}}),
            iconTransformation(extent={{-270,-10},{-250,10}})));
      Modelica.Blocks.Interfaces.RealInput coolingWaterPump_Spd "冷却水泵控制信号"
        annotation (Placement(transformation(extent={{-270,-64},{-250,-44}}), iconTransformation(extent={{-270,-64},{-250,-44}})));
      Modelica.Blocks.Interfaces.RealInput chilledWaterPump_Spd "冷冻水泵控制信号"
        annotation (Placement(transformation(extent={{-270,-80},{-250,-60}}), iconTransformation(extent={{-270,-82},{-250,-62}})));
      Buildings.Fluid.FixedResistances.PressureDrop pipe1(
        redeclare package Medium = Buildings.Media.Water,
        m_flow_nominal=293.6,
        dp_nominal(displayUnit="kPa") = 2000) annotation (Placement(transformation(extent={{50,20},{30,40}})));
      Buildings.Fluid.FixedResistances.PressureDrop pipe2(
        redeclare package Medium = Buildings.Media.Water,
        m_flow_nominal=293.6,
        dp_nominal(displayUnit="kPa") = 2000) annotation (Placement(transformation(extent={{30,-50},{50,-30}})));
      Buildings.Fluid.FixedResistances.PressureDrop pipe3(
        redeclare package Medium = Buildings.Media.Water,
        m_flow_nominal=293.6,
        dp_nominal(displayUnit="kPa") = 5000) annotation (Placement(transformation(extent={{-134,22},{-114,42}})));
      Buildings.Fluid.FixedResistances.PressureDrop pipe4(
        redeclare package Medium = Buildings.Media.Water,
        m_flow_nominal=293.6,
        dp_nominal(displayUnit="kPa") = 5000) annotation (Placement(transformation(extent={{-84,-54},{-104,-34}})));
      Buildings.Fluid.FixedResistances.PressureDrop pipe5(
        redeclare package Medium = Buildings.Media.Water,
        m_flow_nominal=293.6,
        dp_nominal(displayUnit="kPa") = 2000) annotation (Placement(transformation(extent={{-10,-10},{10,10}},
            rotation=90,
            origin={-234,-14})));
      Buildings.Fluid.MixingVolumes.MixingVolume vol(
        redeclare package Medium = Buildings.Media.Water,
        m_flow_nominal=10,
        V=0.01,
        nPorts=3) annotation (Placement(transformation(extent={{-44,46},{-24,66}})));
      Buildings.Fluid.MixingVolumes.MixingVolume vol1(
        redeclare package Medium = Buildings.Media.Water,
        m_flow_nominal=10,
        V=0.01,
        nPorts=2) annotation (Placement(transformation(extent={{-242,50},{-222,70}})));
      Buildings.Fluid.MixingVolumes.MixingVolume vol2(
        redeclare package Medium = Buildings.Media.Water,
        m_flow_nominal=10,
        V=0.01,
        nPorts=3) annotation (Placement(transformation(extent={{14,46},{34,66}})));
      Buildings.Fluid.Sensors.MassFlowRate senMasFlo(redeclare package Medium =
            Buildings.Media.Water)                                                                     "冷却水流量测点"
        annotation (Placement(transformation(extent={{-102,22},{-82,42}})));
      Buildings.Fluid.Sensors.MassFlowRate senMasFlo1(redeclare package Medium =
            Buildings.Media.Water)                                                                      "冷冻水流量测点"
        annotation (Placement(transformation(extent={{68,-50},{88,-30}})));
      Buildings.Fluid.Sensors.Temperature senTem4(redeclare package Medium =
            Buildings.Media.Water,                                                                  warnAboutOnePortConnection=false)
        "冷却塔出口温度测点"
        annotation (Placement(transformation(extent={{-170,72},{-150,92}})));
      Buildings.Fluid.MixingVolumes.MixingVolume vol3(
        redeclare package Medium = Buildings.Media.Water,
        m_flow_nominal=10,
        V=0.01,
        nPorts=3) annotation (Placement(transformation(extent={{-148,52},{-128,72}})));
      Buildings.Fluid.MixingVolumes.MixingVolume vol4(
        redeclare package Medium = Buildings.Media.Water,
        m_flow_nominal=10,
        V=0.01,
        nPorts=3) annotation (Placement(transformation(extent={{-52,-50},{-32,-70}})));
      Modelica.Blocks.Math.Gain pumpsignaltransform(k=1/50) annotation (Placement(transformation(extent={{58,64},{72,78}})));
      Modelica.Blocks.Math.Gain pumpsignaltransform1(k=1/50) annotation (Placement(transformation(extent={{-208,-18},{-194,-4}})));
      Modelica.Blocks.Math.Gain fantransfor(k=1/50) annotation (Placement(transformation(extent={{-216,52},{-202,66}})));
    equation
      connect(bou2.ports[1], coolingWaterPump.port_a) annotation (Line(points={{-134,-52},{-134,-44},{-172,-44},{-172,-47},{-182,-47}},
                                                                                                                  color={0,127,255}));
      connect(modelSwitch.y, chiller.u) annotation (Line(points={{-37.8,14},{-9.47647,14.26}},
                                                                                             color={0,0,127}));
      connect(senTem3.port, chiller.port_b1) annotation (Line(points={{18,-66},{17.0824,7.96}},        color={0,127,255}));
      connect(chillerWaterPump.port_a, port_a) annotation (Line(points={{86,31},{116,31},{116,74},{102,74}},
                                                                                                   color={0,127,255}));
      //connector connections with no annotation
      connect(Tset, chiller.Tset);

      connect(CoolingTower.TAir, Twb);
      connect(u, chiller.Chiswitch);
      connect(controlValve_opening, modelSwitch.u);

      connect(pipe1.port_a, chillerWaterPump.port_b) annotation (Line(points={{50,30},{50,31},{60,31}}, color={0,127,255}));
      connect(chiller.port_b1, pipe2.port_a) annotation (Line(points={{17.0824,7.96},{18,7.96},{18,-40},{30,-40}},
                                                                                                                color={0,127,255}));

      connect(port_a, port_a) annotation (Line(points={{102,74},{102,74}},
                                                                         color={0,127,255}));
      connect(bou2.ports[2], pipe4.port_b) annotation (Line(points={{-130,-52},{-132,-52},{-132,-44},{-104,-44}}, color={0,127,255}));
      connect(coolingWaterPump.port_b, pipe5.port_a) annotation (Line(points={{-208,-47},{-234,-47},{-234,-24}}, color={0,127,255}));
      connect(vol.ports[1], chiller.port_a1) annotation (Line(points={{-36.6667,46},{-8.11765,46},{-8.11765,29.8}},
                                                                                                          color={0,127,255}));
      connect(vol1.ports[1], CoolingTower.port_a) annotation (Line(points={{-234,50},{-234,35},{-198,35}}, color={0,127,255}));
      connect(vol1.ports[2], pipe5.port_b) annotation (Line(points={{-230,50},{-234,50},{-234,-4}},                     color={0,127,255}));
      connect(senTem.port, vol.ports[2]) annotation (Line(points={{-18,74},{-18,46},{-34,46}},      color={0,127,255}));
      connect(vol2.ports[1], chiller.port_a2) annotation (Line(points={{21.3333,46},{20,46},{20,30.08},{16.5882,30.08}},
                                                                                                                 color={0,127,255}));
      connect(senTem1.port, vol2.ports[2])
        annotation (Line(points={{32,74},{36,74},{36,38},{22,38},{22,42},{24,42},{24,46}}, color={0,127,255}));
      connect(pipe1.port_b, vol2.ports[3]) annotation (Line(points={{30,30},{20,30},{20,46},{26.6667,46}}, color={0,127,255}));
      connect(vol.ports[3], senMasFlo.port_b)
        annotation (Line(points={{-31.3333,46},{-32,46},{-32,30},{-34,30},{-34,34},{-20,34},{-20,30},{-42,30},{-42,32},{-82,32}},
                                                                                                                color={0,127,255}));
      connect(senMasFlo.port_a, pipe3.port_b) annotation (Line(points={{-102,32},{-114,32}}, color={0,127,255}));
      connect(pipe2.port_b, senMasFlo1.port_a) annotation (Line(points={{50,-40},{68,-40}}, color={0,127,255}));
      connect(senMasFlo1.port_b, port_b) annotation (Line(points={{88,-40},{102,-40}}, color={0,127,255}));
      connect(vol3.ports[1], pipe3.port_a) annotation (Line(points={{-140.667,52},{-154,52},{-154,32},{-134,32}}, color={0,127,255}));
      connect(senTem4.port, vol3.ports[2]) annotation (Line(points={{-160,72},{-160,52},{-138,52}}, color={0,127,255}));
      connect(CoolingTower.port_b, vol3.ports[3]) annotation (Line(points={{-164,35},{-154,35},{-154,52},{-135.333,52}}, color={0,127,255}));
      connect(pipe4.port_a, vol4.ports[1])
        annotation (Line(points={{-84,-44},{-52,-44},{-52,-42},{-44.6667,-42},{-44.6667,-50}}, color={0,127,255}));
      connect(vol4.ports[2], chiller.port_b2) annotation (Line(points={{-42,-50},{-44,-50},{-44,-42},{-8.11765,-42},{-8.11765,7.96}},
                                                                                                                            color={0,127,255}));
      connect(vol4.ports[3], senTem2.port)
        annotation (Line(points={{-39.3333,-50},{-44,-50},{-44,-42},{-18,-42},{-18,-66}}, color={0,127,255}));
      connect(pumpsignaltransform.y, chillerWaterPump.y)
        annotation (Line(points={{72.7,71},{78,71},{78,54},{72,54},{72,50},{73,50},{73,46.6}}, color={0,0,127}));
      connect(pumpsignaltransform1.y, coolingWaterPump.y)
        annotation (Line(points={{-193.3,-11},{-190,-11},{-190,-32},{-192,-32},{-192,-31.4},{-195,-31.4}},
                                                                                     color={0,0,127}));
      connect(pumpsignaltransform1.u, coolingWaterPump_Spd)
        annotation (Line(points={{-209.4,-11},{-218,-11},{-218,-54},{-260,-54}}, color={0,0,127}));
      connect(chilledWaterPump_Spd, pumpsignaltransform.u)
        annotation (Line(points={{-260,-70},{-274,-70},{-274,72},{48,72},{48,71},{56.6,71}},   color={0,0,127}));
      connect(fantransfor.u, fan_Spd) annotation (Line(points={{-217.4,59},{-220,59},{-220,32},{-244,32},{-244,20},{-260,20}}, color={0,0,127}));
      connect(fantransfor.y, CoolingTower.y) annotation (Line(points={{-201.3,59},{-201.3,53.5},{-201.4,53.5},{-201.4,47}}, color={0,0,127}));
      annotation (Icon(coordinateSystem(preserveAspectRatio=false, extent={{-260,-100},{100,100}}),
                                                                    graphics={
              Rectangle(
              extent={{-174,102},{26,-100}},
              lineColor={28,108,200},
              fillColor={135,135,135},
              fillPattern=FillPattern.Solid), Text(
              extent={{-146,82},{-4,-86}},
              textColor={0,0,0},
              textString="Chiller
Hex
CTower
Pump",        textStyle={TextStyle.Bold})}),                         Diagram(
            coordinateSystem(preserveAspectRatio=false, extent={{-260,-100},{100,100}})),
        experiment(StopTime=7300, __Dymola_Algorithm="Dassl"));
    end SingleChiller2;

    model SingleChiller_sum "单台主机制冷循环_with pipe in system"
      Modelica.Units.SI.Power Power=chiller.chi.P + CoolingTower.PFan + coolingWaterPump.P + chillerWaterPump.P;
      //settings for dp nominal value
      parameter Modelica.Units.SI.MassFlowRate m1_flow_nominal=322;
      parameter Modelica.Units.SI.MassFlowRate m2_flow_nominal=294.6;
      parameter Modelica.Units.SI.PressureDifference chidp1_nominal=45000;
      parameter Modelica.Units.SI.PressureDifference chidp2_nominal=72000;
      parameter Modelica.Units.SI.PressureDifference valdp1_nominal=1000;
      parameter Modelica.Units.SI.PressureDifference valdp2_nominal=1000;
      parameter Modelica.Units.SI.PressureDifference hexdp1_nominal=99999.99999999999*(0.45*0.1);
      parameter Modelica.Units.SI.PressureDifference hexdp2_nominal=99999.99999999999*(0.72*0.1);
      parameter Modelica.Units.SI.EnergyFlowRate Q_flow_nominal=6600e3;
      parameter Modelica.Units.SI.Temperature T_a1_nominal=297.15;
      parameter Modelica.Units.SI.Temperature T_a2_nominal=311.15;
      parameter Modelica.Units.SI.MassFlowRate hexm1_flow_nominal=322;
      parameter Modelica.Units.SI.MassFlowRate hexm2_flow_nominal=294.6;

      //sensor for temperature
      Buildings.Fluid.Sensors.Temperature senTem(redeclare package Medium =
            Buildings.Media.Water, warnAboutOnePortConnection=false)
        annotation (Placement(transformation(extent={{-28,74},{-8,94}})));
      Buildings.Fluid.Sensors.Temperature senTem1(redeclare package Medium =
            Buildings.Media.Water, warnAboutOnePortConnection=false)
        annotation (Placement(transformation(extent={{22,74},{42,94}})));
      Buildings.Fluid.Sensors.Temperature senTem2(redeclare package Medium =
            Buildings.Media.Water, warnAboutOnePortConnection=false)
        annotation (Placement(transformation(extent={{-28,-66},{-8,-86}})));
      Buildings.Fluid.Sensors.Temperature senTem3(redeclare package Medium =
            Buildings.Media.Water, warnAboutOnePortConnection=false)
        annotation (Placement(transformation(extent={{2,-66},{22,-86}})));
      Buildings.Fluid.HeatExchangers.CoolingTowers.Merkel CoolingTower(
        redeclare package Medium = Buildings.Media.Water,
        m_flow_nominal=322,
        m_flow_small=10,
        dp_nominal(displayUnit="kPa") = 240000,
        tau=10,
        p_start=420000,
        T_start=309.15,
        TWatIn_nominal=311.15,
        TWatOut_nominal=305.15,
        fraPFan_nominal=75e3/322.2,
        PFan_nominal=75e3,
        redeclare CoolingStation.Component.Data.fan_sum fanRelPow)
        annotation (Placement(transformation(extent={{-198,20},{-164,50}})));
      Buildings.Fluid.Movers.SpeedControlled_y coolingWaterPump(
        redeclare package Medium = Buildings.Media.Water,
        p_start=100000,
        T_start=311.15,
        redeclare Data.CoolingTowerPumpData per,
        addPowerToMedium=false,
        tau=10,
        m_flow_small=10,
        y_start=0.5)            "冷却水泵" annotation (Placement(transformation(extent={{-182,-60},{-208,-34}})));
      Buildings.Fluid.Sources.Boundary_pT bou2(
        redeclare package Medium = Buildings.Media.Water,
        p=100000,
        T=308.15,
        nPorts=1) "接地1bar"
        annotation (Placement(transformation(extent={{-10,-10},{10,10}},
            rotation=90,
            origin={-116,-66})));
      Component.ModelSwitch modelSwitch
        annotation (Placement(transformation(extent={{-72,-12},{-34,40}})));
      Component.ChillerWithHex2 chiller(
        m1_flow_nominal=m1_flow_nominal,
        m2_flow_nominal=m2_flow_nominal,
        chidp1_nominal=chidp1_nominal,
        chidp2_nominal=chidp2_nominal,
        valdp1_nominal(displayUnit="Pa") = valdp1_nominal,
        valdp2_nominal(displayUnit="Pa") = valdp2_nominal,
        hexdp1_nominal=hexdp1_nominal,
        hexdp2_nominal=hexdp2_nominal,
        Q_flow_nominal=Q_flow_nominal,
        T_a1_nominal=T_a1_nominal,
        T_a2_nominal=T_a2_nominal,
        hexm1_flow_nominal=hexm1_flow_nominal,
        hexm2_flow_nominal=hexm2_flow_nominal)
                                annotation (Placement(transformation(extent={{-22,6},{20,34}})));
      Buildings.Fluid.Movers.SpeedControlled_y chillerWaterPump(
        redeclare package Medium = Buildings.Media.Water,
        redeclare CoolingStation.Component.Data.ChillerPumpData per,
        addPowerToMedium=false) annotation (Placement(transformation(extent={{86,18},{60,44}})));
      Modelica.Fluid.Interfaces.FluidPort_a port_a
        annotation (Placement(transformation(extent={{90,64},{110,84}}),iconTransformation(extent={{90,64},{110,84}})));
      Modelica.Fluid.Interfaces.FluidPort_b port_b
        annotation (Placement(transformation(extent={{92,-50},{112,-30}}),iconTransformation(extent={{92,-50},{112,-30}})));
      Modelica.Blocks.Interfaces.RealInput Tset
        "冷水机组出水温度设定值，K" annotation (Placement(
            transformation(extent={{-270,28},{-250,48}}),   iconTransformation(
              extent={{-270,28},{-250,48}})));
      Modelica.Blocks.Interfaces.BooleanInput u "冷水机组开关信号"
        annotation (Placement(transformation(extent={{-270,-46},{-250,-26}}),
            iconTransformation(extent={{-270,-46},{-250,-26}})));
      Modelica.Blocks.Interfaces.RealInput controlValve_opening "设备运行模式信号：1、2、3"
        annotation (Placement(transformation(extent={{-270,-30},{-250,-10}}),
                                                                            iconTransformation(extent={{-270,-30},{-250,-10}})));
      Modelica.Blocks.Interfaces.RealInput fan_Spd "冷却塔变频信号"
        annotation (Placement(transformation(extent={{-270,10},{-250,30}}), iconTransformation(extent={{-270,10},{-250,30}})));
      Modelica.Blocks.Interfaces.RealInput Twb "室外空气湿球温度，K"
        annotation (Placement(transformation(extent={{-270,-10},{-250,10}}),
            iconTransformation(extent={{-270,-10},{-250,10}})));
      Modelica.Blocks.Interfaces.RealInput coolingWaterPump_Spd "冷却水泵控制信号"
        annotation (Placement(transformation(extent={{-270,-64},{-250,-44}}), iconTransformation(extent={{-270,-64},{-250,-44}})));
      Modelica.Blocks.Interfaces.RealInput chilledWaterPump_Spd "冷冻水泵控制信号"
        annotation (Placement(transformation(extent={{-270,-80},{-250,-60}}), iconTransformation(extent={{-270,-82},{-250,-62}})));
      Buildings.Fluid.FixedResistances.PressureDrop pipe1(
        redeclare package Medium = Buildings.Media.Water,
        m_flow_nominal=293.6,
        dp_nominal(displayUnit="kPa") = 2000) annotation (Placement(transformation(extent={{50,20},{30,40}})));
      Buildings.Fluid.FixedResistances.PressureDrop pipe2(
        redeclare package Medium = Buildings.Media.Water,
        m_flow_nominal=293.6,
        dp_nominal(displayUnit="kPa") = 2000) annotation (Placement(transformation(extent={{30,-50},{50,-30}})));
      Buildings.Fluid.FixedResistances.PressureDrop pipe3(
        redeclare package Medium = Buildings.Media.Water,
        m_flow_nominal=293.6,
        dp_nominal(displayUnit="kPa") = 5000) annotation (Placement(transformation(extent={{-134,22},{-114,42}})));
      Buildings.Fluid.FixedResistances.PressureDrop pipe4(
        redeclare package Medium = Buildings.Media.Water,
        m_flow_nominal=293.6,
        dp_nominal(displayUnit="kPa") = 5000) annotation (Placement(transformation(extent={{-84,-54},{-104,-34}})));
      Buildings.Fluid.FixedResistances.PressureDrop pipe5(
        redeclare package Medium = Buildings.Media.Water,
        m_flow_nominal=293.6,
        dp_nominal(displayUnit="kPa") = 2000) annotation (Placement(transformation(extent={{-10,-10},{10,10}},
            rotation=90,
            origin={-234,-14})));
      Buildings.Fluid.MixingVolumes.MixingVolume vol(
        redeclare package Medium = Buildings.Media.Water,
        m_flow_nominal=10,
        V=0.01,
        nPorts=4) annotation (Placement(transformation(extent={{-44,46},{-24,66}})));
      Buildings.Fluid.MixingVolumes.MixingVolume vol1(
        redeclare package Medium = Buildings.Media.Water,
        m_flow_nominal=10,
        V=0.01,
        nPorts=2) annotation (Placement(transformation(extent={{-242,50},{-222,70}})));
      Buildings.Fluid.MixingVolumes.MixingVolume vol2(
        redeclare package Medium = Buildings.Media.Water,
        m_flow_nominal=10,
        V=0.01,
        nPorts=4) annotation (Placement(transformation(extent={{14,46},{34,66}})));
      Buildings.Fluid.Sensors.MassFlowRate senMasFlo(redeclare package Medium =
            Buildings.Media.Water)                                                                     "冷却水流量测点"
        annotation (Placement(transformation(extent={{-102,22},{-82,42}})));
      Buildings.Fluid.Sensors.MassFlowRate senMasFlo1(redeclare package Medium =
            Buildings.Media.Water)                                                                      "冷冻水流量测点"
        annotation (Placement(transformation(extent={{68,-50},{88,-30}})));
      Buildings.Fluid.Sensors.Temperature senTem4(redeclare package Medium =
            Buildings.Media.Water,                                                                  warnAboutOnePortConnection=false)
        "冷却塔出口温度测点"
        annotation (Placement(transformation(extent={{-170,72},{-150,92}})));
      Buildings.Fluid.MixingVolumes.MixingVolume vol3(
        redeclare package Medium = Buildings.Media.Water,
        m_flow_nominal=10,
        V=0.01,
        nPorts=3) annotation (Placement(transformation(extent={{-148,52},{-128,72}})));
      Buildings.Fluid.MixingVolumes.MixingVolume vol4(
        redeclare package Medium = Buildings.Media.Water,
        m_flow_nominal=10,
        V=0.01,
        nPorts=4) annotation (Placement(transformation(extent={{-52,-50},{-32,-70}})));
      Modelica.Blocks.Math.Gain pumpsignaltransform(k=1/50) annotation (Placement(transformation(extent={{58,64},{72,78}})));
      Modelica.Blocks.Math.Gain pumpsignaltransform1(k=1/50) annotation (Placement(transformation(extent={{-208,-18},{-194,-4}})));
      Modelica.Blocks.Math.Gain fantransfor(k=1/50) annotation (Placement(transformation(extent={{-216,52},{-202,66}})));
      Buildings.Fluid.Sources.Boundary_pT bou1(
        redeclare package Medium = Buildings.Media.Water,
        p=100000,
        use_T_in=true,
        T=307.15,
        nPorts=1) "接地1bar"
        annotation (Placement(transformation(extent={{-10,-10},{10,10}},
            rotation=90,
            origin={-160,-64})));
      Modelica.Blocks.Sources.RealExpression Tin(y=senTem5.T) annotation (Placement(transformation(extent={{-194,-94},{-174,-72}})));
      Buildings.Fluid.Sensors.Temperature senTem5(redeclare package Medium =
            Buildings.Media.Water,                                                                  warnAboutOnePortConnection=false)
        annotation (Placement(transformation(extent={{-120,-30},{-100,-10}})));
      Buildings.Fluid.Sensors.RelativePressure senRelPre(redeclare package Medium =
            Buildings.Media.Water)
        annotation (Placement(transformation(
            extent={{-10,-10},{10,10}},
            rotation=90,
            origin={-26,-12})));
      Buildings.Fluid.Sensors.RelativePressure senRelPre1(redeclare package Medium =
            Buildings.Media.Water)
        annotation (Placement(transformation(
            extent={{-10,-10},{10,10}},
            rotation=90,
            origin={28,-6})));
      Buildings.Fluid.Sensors.RelativeTemperature senRelTem(redeclare package Medium =
            Buildings.Media.Water)
        annotation (Placement(transformation(extent={{-182,-12},{-162,8}})));
    equation
      connect(modelSwitch.y, chiller.u) annotation (Line(points={{-37.8,14},{-13.4765,14.26}},
                                                                                             color={0,0,127}));
      connect(senTem3.port, chiller.port_b1) annotation (Line(points={{12,-66},{13.0824,7.96}},        color={0,127,255}));
      connect(chillerWaterPump.port_a, port_a) annotation (Line(points={{86,31},{94,31},{94,32},{100,32},{100,74}},
                                                                                                   color={0,127,255}));
      //connector connections with no annotation
      connect(Tset, chiller.Tset);

      connect(CoolingTower.TAir, Twb);
      connect(u, chiller.Chiswitch);
      connect(controlValve_opening, modelSwitch.u);

      connect(pipe1.port_a, chillerWaterPump.port_b) annotation (Line(points={{50,30},{50,31},{60,31}}, color={0,127,255}));
      connect(chiller.port_b1, pipe2.port_a) annotation (Line(points={{13.0824,7.96},{18,7.96},{18,-40},{30,-40}},
                                                                                                                color={0,127,255}));

      connect(port_a, port_a) annotation (Line(points={{100,74},{100,74}},
                                                                         color={0,127,255}));
      connect(bou2.ports[1], pipe4.port_b) annotation (Line(points={{-116,-56},{-116,-44},{-104,-44}},            color={0,127,255}));
      connect(coolingWaterPump.port_b, pipe5.port_a) annotation (Line(points={{-208,-47},{-234,-47},{-234,-24}}, color={0,127,255}));
      connect(vol.ports[1], chiller.port_a1) annotation (Line(points={{-37,46},{-12.1176,46},{-12.1176,29.8}},
                                                                                                          color={0,127,255}));
      connect(vol1.ports[1], CoolingTower.port_a) annotation (Line(points={{-234,50},{-234,35},{-198,35}}, color={0,127,255}));
      connect(vol1.ports[2], pipe5.port_b) annotation (Line(points={{-230,50},{-234,50},{-234,-4}},                     color={0,127,255}));
      connect(senTem.port, vol.ports[2]) annotation (Line(points={{-18,74},{-18,32},{-32,32},{-32,46},{-35,46}},
                                                                                                    color={0,127,255}));
      connect(vol2.ports[1], chiller.port_a2) annotation (Line(points={{21,46},{24,46},{24,30.08},{12.5882,30.08}},
                                                                                                                 color={0,127,255}));
      connect(senTem1.port, vol2.ports[2])
        annotation (Line(points={{32,74},{36,74},{36,38},{23,38},{23,46}},                 color={0,127,255}));
      connect(pipe1.port_b, vol2.ports[3]) annotation (Line(points={{30,30},{24,30},{24,46},{25,46}},      color={0,127,255}));
      connect(senMasFlo.port_a, pipe3.port_b) annotation (Line(points={{-102,32},{-114,32}}, color={0,127,255}));
      connect(pipe2.port_b, senMasFlo1.port_a) annotation (Line(points={{50,-40},{68,-40}}, color={0,127,255}));
      connect(senMasFlo1.port_b, port_b) annotation (Line(points={{88,-40},{102,-40}}, color={0,127,255}));
      connect(vol3.ports[1], pipe3.port_a) annotation (Line(points={{-140.667,52},{-154,52},{-154,32},{-134,32}}, color={0,127,255}));
      connect(senTem4.port, vol3.ports[2]) annotation (Line(points={{-160,72},{-160,52},{-138,52}}, color={0,127,255}));
      connect(CoolingTower.port_b, vol3.ports[3]) annotation (Line(points={{-164,35},{-154,35},{-154,52},{-135.333,52}}, color={0,127,255}));
      connect(pipe4.port_a, vol4.ports[1])
        annotation (Line(points={{-84,-44},{-52,-44},{-52,-42},{-45,-42},{-45,-50}},           color={0,127,255}));
      connect(vol4.ports[2], chiller.port_b2) annotation (Line(points={{-43,-50},{-44,-50},{-44,-42},{-12.1176,-42},{-12.1176,7.96}},
                                                                                                                            color={0,127,255}));
      connect(vol4.ports[3], senTem2.port)
        annotation (Line(points={{-41,-50},{-44,-50},{-44,-42},{-18,-42},{-18,-66}},      color={0,127,255}));
      connect(pumpsignaltransform.y, chillerWaterPump.y)
        annotation (Line(points={{72.7,71},{78,71},{78,54},{72,54},{72,50},{73,50},{73,46.6}}, color={0,0,127}));
      connect(pumpsignaltransform1.y, coolingWaterPump.y)
        annotation (Line(points={{-193.3,-11},{-190,-11},{-190,-32},{-192,-32},{-192,-31.4},{-195,-31.4}},
                                                                                     color={0,0,127}));
      connect(pumpsignaltransform1.u, coolingWaterPump_Spd)
        annotation (Line(points={{-209.4,-11},{-218,-11},{-218,-54},{-260,-54}}, color={0,0,127}));
      connect(chilledWaterPump_Spd, pumpsignaltransform.u)
        annotation (Line(points={{-260,-70},{-278,-70},{-278,72},{44,72},{44,71},{56.6,71}},   color={0,0,127}));
      connect(fantransfor.u, fan_Spd) annotation (Line(points={{-217.4,59},{-220,59},{-220,32},{-244,32},{-244,20},{-260,20}}, color={0,0,127}));
      connect(fantransfor.y, CoolingTower.y) annotation (Line(points={{-201.3,59},{-201.3,53.5},{-201.4,53.5},{-201.4,47}}, color={0,0,127}));
      connect(bou1.ports[1], coolingWaterPump.port_a) annotation (Line(points={{-160,-54},{-160,-47},{-182,-47}}, color={0,127,255}));
      connect(bou1.T_in, Tin.y) annotation (Line(points={{-164,-76},{-164,-83},{-173,-83}}, color={0,0,127}));
      connect(senTem5.port, pipe4.port_b) annotation (Line(points={{-110,-30},{-110,-44},{-104,-44}}, color={0,127,255}));
      connect(senMasFlo.port_b, vol.ports[3]) annotation (Line(points={{-82,32},{-33,32},{-33,46}}, color={0,127,255}));
      connect(senRelPre.port_a, vol4.ports[4])
        annotation (Line(points={{-26,-22},{-26,-42},{-44,-42},{-44,-46},{-39,-46},{-39,-50}}, color={0,127,255}));
      connect(senRelPre.port_b, vol.ports[4]) annotation (Line(points={{-26,-2},{-26,46},{-31,46}}, color={0,127,255}));
      connect(senRelPre1.port_b, vol2.ports[4]) annotation (Line(points={{28,4},{26,4},{26,32},{27,32},{27,46}}, color={0,127,255}));
      connect(senRelPre1.port_a, chiller.port_b1)
        annotation (Line(points={{28,-16},{28,-22},{13.0824,-22},{13.0824,7.96}}, color={0,127,255}));
      connect(senRelTem.port_a, CoolingTower.port_a)
        annotation (Line(points={{-182,-2},{-204,-2},{-204,35},{-198,35}},                     color={0,127,255}));
      connect(CoolingTower.port_b, senRelTem.port_b)
        annotation (Line(points={{-164,35},{-156,35},{-156,30},{-154,30},{-154,-2},{-162,-2}}, color={0,127,255}));
      annotation (Icon(coordinateSystem(preserveAspectRatio=false, extent={{-260,-100},{100,100}}),
                                                                    graphics={
              Rectangle(
              extent={{-174,102},{26,-100}},
              lineColor={28,108,200},
              fillColor={135,135,135},
              fillPattern=FillPattern.Solid), Text(
              extent={{-146,82},{-4,-86}},
              textColor={0,0,0},
              textString="Chiller
Hex
CTower
Pump",        textStyle={TextStyle.Bold})}),                         Diagram(
            coordinateSystem(preserveAspectRatio=false, extent={{-260,-100},{100,100}})),
        experiment(StopTime=7300, __Dymola_Algorithm="Dassl"));
    end SingleChiller_sum;

    model SingleChiller_win "单台主机制冷循环_with pipe in system"
      Modelica.Units.SI.Power Power=chiller.chi.P + CoolingTower.PFan + coolingWaterPump.P + chillerWaterPump.P;
      //settings for dp nominal value
      parameter Modelica.Units.SI.MassFlowRate m1_flow_nominal=322;
      parameter Modelica.Units.SI.MassFlowRate m2_flow_nominal=294.6;
      parameter Modelica.Units.SI.PressureDifference chidp1_nominal=45000;
      parameter Modelica.Units.SI.PressureDifference chidp2_nominal=72000;
      parameter Modelica.Units.SI.PressureDifference valdp1_nominal=1000;
      parameter Modelica.Units.SI.PressureDifference valdp2_nominal=1000;
      parameter Modelica.Units.SI.PressureDifference hexdp1_nominal=45000;
      parameter Modelica.Units.SI.PressureDifference hexdp2_nominal=72000;
      parameter Modelica.Units.SI.EnergyFlowRate Q_flow_nominal=1111000;
      parameter Modelica.Units.SI.Temperature T_a1_nominal=297.15;
      parameter Modelica.Units.SI.Temperature T_a2_nominal=311.15;
      parameter Modelica.Units.SI.MassFlowRate hexm1_flow_nominal=322;
      parameter Modelica.Units.SI.MassFlowRate hexm2_flow_nominal=294.6;

      //sensor for temperature
      Buildings.Fluid.Sensors.Temperature senTem(redeclare package Medium =
            Buildings.Media.Water, warnAboutOnePortConnection=false)
        annotation (Placement(transformation(extent={{-28,74},{-8,94}})));
      Buildings.Fluid.Sensors.Temperature senTem1(redeclare package Medium =
            Buildings.Media.Water, warnAboutOnePortConnection=false)
        annotation (Placement(transformation(extent={{22,74},{42,94}})));
      Buildings.Fluid.Sensors.Temperature senTem2(redeclare package Medium =
            Buildings.Media.Water, warnAboutOnePortConnection=false)
        annotation (Placement(transformation(extent={{-28,-66},{-8,-86}})));
      Buildings.Fluid.Sensors.Temperature senTem3(redeclare package Medium =
            Buildings.Media.Water, warnAboutOnePortConnection=false)
        annotation (Placement(transformation(extent={{2,-66},{22,-86}})));
      Buildings.Fluid.HeatExchangers.CoolingTowers.Merkel CoolingTower(
        redeclare package Medium = Buildings.Media.Water,
        m_flow_nominal=322,
        m_flow_small=10,
        dp_nominal(displayUnit="kPa") = 240000,
        tau=10,
        p_start=420000,
        T_start=309.15,
        TWatIn_nominal=311.15,
        TWatOut_nominal=305.15,
        fraPFan_nominal=230e3/266.7,
        PFan_nominal=230e3,
        redeclare CoolingStation.Component.Data.fan_winter fanRelPow)
        annotation (Placement(transformation(extent={{-198,20},{-164,50}})));
      Buildings.Fluid.Movers.SpeedControlled_y coolingWaterPump(
        redeclare package Medium = Buildings.Media.Water,
        p_start=100000,
        T_start=311.15,
        redeclare Data.CoolingTowerPumpData per,
        addPowerToMedium=false,
        tau=10,
        m_flow_small=10,
        y_start=0.5)            "冷却水泵" annotation (Placement(transformation(extent={{-182,-60},{-208,-34}})));
      Buildings.Fluid.Sources.Boundary_pT bou2(
        redeclare package Medium = Buildings.Media.Water,
        p=100000,
        T=308.15,
        nPorts=1) "接地1bar"
        annotation (Placement(transformation(extent={{-10,-10},{10,10}},
            rotation=90,
            origin={-116,-66})));
      Component.ModelSwitch modelSwitch
        annotation (Placement(transformation(extent={{-72,-12},{-34,40}})));
      Component.ChillerWithHex2 chiller(
        m1_flow_nominal=m1_flow_nominal,
        m2_flow_nominal=m2_flow_nominal,
        chidp1_nominal=chidp1_nominal,
        chidp2_nominal=chidp2_nominal,
        valdp1_nominal(displayUnit="Pa") = valdp1_nominal,
        valdp2_nominal(displayUnit="Pa") = valdp2_nominal,
        hexdp1_nominal=hexdp1_nominal,
        hexdp2_nominal=hexdp2_nominal,
        Q_flow_nominal=Q_flow_nominal,
        T_a1_nominal=T_a1_nominal,
        T_a2_nominal=T_a2_nominal,
        hexm1_flow_nominal=hexm1_flow_nominal,
        hexm2_flow_nominal=hexm2_flow_nominal)
                                annotation (Placement(transformation(extent={{-22,6},{20,34}})));
      Buildings.Fluid.Movers.SpeedControlled_y chillerWaterPump(
        redeclare package Medium = Buildings.Media.Water,
        redeclare CoolingStation.Component.Data.ChillerPumpData per,
        addPowerToMedium=false) annotation (Placement(transformation(extent={{86,18},{60,44}})));
      Modelica.Fluid.Interfaces.FluidPort_a port_a
        annotation (Placement(transformation(extent={{90,64},{110,84}}),iconTransformation(extent={{90,64},{110,84}})));
      Modelica.Fluid.Interfaces.FluidPort_b port_b
        annotation (Placement(transformation(extent={{92,-50},{112,-30}}),iconTransformation(extent={{92,-50},{112,-30}})));
      Modelica.Blocks.Interfaces.RealInput Tset
        "冷水机组出水温度设定值，K" annotation (Placement(
            transformation(extent={{-270,28},{-250,48}}),   iconTransformation(
              extent={{-270,28},{-250,48}})));
      Modelica.Blocks.Interfaces.BooleanInput u "冷水机组开关信号"
        annotation (Placement(transformation(extent={{-270,-46},{-250,-26}}),
            iconTransformation(extent={{-270,-46},{-250,-26}})));
      Modelica.Blocks.Interfaces.RealInput controlValve_opening "设备运行模式信号：1、2、3"
        annotation (Placement(transformation(extent={{-270,-30},{-250,-10}}),
                                                                            iconTransformation(extent={{-270,-30},{-250,-10}})));
      Modelica.Blocks.Interfaces.RealInput fan_Spd "冷却塔变频信号"
        annotation (Placement(transformation(extent={{-270,10},{-250,30}}), iconTransformation(extent={{-270,10},{-250,30}})));
      Modelica.Blocks.Interfaces.RealInput Twb "室外空气湿球温度，K"
        annotation (Placement(transformation(extent={{-270,-10},{-250,10}}),
            iconTransformation(extent={{-270,-10},{-250,10}})));
      Modelica.Blocks.Interfaces.RealInput coolingWaterPump_Spd "冷却水泵控制信号"
        annotation (Placement(transformation(extent={{-270,-64},{-250,-44}}), iconTransformation(extent={{-270,-64},{-250,-44}})));
      Modelica.Blocks.Interfaces.RealInput chilledWaterPump_Spd "冷冻水泵控制信号"
        annotation (Placement(transformation(extent={{-270,-80},{-250,-60}}), iconTransformation(extent={{-270,-82},{-250,-62}})));
      Buildings.Fluid.FixedResistances.PressureDrop pipe1(
        redeclare package Medium = Buildings.Media.Water,
        m_flow_nominal=293.6,
        dp_nominal(displayUnit="kPa") = 2000) annotation (Placement(transformation(extent={{50,20},{30,40}})));
      Buildings.Fluid.FixedResistances.PressureDrop pipe2(
        redeclare package Medium = Buildings.Media.Water,
        m_flow_nominal=293.6,
        dp_nominal(displayUnit="kPa") = 2000) annotation (Placement(transformation(extent={{30,-50},{50,-30}})));
      Buildings.Fluid.FixedResistances.PressureDrop pipe3(
        redeclare package Medium = Buildings.Media.Water,
        m_flow_nominal=293.6,
        dp_nominal(displayUnit="kPa") = 5000) annotation (Placement(transformation(extent={{-134,22},{-114,42}})));
      Buildings.Fluid.FixedResistances.PressureDrop pipe4(
        redeclare package Medium = Buildings.Media.Water,
        m_flow_nominal=293.6,
        dp_nominal(displayUnit="kPa") = 5000) annotation (Placement(transformation(extent={{-84,-54},{-104,-34}})));
      Buildings.Fluid.FixedResistances.PressureDrop pipe5(
        redeclare package Medium = Buildings.Media.Water,
        m_flow_nominal=293.6,
        dp_nominal(displayUnit="kPa") = 2000) annotation (Placement(transformation(extent={{-10,-10},{10,10}},
            rotation=90,
            origin={-234,-14})));
      Buildings.Fluid.MixingVolumes.MixingVolume vol(
        redeclare package Medium = Buildings.Media.Water,
        m_flow_nominal=10,
        V=0.01,
        nPorts=4) annotation (Placement(transformation(extent={{-44,46},{-24,66}})));
      Buildings.Fluid.MixingVolumes.MixingVolume vol1(
        redeclare package Medium = Buildings.Media.Water,
        m_flow_nominal=10,
        V=0.01,
        nPorts=2) annotation (Placement(transformation(extent={{-242,50},{-222,70}})));
      Buildings.Fluid.MixingVolumes.MixingVolume vol2(
        redeclare package Medium = Buildings.Media.Water,
        m_flow_nominal=10,
        V=0.01,
        nPorts=4) annotation (Placement(transformation(extent={{14,46},{34,66}})));
      Buildings.Fluid.Sensors.MassFlowRate senMasFlo(redeclare package Medium =
            Buildings.Media.Water)                                                                     "冷却水流量测点"
        annotation (Placement(transformation(extent={{-102,22},{-82,42}})));
      Buildings.Fluid.Sensors.MassFlowRate senMasFlo1(redeclare package Medium =
            Buildings.Media.Water)                                                                      "冷冻水流量测点"
        annotation (Placement(transformation(extent={{68,-50},{88,-30}})));
      Buildings.Fluid.Sensors.Temperature senTem4(redeclare package Medium =
            Buildings.Media.Water,                                                                  warnAboutOnePortConnection=false)
        "冷却塔出口温度测点"
        annotation (Placement(transformation(extent={{-170,72},{-150,92}})));
      Buildings.Fluid.MixingVolumes.MixingVolume vol3(
        redeclare package Medium = Buildings.Media.Water,
        m_flow_nominal=10,
        V=0.01,
        nPorts=3) annotation (Placement(transformation(extent={{-148,52},{-128,72}})));
      Buildings.Fluid.MixingVolumes.MixingVolume vol4(
        redeclare package Medium = Buildings.Media.Water,
        m_flow_nominal=10,
        V=0.01,
        nPorts=4) annotation (Placement(transformation(extent={{-52,-50},{-32,-70}})));
      Modelica.Blocks.Math.Gain pumpsignaltransform(k=1/50) annotation (Placement(transformation(extent={{58,64},{72,78}})));
      Modelica.Blocks.Math.Gain pumpsignaltransform1(k=1/50) annotation (Placement(transformation(extent={{-208,-18},{-194,-4}})));
      Modelica.Blocks.Math.Gain fantransfor(k=1/50) annotation (Placement(transformation(extent={{-216,52},{-202,66}})));
      Buildings.Fluid.Sources.Boundary_pT bou1(
        redeclare package Medium = Buildings.Media.Water,
        p=100000,
        use_T_in=true,
        T=307.15,
        nPorts=1) "接地1bar"
        annotation (Placement(transformation(extent={{-10,-10},{10,10}},
            rotation=90,
            origin={-160,-64})));
      Modelica.Blocks.Sources.RealExpression Tin(y=senTem5.T) annotation (Placement(transformation(extent={{-194,-94},{-174,-72}})));
      Buildings.Fluid.Sensors.Temperature senTem5(redeclare package Medium =
            Buildings.Media.Water,                                                                  warnAboutOnePortConnection=false)
        annotation (Placement(transformation(extent={{-120,-30},{-100,-10}})));
      Buildings.Fluid.Sensors.RelativePressure senRelPre(redeclare package Medium =
            Buildings.Media.Water)
        annotation (Placement(transformation(
            extent={{-10,-10},{10,10}},
            rotation=90,
            origin={-26,-12})));
      Buildings.Fluid.Sensors.RelativePressure senRelPre1(redeclare package Medium =
            Buildings.Media.Water)
        annotation (Placement(transformation(
            extent={{-10,-10},{10,10}},
            rotation=90,
            origin={28,-6})));
      Buildings.Fluid.Sensors.RelativeTemperature senRelTem(redeclare package Medium =
            Buildings.Media.Water)
        annotation (Placement(transformation(extent={{-182,-12},{-162,8}})));
    equation
      connect(modelSwitch.y, chiller.u) annotation (Line(points={{-37.8,14},{-13.4765,14.26}},
                                                                                             color={0,0,127}));
      connect(senTem3.port, chiller.port_b1) annotation (Line(points={{12,-66},{13.0824,7.96}},        color={0,127,255}));
      connect(chillerWaterPump.port_a, port_a) annotation (Line(points={{86,31},{94,31},{94,32},{100,32},{100,74}},
                                                                                                   color={0,127,255}));
      //connector connections with no annotation
      connect(Tset, chiller.Tset);

      connect(CoolingTower.TAir, Twb);
      connect(u, chiller.Chiswitch);
      connect(controlValve_opening, modelSwitch.u);

      connect(pipe1.port_a, chillerWaterPump.port_b) annotation (Line(points={{50,30},{50,31},{60,31}}, color={0,127,255}));
      connect(chiller.port_b1, pipe2.port_a) annotation (Line(points={{13.0824,7.96},{18,7.96},{18,-40},{30,-40}},
                                                                                                                color={0,127,255}));

      connect(port_a, port_a) annotation (Line(points={{100,74},{100,74}},
                                                                         color={0,127,255}));
      connect(bou2.ports[1], pipe4.port_b) annotation (Line(points={{-116,-56},{-116,-44},{-104,-44}},            color={0,127,255}));
      connect(coolingWaterPump.port_b, pipe5.port_a) annotation (Line(points={{-208,-47},{-234,-47},{-234,-24}}, color={0,127,255}));
      connect(vol.ports[1], chiller.port_a1) annotation (Line(points={{-37,46},{-12.1176,46},{-12.1176,29.8}},
                                                                                                          color={0,127,255}));
      connect(vol1.ports[1], CoolingTower.port_a) annotation (Line(points={{-234,50},{-234,35},{-198,35}}, color={0,127,255}));
      connect(vol1.ports[2], pipe5.port_b) annotation (Line(points={{-230,50},{-234,50},{-234,-4}},                     color={0,127,255}));
      connect(senTem.port, vol.ports[2]) annotation (Line(points={{-18,74},{-18,32},{-32,32},{-32,46},{-35,46}},
                                                                                                    color={0,127,255}));
      connect(vol2.ports[1], chiller.port_a2) annotation (Line(points={{21,46},{24,46},{24,30.08},{12.5882,30.08}},
                                                                                                                 color={0,127,255}));
      connect(senTem1.port, vol2.ports[2])
        annotation (Line(points={{32,74},{36,74},{36,38},{23,38},{23,46}},                 color={0,127,255}));
      connect(pipe1.port_b, vol2.ports[3]) annotation (Line(points={{30,30},{24,30},{24,46},{25,46}},      color={0,127,255}));
      connect(senMasFlo.port_a, pipe3.port_b) annotation (Line(points={{-102,32},{-114,32}}, color={0,127,255}));
      connect(pipe2.port_b, senMasFlo1.port_a) annotation (Line(points={{50,-40},{68,-40}}, color={0,127,255}));
      connect(senMasFlo1.port_b, port_b) annotation (Line(points={{88,-40},{102,-40}}, color={0,127,255}));
      connect(vol3.ports[1], pipe3.port_a) annotation (Line(points={{-140.667,52},{-154,52},{-154,32},{-134,32}}, color={0,127,255}));
      connect(senTem4.port, vol3.ports[2]) annotation (Line(points={{-160,72},{-160,52},{-138,52}}, color={0,127,255}));
      connect(CoolingTower.port_b, vol3.ports[3]) annotation (Line(points={{-164,35},{-154,35},{-154,52},{-135.333,52}}, color={0,127,255}));
      connect(pipe4.port_a, vol4.ports[1])
        annotation (Line(points={{-84,-44},{-52,-44},{-52,-42},{-45,-42},{-45,-50}},           color={0,127,255}));
      connect(vol4.ports[2], chiller.port_b2) annotation (Line(points={{-43,-50},{-44,-50},{-44,-42},{-12.1176,-42},{-12.1176,7.96}},
                                                                                                                            color={0,127,255}));
      connect(vol4.ports[3], senTem2.port)
        annotation (Line(points={{-41,-50},{-44,-50},{-44,-42},{-18,-42},{-18,-66}},      color={0,127,255}));
      connect(pumpsignaltransform.y, chillerWaterPump.y)
        annotation (Line(points={{72.7,71},{78,71},{78,54},{72,54},{72,50},{73,50},{73,46.6}}, color={0,0,127}));
      connect(pumpsignaltransform1.y, coolingWaterPump.y)
        annotation (Line(points={{-193.3,-11},{-190,-11},{-190,-32},{-192,-32},{-192,-31.4},{-195,-31.4}},
                                                                                     color={0,0,127}));
      connect(pumpsignaltransform1.u, coolingWaterPump_Spd)
        annotation (Line(points={{-209.4,-11},{-218,-11},{-218,-54},{-260,-54}}, color={0,0,127}));
      connect(chilledWaterPump_Spd, pumpsignaltransform.u)
        annotation (Line(points={{-260,-70},{-278,-70},{-278,72},{44,72},{44,71},{56.6,71}},   color={0,0,127}));
      connect(fantransfor.u, fan_Spd) annotation (Line(points={{-217.4,59},{-220,59},{-220,32},{-244,32},{-244,20},{-260,20}}, color={0,0,127}));
      connect(fantransfor.y, CoolingTower.y) annotation (Line(points={{-201.3,59},{-201.3,53.5},{-201.4,53.5},{-201.4,47}}, color={0,0,127}));
      connect(bou1.ports[1], coolingWaterPump.port_a) annotation (Line(points={{-160,-54},{-160,-47},{-182,-47}}, color={0,127,255}));
      connect(bou1.T_in, Tin.y) annotation (Line(points={{-164,-76},{-164,-83},{-173,-83}}, color={0,0,127}));
      connect(senTem5.port, pipe4.port_b) annotation (Line(points={{-110,-30},{-110,-44},{-104,-44}}, color={0,127,255}));
      connect(senMasFlo.port_b, vol.ports[3]) annotation (Line(points={{-82,32},{-33,32},{-33,46}}, color={0,127,255}));
      connect(senRelPre.port_a, vol4.ports[4])
        annotation (Line(points={{-26,-22},{-26,-42},{-44,-42},{-44,-46},{-39,-46},{-39,-50}}, color={0,127,255}));
      connect(senRelPre.port_b, vol.ports[4]) annotation (Line(points={{-26,-2},{-26,46},{-31,46}}, color={0,127,255}));
      connect(senRelPre1.port_b, vol2.ports[4]) annotation (Line(points={{28,4},{26,4},{26,32},{27,32},{27,46}}, color={0,127,255}));
      connect(senRelPre1.port_a, chiller.port_b1)
        annotation (Line(points={{28,-16},{28,-22},{13.0824,-22},{13.0824,7.96}}, color={0,127,255}));
      connect(senRelTem.port_a, CoolingTower.port_a)
        annotation (Line(points={{-182,-2},{-204,-2},{-204,35},{-198,35}},                     color={0,127,255}));
      connect(CoolingTower.port_b, senRelTem.port_b)
        annotation (Line(points={{-164,35},{-156,35},{-156,30},{-154,30},{-154,-2},{-162,-2}}, color={0,127,255}));
      annotation (Icon(coordinateSystem(preserveAspectRatio=false, extent={{-260,-100},{100,100}}),
                                                                    graphics={
              Rectangle(
              extent={{-174,102},{26,-100}},
              lineColor={28,108,200},
              fillColor={135,135,135},
              fillPattern=FillPattern.Solid), Text(
              extent={{-146,82},{-4,-86}},
              textColor={0,0,0},
              textString="Chiller
Hex
CTower
Pump",        textStyle={TextStyle.Bold})}),                         Diagram(
            coordinateSystem(preserveAspectRatio=false, extent={{-260,-100},{100,100}})),
        experiment(StopTime=7300, __Dymola_Algorithm="Dassl"));
    end SingleChiller_win;
  end Chiller;
end Component;
