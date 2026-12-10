function exportSimulationData(S,file)
% Export current simulation to CSV and companion MAT file.
T=table(S.t,S.waterRef,S.water,S.emiMetric,S.emiFlag,S.vibration, ...
 S.vibrationRMS,S.vibrationFlag,'VariableNames',{'Time_s','WaterReference_m', ...
 'WaterMeasured_m','EMIMetric','EMIWarning','Vibration_au','VibrationRMS','VibrationWarning'});
writetable(T,file); [p,n]=fileparts(file); save(fullfile(p,[n '.mat']),'T','S');
end
