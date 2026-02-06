1、创建Vivado项目，将所有.sv加入工程，注意testbench.sv是Simulation Only
2、约束文件加入single-cycle-cpu.xdc
3、选择Basys3开发板


Run Simulation、Run Synthesis、Run Implementation、Generate BitStream
Run Simulation应该可以看到Simulation succeeded字样

将生成的位流文件，下载到开发板

正常应该看到：
1、向上拨动拨码开关0，则led1熄灭（复位，处理器不运行）
2、向下拨动拨码开关0，则led1点亮（处理器正常运行）


提示：可以参考top.sv的最后，确定点亮led的条件。