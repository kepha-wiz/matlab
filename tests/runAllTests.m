function T=runAllTests
% Basic deterministic scenario smoke tests.
c=defaultConfig(); names={'Normal operation','EMI disturbance','Vibration abnormality','Multiple anomalies'};
passed=false(4,1); details=strings(4,1);
for k=1:4
 S=simulateScenario(c,names{k});
 switch k
  case 1, passed(k)=~any(S.emiFlag)&&~any(S.vibrationFlag);
  case 2, passed(k)=any(S.emiFlag);
  case 3, passed(k)=any(S.vibrationFlag);
  case 4, passed(k)=any(S.emiFlag)&&any(S.vibrationFlag);
 end
 details(k)=sprintf('EMI flags=%d; vibration flags=%d',sum(S.emiFlag),sum(S.vibrationFlag));
end
T=table(string(names(:)),passed,details,'VariableNames',{'Scenario','Passed','Details'});
disp(T);
end
