simSetSimulator "-vcssv" -exec "./simv" -args " " -uvmDebug on
debImport "-i" "-simflow" "-dbdir" "./simv.daidir"
srcTBInvokeSim
srcHBSelect "NeuralNet_tb_top.dut" -win $_nTrace1
srcHBSelect "NeuralNet_tb_top.dut" -win $_nTrace1
wvCreateWindow
srcHBAddObjectToWave -clipboard
wvDrop -win $_nWave3
srcTBRunSim
verdiWindowResize -win $_Verdi_1 "2063" "204" "900" "700"
debExit
